#include <windows.h>
#include <objbase.h>
#include "gfx.h"
#include "../generated/char_rig.h"
#include "../generated/room_dirt.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#ifndef GL_CLAMP_TO_EDGE
#define GL_CLAMP_TO_EDGE 0x812F
#endif

// ---- GDI+ Flat C API declarations (works in pure C with -lgdiplus) ----
typedef int GpStatus;
typedef void GpBitmap;
typedef void GpImage;
typedef void GpGraphics;
typedef void GpFontFamily;
typedef void GpFont;
typedef void GpBrush;
typedef void GpSolidFill;
typedef void GpStringFormat;

typedef struct {
    UINT32 GdiplusVersion;
    void *DebugEventCallback;
    BOOL SuppressBackgroundThread;
    BOOL SuppressExternalCodecs;
} GdiplusStartupInput_C;

typedef struct {
    int X, Y, Width, Height;
} GpRect;

typedef struct {
    UINT Width;
    UINT Height;
    INT Stride;
    INT PixelFormat;
    void *Scan0;
    UINT_PTR Reserved;
} BitmapData_C;

#define PixelFormat32bppARGB 0x26200A
#define ImageLockModeRead    1

extern GpStatus WINAPI GdiplusStartup(ULONG_PTR *token, const GdiplusStartupInput_C *input, void *output);
extern void     WINAPI GdiplusShutdown(ULONG_PTR token);
extern GpStatus WINAPI GdipCreateBitmapFromFile(const WCHAR *filename, GpBitmap **bitmap);
extern GpStatus WINAPI GdipCreateBitmapFromStream(IStream *stream, GpBitmap **bitmap);
extern GpStatus WINAPI GdipBitmapLockBits(GpBitmap *bitmap, const GpRect *rect, UINT flags, INT format, BitmapData_C *locked);
extern GpStatus WINAPI GdipBitmapUnlockBits(GpBitmap *bitmap, BitmapData_C *locked);
extern GpStatus WINAPI GdipGetImageWidth(GpImage *image, UINT *width);
extern GpStatus WINAPI GdipGetImageHeight(GpImage *image, UINT *height);
extern GpStatus WINAPI GdipDisposeImage(GpImage *image);

static ULONG_PTR g_gdip_token = 0;
static HDC       g_hdc = NULL;
static HGLRC     g_hglrc = NULL;
static int       g_win_w = 1050, g_win_h = 750;
static int       g_vp_x = 0, g_vp_y = 0, g_vp_w = 1050, g_vp_h = 750;

/* Embedded lossless RCDATA virtual filesystem (win_assets.bin) */
typedef struct VfsEntry {
    char path[160];
    unsigned int offset;
    unsigned int size;
} VfsEntry;
static const unsigned char *g_vfs_base = NULL;
static unsigned int g_vfs_size = 0;
static VfsEntry *g_vfs_idx = NULL;
static unsigned int g_vfs_count = 0;

static void win_vfs_init(void) {
    HRSRC hr = FindResourceA(NULL, MAKEINTRESOURCEA(101), RT_RCDATA);
    if (!hr) return;
    DWORD sz = SizeofResource(NULL, hr);
    HGLOBAL hg = LoadResource(NULL, hr);
    if (!hg || sz < 12) return;
    const unsigned char *base = (const unsigned char *)LockResource(hg);
    if (!base || memcmp(base, "THWV", 4) != 0) return;
    unsigned int ver = 0, cnt = 0;
    memcpy(&ver, base + 4, 4);
    memcpy(&cnt, base + 8, 4);
    if (ver != 1 || cnt == 0) return;
    VfsEntry *idx = (VfsEntry *)calloc(cnt, sizeof(VfsEntry));
    if (!idx) return;
    unsigned int pos = 12;
    for (unsigned int i = 0; i < cnt; i++) {
        if (pos + 2 > sz) { free(idx); return; }
        unsigned short plen = 0;
        memcpy(&plen, base + pos, 2);
        pos += 2;
        if (pos + plen + 8 > sz || plen >= sizeof(idx[i].path)) { free(idx); return; }
        memcpy(idx[i].path, base + pos, plen);
        idx[i].path[plen] = '\0';
        pos += plen;
        memcpy(&idx[i].offset, base + pos, 4); pos += 4;
        memcpy(&idx[i].size,   base + pos, 4); pos += 4;
    }
    g_vfs_base = base;
    g_vfs_size = (unsigned int)sz;
    g_vfs_idx = idx;
    g_vfs_count = cnt;
}

int win_vfs_find(const char *path, const unsigned char **out_data, unsigned int *out_sz) {
    if (!g_vfs_base || !g_vfs_idx || !path) return 0;
    char norm[160];
    size_t len = 0;
    for (; path[len] && len < sizeof(norm) - 1; len++) {
        norm[len] = (path[len] == '\\') ? '/' : path[len];
    }
    norm[len] = '\0';
    unsigned int lo = 0, hi = g_vfs_count;
    while (lo < hi) {
        unsigned int mid = lo + ((hi - lo) >> 1);
        int c = strcmp(g_vfs_idx[mid].path, norm);
        if (c == 0) {
            unsigned int off = g_vfs_idx[mid].offset;
            unsigned int sz = g_vfs_idx[mid].size;
            if (off > g_vfs_size || sz > g_vfs_size - off) return 0;
            if (out_data) *out_data = g_vfs_base + off;
            if (out_sz) *out_sz = sz;
            return 1;
        }
        if (c < 0) lo = mid + 1;
        else hi = mid;
    }
    return 0;
}

// Texture caches
#define MAX_SPRITE_FRAMES 64
static Texture g_sprite_tex[SPR_COUNT][MAX_SPRITE_FRAMES];
static Texture g_button_tex[BTN_COUNT][3];
static Texture g_extra_tex[TEX_EXTRA_COUNT];
#define MAX_RIG_PART_FRAMES 36
static Texture g_rig_tex[RIG_PART_COUNT][MAX_RIG_PART_FRAMES];
static Texture g_dirt_tex[DIRT_TEX_COUNT];

static const char *g_extra_paths[TEX_EXTRA_COUNT] = {
    [TEX_LOGO]         = "assets/ui/logo.png",
    [TEX_GUI_BOTTOM]   = "assets/ui/gui_bottom_bar.png",
    [TEX_GUI_TOP]      = "assets/ui/gui_top_pill.png",
    [TEX_GUI_GUEST]    = "assets/ui/gui_guest_icon.png",
    [TEX_GUI_REPFRAME] = "assets/ui/gui_rep_frame.png",
    [TEX_BW_PANEL]     = "assets/ui/bw_panel.png",
    [TEX_BW_HAMMER]    = "assets/ui/bw_hammer.png",
    [TEX_MM_BTN_UP]    = "assets/ui/mm_btn_up.png",
    [TEX_MM_BTN_OVER]  = "assets/ui/mm_btn_over.png",
    [TEX_TUT_HELPER]        = "assets/ui/tut_helper.png",
    [TEX_TUT_BUBBLE]        = "assets/ui/tut_bubble.png",
    [TEX_DOOR_GREEN_SINGLE] = "assets/ui/door_green_single.png",
    [TEX_DOOR_GREEN_LUX]    = "assets/ui/door_green_lux.png",
    [TEX_DOOR_GREEN_PRLUX]  = "assets/ui/door_green_prlux.png",
    [TEX_DOORWAY_SINGLE]    = "assets/ui/doorway_single.png",
    [TEX_DOOR_SINGLE]       = "assets/ui/door_single.png",
    [TEX_DOORWAY_LUX]       = "assets/ui/doorway_lux.png",
    [TEX_DOOR_LUX]          = "assets/ui/door_lux.png",
    [TEX_DOORWAY_PRLUX]     = "assets/ui/doorway_prlux.png",
    [TEX_DOOR_PRLUX]        = "assets/ui/door_prlux.png",
    [TEX_ICON_SAVE]         = "assets/ui/icon_save.png",
    [TEX_ICON_LOAN]         = "assets/ui/icon_loan.png",
    [TEX_ICON_STAFF]        = "assets/ui/icon_staff.png",
    [TEX_ICON_COMMENT]      = "assets/ui/icon_comment.png",
    [TEX_ICON_STAT]         = "assets/ui/icon_stat.png",
    [TEX_ICON_LOCK]         = "assets/ui/icon_lock.png",
};

// Simple text texture cache (GDI ClearType/antialiased bitmap -> GL RGBA texture)
#define TEXT_CACHE_SIZE 160
typedef struct TextEntry {
    char text[256];
    char font[48];
    int size_px;
    int bold;
    int max_w;
    int align;
    unsigned int rgba;
    unsigned int outline_rgba;
    GLuint tex_id;
    int w, h;
    unsigned int last_used;
    int valid;
} TextEntry;

static TextEntry g_text_cache[TEXT_CACHE_SIZE];
static unsigned int g_frame_counter = 1;
static HDC g_text_dc = NULL;

static int load_png_to_gl(const char *path, Texture *out) {
    out->loaded = 1;
    out->id = 0;
    out->w = 0;
    out->h = 0;

    GpBitmap *bmp = NULL;
    const unsigned char *vdata = NULL;
    unsigned int vsz = 0;
    if (win_vfs_find(path, &vdata, &vsz)) {
        HGLOBAL hg = GlobalAlloc(GMEM_MOVEABLE, vsz);
        if (hg) {
            void *p = GlobalLock(hg);
            if (p) { memcpy(p, vdata, vsz); GlobalUnlock(hg); }
            IStream *stm = NULL;
            if (CreateStreamOnHGlobal(hg, TRUE, &stm) == S_OK && stm) {
                GdipCreateBitmapFromStream(stm, &bmp);
                stm->lpVtbl->Release(stm);
            } else {
                GlobalFree(hg);
            }
        }
    }
    if (!bmp) {
        WCHAR wpath[MAX_PATH];
        MultiByteToWideChar(CP_UTF8, 0, path, -1, wpath, MAX_PATH);
        if (GdipCreateBitmapFromFile(wpath, &bmp) != 0 || !bmp) {
            return 0;
        }
    }

    UINT w = 0, h = 0;
    GdipGetImageWidth(bmp, &w);
    GdipGetImageHeight(bmp, &h);
    if (w == 0 || h == 0) {
        GdipDisposeImage(bmp);
        return 0;
    }

    GpRect rect = { 0, 0, (int)w, (int)h };
    BitmapData_C data;
    memset(&data, 0, sizeof(data));
    if (GdipBitmapLockBits(bmp, &rect, ImageLockModeRead, PixelFormat32bppARGB, &data) != 0) {
        GdipDisposeImage(bmp);
        return 0;
    }

    // Convert BGRA (Windows GDI+) -> straight RGBA for OpenGL
    unsigned char *rgba = (unsigned char *)malloc((size_t)w * (size_t)h * 4);
    if (!rgba) {
        GdipBitmapUnlockBits(bmp, &data);
        GdipDisposeImage(bmp);
        return 0;
    }
    for (UINT y = 0; y < h; y++) {
        const unsigned char *src = (const unsigned char *)data.Scan0 + y * data.Stride;
        unsigned char *dst = rgba + (size_t)y * w * 4;
        for (UINT x = 0; x < w; x++) {
            dst[0] = src[2]; // R
            dst[1] = src[1]; // G
            dst[2] = src[0]; // B
            dst[3] = src[3]; // A
            src += 4;
            dst += 4;
        }
    }

    GdipBitmapUnlockBits(bmp, &data);
    GdipDisposeImage(bmp);

    GLuint tid = 0;
    glGenTextures(1, &tid);
    glBindTexture(GL_TEXTURE_2D, tid);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, (GLsizei)w, (GLsizei)h, 0, GL_RGBA, GL_UNSIGNED_BYTE, rgba);
    free(rgba);

    out->id = tid;
    out->w = (int)w;
    out->h = (int)h;
    return 1;
}

static void register_game_fonts(void) {
    const char *fonts[] = {
        "../dcmp/fonts/48_Cooper Black.ttf",
        "../dcmp/fonts/826_Cooper Black.ttf",
        "../dcmp/fonts/40_Arial.ttf",
        "../dcmp/fonts/479_Arial Black.ttf",
        "../dcmp/fonts/432_Calibri.ttf",
        "../dcmp/fonts/429_04b_09.ttf",
        NULL
    };
    for (int i = 0; fonts[i]; i++) {
        const unsigned char *fdata = NULL;
        unsigned int fsz = 0;
        if (win_vfs_find(fonts[i], &fdata, &fsz)) {
            DWORD nfonts = 0;
            AddFontMemResourceEx((PVOID)fdata, (DWORD)fsz, NULL, &nfonts);
        } else {
            AddFontResourceExA(fonts[i], FR_PRIVATE, NULL);
        }
    }
}

int gfx_init(HWND hwnd) {
    win_vfs_init();
    GdiplusStartupInput_C input;
    memset(&input, 0, sizeof(input));
    input.GdiplusVersion = 1;
    if (GdiplusStartup(&g_gdip_token, &input, NULL) != 0) {
        return 0;
    }

    register_game_fonts();

    g_hdc = GetDC(hwnd);
    PIXELFORMATDESCRIPTOR pfd;
    memset(&pfd, 0, sizeof(pfd));
    pfd.nSize = sizeof(pfd);
    pfd.nVersion = 1;
    pfd.dwFlags = PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER;
    pfd.iPixelType = PFD_TYPE_RGBA;
    pfd.cColorBits = 32;
    pfd.cAlphaBits = 8;
    pfd.iLayerType = PFD_MAIN_PLANE;

    int pf = ChoosePixelFormat(g_hdc, &pfd);
    if (!pf || !SetPixelFormat(g_hdc, pf, &pfd)) {
        return 0;
    }
    g_hglrc = wglCreateContext(g_hdc);
    if (!g_hglrc || !wglMakeCurrent(g_hdc, g_hglrc)) {
        return 0;
    }

    // Enable vsync if available
    typedef BOOL (WINAPI *PFNWGLSWAPINTERVALEXTPROC)(int);
    PFNWGLSWAPINTERVALEXTPROC wglSwapIntervalEXT =
        (PFNWGLSWAPINTERVALEXTPROC)wglGetProcAddress("wglSwapIntervalEXT");
    if (wglSwapIntervalEXT) wglSwapIntervalEXT(1);

    g_text_dc = CreateCompatibleDC(NULL);

    glEnable(GL_BLEND);
    glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    glDisable(GL_DEPTH_TEST);
    glDisable(GL_CULL_FACE);

    RECT rc;
    GetClientRect(hwnd, &rc);
    gfx_resize(rc.right - rc.left, rc.bottom - rc.top);
    return 1;
}

void gfx_shutdown(void) {
    for (int s = 0; s < SPR_COUNT; s++) {
        for (int f = 0; f < MAX_SPRITE_FRAMES; f++) {
            if (g_sprite_tex[s][f].id) glDeleteTextures(1, &g_sprite_tex[s][f].id);
        }
    }
    for (int b = 0; b < BTN_COUNT; b++) {
        for (int st = 0; st < 3; st++) {
            if (g_button_tex[b][st].id) glDeleteTextures(1, &g_button_tex[b][st].id);
        }
    }
    for (int e = 0; e < TEX_EXTRA_COUNT; e++) {
        if (g_extra_tex[e].id) glDeleteTextures(1, &g_extra_tex[e].id);
    }
    for (int p = 0; p < RIG_PART_COUNT; p++) {
        for (int f = 0; f < MAX_RIG_PART_FRAMES; f++) {
            if (g_rig_tex[p][f].id) glDeleteTextures(1, &g_rig_tex[p][f].id);
        }
    }
    for (int d = 0; d < DIRT_TEX_COUNT; d++) {
        if (g_dirt_tex[d].id) glDeleteTextures(1, &g_dirt_tex[d].id);
    }
    for (int i = 0; i < TEXT_CACHE_SIZE; i++) {
        if (g_text_cache[i].tex_id) glDeleteTextures(1, &g_text_cache[i].tex_id);
    }
    if (g_text_dc) DeleteDC(g_text_dc);
    if (g_hglrc) {
        wglMakeCurrent(NULL, NULL);
        wglDeleteContext(g_hglrc);
    }
    if (g_gdip_token) GdiplusShutdown(g_gdip_token);
}

void gfx_resize(int win_w, int win_h) {
    if (win_w < 1) win_w = 1;
    if (win_h < 1) win_h = 1;
    g_win_w = win_w;
    g_win_h = win_h;

    // Fit 700x500 stage inside window preserving exact aspect ratio
    float target = STAGE_W / STAGE_H;
    float cur = (float)win_w / (float)win_h;
    if (cur > target) {
        g_vp_h = win_h;
        g_vp_w = (int)roundf(win_h * target);
        g_vp_x = (win_w - g_vp_w) / 2;
        g_vp_y = 0;
    } else {
        g_vp_w = win_w;
        g_vp_h = (int)roundf(win_w / target);
        g_vp_x = 0;
        g_vp_y = (win_h - g_vp_h) / 2;
    }
}

void gfx_window_to_stage(int wx, int wy, float *sx, float *sy) {
    *sx = ((float)(wx - g_vp_x) / (float)g_vp_w) * STAGE_W;
    *sy = ((float)(wy - g_vp_y) / (float)g_vp_h) * STAGE_H;
}

void gfx_get_viewport(int *vx, int *vy, int *vw, int *vh) {
    *vx = g_vp_x; *vy = g_vp_y; *vw = g_vp_w; *vh = g_vp_h;
}

void gfx_begin_frame(float r, float g, float b) {
    g_frame_counter++;
    glViewport(0, 0, g_win_w, g_win_h);
    glDisable(GL_SCISSOR_TEST);
    glClearColor(0.08f, 0.12f, 0.18f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);

    glViewport(g_vp_x, g_vp_y, g_vp_w, g_vp_h);
    glEnable(GL_SCISSOR_TEST);
    glScissor(g_vp_x, g_vp_y, g_vp_w, g_vp_h);
    glClearColor(r, g, b, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);

    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    glOrtho(0.0, STAGE_W, STAGE_H, 0.0, -1.0, 1.0);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();
}

void gfx_end_frame(void) {
    glDisable(GL_SCISSOR_TEST);
    SwapBuffers(g_hdc);
}

void gfx_push_clip(float x, float y, float w, float h) {
    float sx = (float)g_vp_w / STAGE_W;
    float sy = (float)g_vp_h / STAGE_H;
    int px = g_vp_x + (int)floorf(x * sx);
    int py = g_vp_y + (int)floorf((STAGE_H - (y + h)) * sy);
    int pw = (int)ceilf(w * sx);
    int ph = (int)ceilf(h * sy);
    if (pw < 0) pw = 0;
    if (ph < 0) ph = 0;
    glScissor(px, py, pw, ph);
}

void gfx_pop_clip(void) {
    glScissor(g_vp_x, g_vp_y, g_vp_w, g_vp_h);
}

Texture *gfx_get_sprite_tex(enum SpriteId id, int frame) {
    if (id < 0 || id >= SPR_COUNT) return NULL;
    const SpriteDef *def = &g_sprite_defs[id];
    if (def->frames <= 0) return NULL;
    int fi = frame % def->frames;
    if (fi < 0) fi += def->frames;
    if (fi >= MAX_SPRITE_FRAMES) fi = fi % MAX_SPRITE_FRAMES;
    Texture *t = &g_sprite_tex[id][fi];
    if (!t->loaded) {
        if (id == SPR_ROOM_SINGLE && fi == 0) {
            load_png_to_gl("assets/ui/room_single_clean.png", t);
        } else if (id == SPR_ROOM_LUX && fi == 0) {
            load_png_to_gl("assets/ui/room_lux_clean.png", t);
        } else if (id == SPR_ROOM_LUX_PR && fi == 0) {
            load_png_to_gl("assets/ui/room_lux_pr_clean.png", t);
        } else if (id == SPR_MAIN_MENU_BACK && fi == 0) {
            load_png_to_gl("assets/ui/menu_back_clean.png", t);
        } else if (id == SPR_BACKGROUND && fi == 0) {
            load_png_to_gl("assets/ui/bg_clean.png", t);
        } else {
            char path[MAX_PATH];
            snprintf(path, sizeof(path), "%s/%d.png", def->dir, fi + 1);
            load_png_to_gl(path, t);
        }
    }
    return t->id ? t : NULL;
}

Texture *gfx_get_button_tex(enum ButtonId id, int state) {
    if (id < 0 || id >= BTN_COUNT) return NULL;
    if (state < 0) state = 0;
    if (state > 2) state = 2;
    Texture *t = &g_button_tex[id][state];
    if (!t->loaded) {
        static const char *names[3] = { "1_up.png", "2_over.png", "3_down.png" };
        char path[MAX_PATH];
        snprintf(path, sizeof(path), "%s/%s", g_button_defs[id].dir, names[state]);
        load_png_to_gl(path, t);
        if (!t->id && state != 0) {
            return gfx_get_button_tex(id, 0);
        }
    }
    return t->id ? t : NULL;
}

Texture *gfx_get_extra_tex(enum ExtraTex id) {
    if (id < 0 || id >= TEX_EXTRA_COUNT) return NULL;
    Texture *t = &g_extra_tex[id];
    if (!t->loaded) {
        load_png_to_gl(g_extra_paths[id], t);
    }
    return t->id ? t : NULL;
}

Texture *gfx_load_png_file(const char *path) {
    static Texture tmp;
    load_png_to_gl(path, &tmp);
    return tmp.id ? &tmp : NULL;
}

void gfx_draw_tex(Texture *t, float x, float y, float w, float h, int flip_x,
                  float r, float g, float b, float a) {
    if (!t || !t->id) return;
    glEnable(GL_TEXTURE_2D);
    glBindTexture(GL_TEXTURE_2D, t->id);
    glColor4f(r, g, b, a);
    float u0 = flip_x ? 1.0f : 0.0f;
    float u1 = flip_x ? 0.0f : 1.0f;
    glBegin(GL_QUADS);
    glTexCoord2f(u0, 0.0f); glVertex2f(x,     y);
    glTexCoord2f(u1, 0.0f); glVertex2f(x + w, y);
    glTexCoord2f(u1, 1.0f); glVertex2f(x + w, y + h);
    glTexCoord2f(u0, 1.0f); glVertex2f(x,     y + h);
    glEnd();
    glDisable(GL_TEXTURE_2D);
}

void gfx_draw_sprite(enum SpriteId id, int frame, float x, float y, float scale_x, float scale_y,
                     float r, float g, float b, float a) {
    Texture *t = gfx_get_sprite_tex(id, frame);
    if (!t) return;
    const SpriteDef *def = &g_sprite_defs[id];
    float ox = def->ox * scale_x;
    float oy = def->oy * scale_y;
    float w = (float)t->w * fabsf(scale_x);
    float h = (float)t->h * fabsf(scale_y);
    int flip = scale_x < 0.0f;
    float dx = flip ? (x + ox - w) : (x + ox);
    gfx_draw_tex(t, dx, y + oy, w, h, flip, r, g, b, a);
}

void gfx_draw_sprite_world(enum SpriteId id, int frame, float wx, float wy,
                           float cam_x, float cam_y, float zoom, int flip_x,
                           float r, float g, float b, float a) {
    Texture *t = gfx_get_sprite_tex(id, frame);
    if (!t) return;
    const SpriteDef *def = &g_sprite_defs[id];
    float sx = (wx - cam_x) * zoom + STAGE_W * 0.5f;
    float sy = (wy - cam_y) * zoom + STAGE_H * 0.5f;
    float w = (float)t->w * zoom;
    float h = (float)t->h * zoom;
    float dx = flip_x ? (sx - (def->ox + (float)t->w) * zoom) : (sx + def->ox * zoom);
    float dy = sy + def->oy * zoom;
    if (dx + w < -20 || dx > STAGE_W + 20 || dy + h < -20 || dy > STAGE_H + 20) return;
    gfx_draw_tex(t, dx, dy, w, h, flip_x, r, g, b, a);
}

void gfx_draw_button(enum ButtonId id, int state, float x, float y, float scale_x, float scale_y, float a) {
    Texture *t = gfx_get_button_tex(id, state);
    if (!t) return;
    const ButtonDef *def = &g_button_defs[id];
    gfx_draw_tex(t, x + def->ox * scale_x, y + def->oy * scale_y,
                 (float)t->w * scale_x, (float)t->h * scale_y, 0, 1, 1, 1, a);
}

void gfx_draw_extra(enum ExtraTex id, float x, float y, float w, float h, float a) {
    Texture *t = gfx_get_extra_tex(id);
    if (!t) return;
    if (w <= 0) w = (float)t->w;
    if (h <= 0) h = (float)t->h;
    gfx_draw_tex(t, x, y, w, h, 0, 1, 1, 1, a);
}

void gfx_fill_rect(float x, float y, float w, float h, float r, float g, float b, float a) {
    glColor4f(r, g, b, a);
    glBegin(GL_QUADS);
    glVertex2f(x,     y);
    glVertex2f(x + w, y);
    glVertex2f(x + w, y + h);
    glVertex2f(x,     y + h);
    glEnd();
}

void gfx_stroke_rect(float x, float y, float w, float h, float thickness, float r, float g, float b, float a) {
    gfx_fill_rect(x, y, w, thickness, r, g, b, a);
    gfx_fill_rect(x, y + h - thickness, w, thickness, r, g, b, a);
    gfx_fill_rect(x, y, thickness, h, r, g, b, a);
    gfx_fill_rect(x + w - thickness, y, thickness, h, r, g, b, a);
}

void gfx_fill_round_rect(float x, float y, float w, float h, float radius, float r, float g, float b, float a) {
    if (radius <= 0.5f) {
        gfx_fill_rect(x, y, w, h, r, g, b, a);
        return;
    }
    if (radius > w * 0.5f) radius = w * 0.5f;
    if (radius > h * 0.5f) radius = h * 0.5f;
    const int seg = 6;
    glColor4f(r, g, b, a);
    // Clean exact quarter-circle fan order: TR, BR, BL, TL
    glBegin(GL_POLYGON);
    const float corners[4][3] = {
        { x + w - radius, y + radius,     -1.5707963f },
        { x + w - radius, y + h - radius,  0.0f       },
        { x + radius,     y + h - radius,  1.5707963f },
        { x + radius,     y + radius,      3.1415926f },
    };
    for (int c = 0; c < 4; c++) {
        for (int i = 0; i <= seg; i++) {
            float ang = corners[c][2] + 1.5707963f * (float)i / (float)seg;
            glVertex2f(corners[c][0] + cosf(ang) * radius,
                       corners[c][1] + sinf(ang) * radius);
        }
    }
    glEnd();
}

void gfx_fill_gradient_v(float x, float y, float w, float h,
                         float r0, float g0, float b0, float a0,
                         float r1, float g1, float b1, float a1) {
    glBegin(GL_QUADS);
    glColor4f(r0, g0, b0, a0); glVertex2f(x,     y);     glVertex2f(x + w, y);
    glColor4f(r1, g1, b1, a1); glVertex2f(x + w, y + h); glVertex2f(x,     y + h);
    glEnd();
}

void gfx_fill_gradient_h(float x, float y, float w, float h,
                         float r0, float g0, float b0, float a0,
                         float r1, float g1, float b1, float a1) {
    glBegin(GL_QUADS);
    glColor4f(r0, g0, b0, a0); glVertex2f(x,     y);
    glColor4f(r1, g1, b1, a1); glVertex2f(x + w, y);
    glColor4f(r1, g1, b1, a1); glVertex2f(x + w, y + h);
    glColor4f(r0, g0, b0, a0); glVertex2f(x,     y + h);
    glEnd();
}

void gfx_draw_line(float x1, float y1, float x2, float y2, float thickness, float r, float g, float b, float a) {
    glColor4f(r, g, b, a);
    glLineWidth(thickness);
    glBegin(GL_LINES);
    glVertex2f(x1, y1);
    glVertex2f(x2, y2);
    glEnd();
}

void gfx_draw_line_grad(float x1, float y1, float x2, float y2, float thickness,
                        float r0, float g0, float b0, float a0,
                        float r1, float g1, float b1, float a1) {
    glLineWidth(thickness);
    glBegin(GL_LINES);
    glColor4f(r0, g0, b0, a0); glVertex2f(x1, y1);
    glColor4f(r1, g1, b1, a1); glVertex2f(x2, y2);
    glEnd();
}

void gfx_fill_circle(float cx, float cy, float radius, float r, float g, float b, float a) {
    glColor4f(r, g, b, a);
    glBegin(GL_TRIANGLE_FAN);
    glVertex2f(cx, cy);
    for (int i = 0; i <= 20; i++) {
        float ang = (float)i * 6.2831853f / 20.0f;
        glVertex2f(cx + cosf(ang) * radius, cy + sinf(ang) * radius);
    }
    glEnd();
}

// ---- GDI Antialiased Text Renderer -> Cached OpenGL Texture ----
static TextEntry *render_text_cached(const char *text, float size_px, const char *font_name,
                                     int bold, unsigned int rgba, unsigned int outline_rgba,
                                     int max_w, int align) {
    if (!text || !text[0]) return NULL;
    const char *fname = (font_name && font_name[0]) ? font_name : "Arial";
    int isz = (int)roundf(size_px * 2.0f); // 2x supersampled for crisp text at any window size
    if (isz < 10) isz = 10;
    if (isz > 96) isz = 96;
    int imw = max_w > 0 ? max_w * 2 : 0;

    int free_idx = -1, lru_idx = 0;
    unsigned int lru_age = 0xFFFFFFFFu;
    for (int i = 0; i < TEXT_CACHE_SIZE; i++) {
        TextEntry *e = &g_text_cache[i];
        if (e->valid && e->size_px == isz && e->bold == bold && e->max_w == imw &&
            e->align == align && e->rgba == rgba && e->outline_rgba == outline_rgba &&
            strcmp(e->font, fname) == 0 && strcmp(e->text, text) == 0) {
            e->last_used = g_frame_counter;
            return e;
        }
        if (!e->valid && free_idx < 0) free_idx = i;
        if (e->valid && e->last_used < lru_age) {
            lru_age = e->last_used;
            lru_idx = i;
        }
    }

    TextEntry *e = &g_text_cache[free_idx >= 0 ? free_idx : lru_idx];
    if (e->tex_id) glDeleteTextures(1, &e->tex_id);
    memset(e, 0, sizeof(*e));
    strncpy(e->text, text, sizeof(e->text) - 1);
    strncpy(e->font, fname, sizeof(e->font) - 1);
    e->size_px = isz;
    e->bold = bold;
    e->max_w = imw;
    e->align = align;
    e->rgba = rgba;
    e->outline_rgba = outline_rgba;
    e->last_used = g_frame_counter;
    e->valid = 1;

    HFONT hfont = CreateFontA(-isz, 0, 0, 0, bold ? FW_BOLD : FW_NORMAL, 0, 0, 0,
                              DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS,
                              ANTIALIASED_QUALITY, DEFAULT_PITCH | FF_DONTCARE, fname);
    HFONT old_font = (HFONT)SelectObject(g_text_dc, hfont);

    WCHAR wtext[256];
    int wlen = MultiByteToWideChar(CP_UTF8, 0, text, -1, wtext, 256) - 1;
    if (wlen <= 0) {
        SelectObject(g_text_dc, old_font);
        DeleteObject(hfont);
        e->valid = 0;
        return NULL;
    }

    int pad = (outline_rgba & 0xFF) ? 4 : 2;
    RECT rc = { 0, 0, imw > 0 ? imw : 2048, 0 };
    UINT fmt = DT_NOPREFIX | (imw > 0 ? (DT_WORDBREAK | (align == 1 ? DT_CENTER : align == 2 ? DT_RIGHT : DT_LEFT)) : DT_SINGLELINE);
    DrawTextW(g_text_dc, wtext, wlen, &rc, fmt | DT_CALCRECT);

    int bw = (imw > 0 ? imw : (rc.right - rc.left)) + pad * 2;
    int bh = (rc.bottom - rc.top) + pad * 2;
    if (bw < 4) bw = 4;
    if (bh < 4) bh = 4;
    if (bw > 1400) bw = 1400;
    if (bh > 600) bh = 600;

    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = bw;
    bmi.bmiHeader.biHeight = -bh; // top-down
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    void *bits = NULL;
    HBITMAP hbm = CreateDIBSection(g_text_dc, &bmi, DIB_RGB_COLORS, &bits, NULL, 0);
    HBITMAP old_bm = (HBITMAP)SelectObject(g_text_dc, hbm);
    memset(bits, 0, (size_t)bw * (size_t)bh * 4);

    // Render white-on-black mask with GDI, then tint with exact RGBA + optional outline
    SetBkMode(g_text_dc, TRANSPARENT);
    SetTextColor(g_text_dc, RGB(255, 255, 255));
    RECT draw_rc = { pad, pad, bw - pad, bh - pad };
    DrawTextW(g_text_dc, wtext, wlen, &draw_rc, fmt);
    GdiFlush();

    unsigned char *mask = (unsigned char *)malloc((size_t)bw * (size_t)bh);
    unsigned char *out_px = (unsigned char *)calloc((size_t)bw * (size_t)bh * 4, 1);
    const unsigned char *src = (const unsigned char *)bits;
    for (int i = 0; i < bw * bh; i++) {
        // Take max channel from antialiased grayscale glyph
        unsigned char m = src[i * 4 + 1];
        if (src[i * 4 + 2] > m) m = src[i * 4 + 2];
        mask[i] = m;
    }

    unsigned char fr = (rgba >> 24) & 0xFF;
    unsigned char fg = (rgba >> 16) & 0xFF;
    unsigned char fb = (rgba >> 8)  & 0xFF;
    unsigned char fa = rgba & 0xFF;

    unsigned char or_ = (outline_rgba >> 24) & 0xFF;
    unsigned char og  = (outline_rgba >> 16) & 0xFF;
    unsigned char ob  = (outline_rgba >> 8)  & 0xFF;
    unsigned char oa  = outline_rgba & 0xFF;

    if (oa > 0) {
        for (int y = 0; y < bh; y++) {
            for (int x = 0; x < bw; x++) {
                int maxm = 0;
                for (int dy = -2; dy <= 2; dy++) {
                    int ny = y + dy;
                    if (ny < 0 || ny >= bh) continue;
                    for (int dx = -2; dx <= 2; dx++) {
                        int nx = x + dx;
                        if (nx < 0 || nx >= bw) continue;
                        if (dx * dx + dy * dy <= 5) {
                            int mv = mask[ny * bw + nx];
                            if (mv > maxm) maxm = mv;
                        }
                    }
                }
                int idx = (y * bw + x) * 4;
                if (maxm > 0) {
                    out_px[idx + 0] = or_;
                    out_px[idx + 1] = og;
                    out_px[idx + 2] = ob;
                    out_px[idx + 3] = (unsigned char)((maxm * oa) / 255);
                }
            }
        }
    }

    // Composite glyph fill over outline
    for (int i = 0; i < bw * bh; i++) {
        unsigned char m = mask[i];
        if (!m) continue;
        float sa = ((float)m * (float)fa) / (255.0f * 255.0f);
        float da = (float)out_px[i * 4 + 3] / 255.0f;
        float na = sa + da * (1.0f - sa);
        if (na > 0.0f) {
            out_px[i * 4 + 0] = (unsigned char)((fr * sa + out_px[i * 4 + 0] * da * (1.0f - sa)) / na);
            out_px[i * 4 + 1] = (unsigned char)((fg * sa + out_px[i * 4 + 1] * da * (1.0f - sa)) / na);
            out_px[i * 4 + 2] = (unsigned char)((fb * sa + out_px[i * 4 + 2] * da * (1.0f - sa)) / na);
            out_px[i * 4 + 3] = (unsigned char)(na * 255.0f);
        }
    }

    free(mask);
    SelectObject(g_text_dc, old_bm);
    DeleteObject(hbm);
    SelectObject(g_text_dc, old_font);
    DeleteObject(hfont);

    GLuint tid = 0;
    glGenTextures(1, &tid);
    glBindTexture(GL_TEXTURE_2D, tid);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, bw, bh, 0, GL_RGBA, GL_UNSIGNED_BYTE, out_px);
    free(out_px);

    e->tex_id = tid;
    e->w = bw;
    e->h = bh;
    return e;
}

void gfx_draw_text(const char *text, float x, float y, float size_px, const char *font_name,
                   int bold, unsigned int rgba, int align, unsigned int outline_rgba) {
    TextEntry *e = render_text_cached(text, size_px, font_name, bold, rgba, outline_rgba, 0, 0);
    if (!e) return;
    float dw = (float)e->w * 0.5f;
    float dh = (float)e->h * 0.5f;
    float dx = x;
    if (align == 1) dx -= dw * 0.5f;
    else if (align == 2) dx -= dw;
    Texture t = { e->tex_id, e->w, e->h, 1 };
    gfx_draw_tex(&t, dx, y, dw, dh, 0, 1, 1, 1, 1);
}

void gfx_draw_text_wrapped(const char *text, float x, float y, float max_w, float size_px,
                           const char *font_name, int bold, unsigned int rgba, int align) {
    TextEntry *e = render_text_cached(text, size_px, font_name, bold, rgba, 0, (int)max_w, align);
    if (!e) return;
    float dw = (float)e->w * 0.5f;
    float dh = (float)e->h * 0.5f;
    Texture t = { e->tex_id, e->w, e->h, 1 };
    gfx_draw_tex(&t, x, y, dw, dh, 0, 1, 1, 1, 1);
}

void gfx_draw_text_world(const char *text, float wx, float wy, float cam_x, float cam_y, float zoom,
                         float size_px, unsigned int rgba, unsigned int outline_rgba) {
    float sx = (wx - cam_x) * zoom + STAGE_W * 0.5f;
    float sy = (wy - cam_y) * zoom + STAGE_H * 0.5f;
    gfx_draw_text(text, sx, sy, size_px * zoom, "Arial", 1, rgba, 1, outline_rgba);
}

static Texture *get_rig_part_tex(enum RigPartId pid, int frame) {
    if (pid < 0 || pid >= RIG_PART_COUNT) return NULL;
    const RigPartDef *def = &g_rig_parts[pid];
    if (def->frames <= 0) return NULL;
    int fi = frame % def->frames;
    if (fi < 0) fi += def->frames;
    if (fi >= MAX_RIG_PART_FRAMES) fi = fi % MAX_RIG_PART_FRAMES;
    Texture *t = &g_rig_tex[pid][fi];
    if (!t->loaded) {
        char path[MAX_PATH];
        snprintf(path, sizeof(path), "%s/%d.png", def->dir, fi + 1);
        load_png_to_gl(path, t);
    }
    return t->id ? t : NULL;
}

void gfx_draw_char_rig(int rig_kind, int frame, const CharLook *look,
                       float x, float y, float scale, int flip_x, float alpha) {
    gfx_draw_char_rig_tint(rig_kind, frame, look, x, y, scale, flip_x, 1.0f, 1.0f, 1.0f, alpha);
}

void gfx_draw_char_rig_tint(int rig_kind, int frame, const CharLook *look,
                            float x, float y, float scale, int flip_x,
                            float r, float g, float b, float alpha) {
    const RigFrame *rf = NULL;
    if (rig_kind == 1) {
        int fi = frame % G_RIG_MAID_FRAMES;
        if (fi < 0) fi += G_RIG_MAID_FRAMES;
        rf = &g_rig_maid[fi];
    } else if (rig_kind == 2) {
        rf = &g_rig_idle[0];
    } else {
        int fi = frame % G_RIG_WALK_FRAMES;
        if (fi < 0) fi += G_RIG_WALK_FRAMES;
        rf = &g_rig_walk[fi];
    }

    float dir = flip_x ? -scale : scale;
    for (int i = 0; i < rf->count; i++) {
        const RigLayer *ly = &rf->layers[i];
        enum RigPartId pid = PART_LEG;
        int pf = 0;
        switch (ly->slot) {
        case 0: pid = PART_LEG;    pf = look->leg;   break;
        case 1: pid = PART_LEG;    pf = look->leg;   break;
        case 2: pid = PART_HEAD;   pf = look->head;  break;
        case 3: pid = PART_TORSO;  pf = look->torso; break;
        case 4: if (!look->has_bag) continue; pid = PART_BAG; pf = look->bag; break;
        case 5: pid = PART_ARM;    pf = look->torso; break;
        case 6: pid = PART_HAIR;   pf = look->hair;  break;
        case 7: pid = PART_HOOVER; pf = 0;           break;
        default: continue;
        }
        Texture *t = get_rig_part_tex(pid, pf);
        if (!t) continue;
        const RigPartDef *def = &g_rig_parts[pid];
        // SWF affine transform: x' = sx*u + r1*v + tx, y' = r0*u + sy*v + ty
        float u0 = def->ox, v0 = def->oy;
        float u1 = def->ox + (float)t->w, v1 = def->oy + (float)t->h;
        float px[4] = {
            x + dir   * (ly->sx * u0 + ly->r1 * v0 + ly->tx),
            x + dir   * (ly->sx * u1 + ly->r1 * v0 + ly->tx),
            x + dir   * (ly->sx * u1 + ly->r1 * v1 + ly->tx),
            x + dir   * (ly->sx * u0 + ly->r1 * v1 + ly->tx),
        };
        float py[4] = {
            y + scale * (ly->r0 * u0 + ly->sy * v0 + ly->ty),
            y + scale * (ly->r0 * u1 + ly->sy * v0 + ly->ty),
            y + scale * (ly->r0 * u1 + ly->sy * v1 + ly->ty),
            y + scale * (ly->r0 * u0 + ly->sy * v1 + ly->ty),
        };
        glEnable(GL_TEXTURE_2D);
        glBindTexture(GL_TEXTURE_2D, t->id);
        glColor4f(r, g, b, alpha);
        glBegin(GL_QUADS);
        glTexCoord2f(0.0f, 0.0f); glVertex2f(px[0], py[0]);
        glTexCoord2f(1.0f, 0.0f); glVertex2f(px[1], py[1]);
        glTexCoord2f(1.0f, 1.0f); glVertex2f(px[2], py[2]);
        glTexCoord2f(0.0f, 1.0f); glVertex2f(px[3], py[3]);
        glEnd();
        glDisable(GL_TEXTURE_2D);
    }
}

void gfx_draw_room_dirt(int room_tier, int dirt_level, float wx, float wy,
                        float cam_x, float cam_y, float zoom) {
    if (dirt_level <= 0) return;
    if (dirt_level > 9) dirt_level = 9;
    const RoomDirtSlot *slots = (room_tier == 2) ? g_room_dirt_prlux :
                                (room_tier == 1) ? g_room_dirt_lux :
                                                   g_room_dirt_single;
    float sx_base = (wx - cam_x) * zoom + STAGE_W * 0.5f;
    float sy_base = (wy - cam_y) * zoom + STAGE_H * 0.5f;
    for (int i = 0; i < dirt_level; i++) {
        int ti = slots[i].tex_idx;
        Texture *t = &g_dirt_tex[ti];
        if (!t->loaded) {
            load_png_to_gl(g_dirt_tex_defs[ti].path, t);
        }
        if (!t->id) continue;
        float dx = sx_base + (slots[i].tx + g_dirt_tex_defs[ti].ox) * zoom;
        float dy = sy_base + (slots[i].ty + g_dirt_tex_defs[ti].oy) * zoom;
        gfx_draw_tex(t, dx, dy, (float)t->w * zoom, (float)t->h * zoom, 0, 1, 1, 1, 1);
    }
}
