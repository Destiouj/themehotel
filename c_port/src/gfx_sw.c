#include "gfx.h"
#include "../generated/char_rig.h"
#include "../generated/room_dirt.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>

#define FB_W 700
#define FB_H 500

#define PAK_KIND_SPRITE   0
#define PAK_KIND_BUTTON   1
#define PAK_KIND_EXTRA    2
#define PAK_KIND_RIGPART  3
#define PAK_KIND_DIRT     4
#define PAK_KIND_FONT     5
#define PAK_KIND_SFX      6

#define MAX_TEX_CACHE_BYTES (24u * 1024u * 1024u)
#define MAX_TEX_SLOTS       512
#define MAX_FONT_SLOTS      36

typedef struct PakEntry {
    uint16_t kind;
    uint16_t id;
    uint16_t frame;
    uint16_t enc;
    uint32_t offset;
    uint32_t size;
    uint16_t w;
    uint16_t h;
} PakEntry;

typedef struct SwTex {
    int valid;
    uint16_t kind, id, frame;
    int w, h;
    uint32_t *px; /* 0xAARRGGBB */
    uint32_t bytes;
    uint32_t last_used;
    Texture handle;
} SwTex;

typedef struct SwGlyph {
    uint8_t w, h, adv;
    int8_t xoff, yoff;
    uint8_t *alpha;
} SwGlyph;

typedef struct SwFont {
    int valid;
    int font_idx;
    int size_px;
    int ascent;
    int line_h;
    SwGlyph glyphs[95];
} SwFont;

static uint32_t g_fb[FB_W * FB_H];
static FILE    *g_pak = NULL;
static const uint8_t *g_pak_mem = NULL;
static uint32_t g_pak_mem_sz = 0;
static PakEntry *g_idx = NULL;
static uint32_t g_idx_count = 0;

static SwTex    g_tex[MAX_TEX_SLOTS];
static uint32_t g_tex_bytes = 0;
static uint32_t g_frame_tick = 1;

static SwFont   g_fonts[MAX_FONT_SLOTS];
static int      g_font_count = 0;

static int g_clip_stack[8][4];
static int g_clip_sp = 0;
static int g_cx0 = 0, g_cy0 = 0, g_cx1 = FB_W, g_cy1 = FB_H;

static uint16_t rd_be16(const uint8_t *p) {
    return (uint16_t)(((uint16_t)p[0] << 8) | (uint16_t)p[1]);
}

static uint32_t rd_be32(const uint8_t *p) {
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] << 8)  |  (uint32_t)p[3];
}

static uint32_t pack_argb(uint8_t a, uint8_t r, uint8_t g, uint8_t b) {
    return ((uint32_t)a << 24) | ((uint32_t)r << 16) | ((uint32_t)g << 8) | (uint32_t)b;
}

static uint8_t clamp_u8(int v) {
    if (v < 0) return 0;
    if (v > 255) return 255;
    return (uint8_t)v;
}

static uint8_t f_to_u8(float f) {
    if (f <= 0.0f) return 0;
    if (f >= 1.0f) return 255;
    return (uint8_t)(f * 255.0f + 0.5f);
}

static int pak_read_at(uint32_t offset, void *dst, uint32_t sz) {
    if (g_pak_mem) {
        if (offset > g_pak_mem_sz || sz > g_pak_mem_sz - offset) return 0;
        memcpy(dst, g_pak_mem + offset, sz);
        return 1;
    }
    if (!g_pak) return 0;
    fseek(g_pak, (long)offset, SEEK_SET);
    return fread(dst, 1, sz, g_pak) == sz;
}

static const PakEntry *pak_find(uint16_t kind, uint16_t id, uint16_t frame) {
    uint32_t lo = 0, hi = g_idx_count;
    while (lo < hi) {
        uint32_t mid = lo + ((hi - lo) >> 1);
        const PakEntry *e = &g_idx[mid];
        int cmp = 0;
        if (e->kind != kind) cmp = (e->kind < kind) ? -1 : 1;
        else if (e->id != id) cmp = (e->id < id) ? -1 : 1;
        else if (e->frame != frame) cmp = (e->frame < frame) ? -1 : 1;
        if (cmp == 0) return e;
        if (cmp < 0) lo = mid + 1;
        else hi = mid;
    }
    return NULL;
}

static void evict_one_tex(void) {
    int lru = -1;
    uint32_t best = 0xFFFFFFFFu;
    for (int i = 0; i < MAX_TEX_SLOTS; i++) {
        if (!g_tex[i].valid || !g_tex[i].px) continue;
        if (g_tex[i].last_used < best) {
            best = g_tex[i].last_used;
            lru = i;
        }
    }
    if (lru >= 0) {
        free(g_tex[lru].px);
        if (g_tex_bytes >= g_tex[lru].bytes) g_tex_bytes -= g_tex[lru].bytes;
        else g_tex_bytes = 0;
        memset(&g_tex[lru], 0, sizeof(SwTex));
    }
}

static int decode_argb_rle(const uint8_t *src, uint32_t src_sz, uint32_t *dst, uint32_t npix) {
    uint32_t si = 0, di = 0;
    while (di < npix && si < src_sz) {
        uint8_t ctrl = src[si++];
        if (ctrl < 128u) {
            uint32_t cnt = (uint32_t)ctrl + 1u;
            if (si + 4u > src_sz) return 0;
            uint32_t px = rd_be32(src + si);
            si += 4u;
            if (di + cnt > npix) cnt = npix - di;
            for (uint32_t k = 0; k < cnt; k++) dst[di++] = px;
        } else {
            uint32_t cnt = (uint32_t)ctrl - 127u;
            if (di + cnt > npix) cnt = npix - di;
            for (uint32_t k = 0; k < cnt; k++) {
                if (si + 4u > src_sz) return 0;
                dst[di++] = rd_be32(src + si);
                si += 4u;
            }
        }
    }
    return di == npix;
}

static SwTex *load_tex(uint16_t kind, uint16_t id, uint16_t frame) {
    for (int i = 0; i < MAX_TEX_SLOTS; i++) {
        SwTex *t = &g_tex[i];
        if (t->valid && t->kind == kind && t->id == id && t->frame == frame) {
            t->last_used = g_frame_tick;
            return t;
        }
    }
    const PakEntry *e = pak_find(kind, id, frame);
    if (!e || e->enc != 1 || e->w == 0 || e->h == 0 || (!g_pak && !g_pak_mem)) return NULL;

    uint32_t npix = (uint32_t)e->w * (uint32_t)e->h;
    uint32_t bytes = npix * 4u;
    while (g_tex_bytes + bytes > MAX_TEX_CACHE_BYTES) {
        uint32_t before = g_tex_bytes;
        evict_one_tex();
        if (g_tex_bytes == before) break;
    }

    int slot = -1;
    for (int i = 0; i < MAX_TEX_SLOTS; i++) {
        if (!g_tex[i].valid) { slot = i; break; }
    }
    if (slot < 0) {
        evict_one_tex();
        for (int i = 0; i < MAX_TEX_SLOTS; i++) {
            if (!g_tex[i].valid) { slot = i; break; }
        }
        if (slot < 0) return NULL;
    }

    uint32_t *px = (uint32_t *)calloc(npix, 4u);
    if (!px) return NULL;
    int decoded = 0;
    if (g_pak_mem) {
        if (e->offset <= g_pak_mem_sz && e->size <= g_pak_mem_sz - e->offset) {
            decoded = decode_argb_rle(g_pak_mem + e->offset, e->size, px, npix);
        }
    } else {
        uint8_t *raw = (uint8_t *)malloc(e->size);
        if (!raw) { free(px); return NULL; }
        if (pak_read_at(e->offset, raw, e->size)) {
            decoded = decode_argb_rle(raw, e->size, px, npix);
        }
        free(raw);
    }
    if (!decoded) {
        free(px);
        return NULL;
    }

    SwTex *t = &g_tex[slot];
    t->valid = 1;
    t->kind = kind;
    t->id = id;
    t->frame = frame;
    t->w = (int)e->w;
    t->h = (int)e->h;
    t->px = px;
    t->bytes = bytes;
    t->last_used = g_frame_tick;
    t->handle.id = (unsigned int)(slot + 1);
    t->handle.w = t->w;
    t->handle.h = t->h;
    t->handle.loaded = 1;
    g_tex_bytes += bytes;
    return t;
}

static SwTex *tex_from_handle(Texture *h) {
    if (!h || h->id == 0 || h->id > MAX_TEX_SLOTS) return NULL;
    SwTex *t = &g_tex[h->id - 1];
    if (!t->valid || !t->px) return NULL;
    t->last_used = g_frame_tick;
    return t;
}

static void load_all_fonts(void) {
    g_font_count = 0;
    for (uint32_t i = 0; i < g_idx_count && g_font_count < MAX_FONT_SLOTS; i++) {
        const PakEntry *e = &g_idx[i];
        if (e->kind != PAK_KIND_FONT || e->enc != 2) continue;
        uint8_t *buf = (uint8_t *)malloc(e->size);
        if (!buf) continue;
        if (!pak_read_at(e->offset, buf, e->size)) { free(buf); continue; }

        SwFont *f = &g_fonts[g_font_count++];
        memset(f, 0, sizeof(*f));
        f->valid = 1;
        f->font_idx = (int)e->id;
        f->size_px = (int)e->frame;
        f->ascent = (int)e->w;
        f->line_h = (int)e->h;

        uint32_t pos = 0;
        for (int g = 0; g < 95; g++) {
            if (pos + 5u > e->size) break;
            SwGlyph *gl = &f->glyphs[g];
            gl->w = buf[pos++];
            gl->h = buf[pos++];
            gl->adv = buf[pos++];
            gl->xoff = (int8_t)buf[pos++];
            gl->yoff = (int8_t)buf[pos++];
            uint32_t sz = (uint32_t)gl->w * (uint32_t)gl->h;
            if (sz > 0 && pos + sz <= e->size) {
                gl->alpha = (uint8_t *)malloc(sz);
                if (gl->alpha) memcpy(gl->alpha, buf + pos, sz);
            }
            pos += sz;
        }
        free(buf);
    }
}

int gfx_sw_load_sfx(int sfx_id, unsigned char **out_pcm, unsigned int *out_len) {
    if ((!g_pak && !g_pak_mem) || !out_pcm || !out_len) return 0;
    const PakEntry *e = pak_find(PAK_KIND_SFX, (uint16_t)sfx_id, 0);
    if (!e || e->enc != 3 || e->size == 0) return 0;
    unsigned char *buf = (unsigned char *)malloc(e->size);
    if (!buf) return 0;
    if (!pak_read_at(e->offset, buf, e->size)) {
        free(buf);
        return 0;
    }
    *out_pcm = buf;
    *out_len = (unsigned int)e->size;
    return 1;
}

static int gfx_parse_pak_index(void) {
    uint8_t hdr[16];
    if (!pak_read_at(0, hdr, 16)) return 0;
    if (memcmp(hdr, "THPK", 4) != 0 || rd_be32(hdr + 4) != 1u) return 0;
    uint32_t count = rd_be32(hdr + 8);
    uint32_t idx_off = rd_be32(hdr + 12);
    g_idx = (PakEntry *)malloc((size_t)count * sizeof(PakEntry));
    if (!g_idx) return 0;
    for (uint32_t i = 0; i < count; i++) {
        uint8_t row[20];
        if (!pak_read_at(idx_off + i * 20u, row, 20)) {
            free(g_idx); g_idx = NULL;
            return 0;
        }
        g_idx[i].kind   = rd_be16(row + 0);
        g_idx[i].id     = rd_be16(row + 2);
        g_idx[i].frame  = rd_be16(row + 4);
        g_idx[i].enc    = rd_be16(row + 6);
        g_idx[i].offset = rd_be32(row + 8);
        g_idx[i].size   = rd_be32(row + 12);
        g_idx[i].w      = rd_be16(row + 16);
        g_idx[i].h      = rd_be16(row + 18);
    }
    g_idx_count = count;
    load_all_fonts();
    memset(g_fb, 0, sizeof(g_fb));
    return 1;
}

int gfx_init_mem(const unsigned char *data, unsigned int size) {
    if (!data || size < 16u) return 0;
    g_pak = NULL;
    g_pak_mem = (const uint8_t *)data;
    g_pak_mem_sz = (uint32_t)size;
    if (!gfx_parse_pak_index()) {
        g_pak_mem = NULL;
        g_pak_mem_sz = 0;
        return 0;
    }
    return 1;
}

int gfx_init(const char *pak_path) {
    const char *candidates[4] = {
        pak_path,
        "themehotel.pak",
        "assets/themehotel.pak",
        "c_port/assets/themehotel.pak"
    };
    g_pak_mem = NULL;
    g_pak_mem_sz = 0;
    g_pak = NULL;
    for (int i = 0; i < 4; i++) {
        if (!candidates[i] || !candidates[i][0]) continue;
        g_pak = fopen(candidates[i], "rb");
        if (g_pak) break;
    }
    if (!g_pak) return 0;
    if (!gfx_parse_pak_index()) {
        fclose(g_pak);
        g_pak = NULL;
        return 0;
    }
    return 1;
}

void gfx_shutdown(void) {
    for (int i = 0; i < MAX_TEX_SLOTS; i++) {
        if (g_tex[i].px) free(g_tex[i].px);
    }
    memset(g_tex, 0, sizeof(g_tex));
    g_tex_bytes = 0;
    for (int f = 0; f < g_font_count; f++) {
        for (int g = 0; g < 95; g++) {
            if (g_fonts[f].glyphs[g].alpha) free(g_fonts[f].glyphs[g].alpha);
        }
    }
    g_font_count = 0;
    free(g_idx); g_idx = NULL; g_idx_count = 0;
    if (g_pak) { fclose(g_pak); g_pak = NULL; }
    g_pak_mem = NULL; g_pak_mem_sz = 0;
}

const unsigned int *gfx_sw_framebuffer(void) {
    return (const unsigned int *)g_fb;
}

void gfx_resize(int win_w, int win_h) { (void)win_w; (void)win_h; }

void gfx_begin_frame(float r, float g, float b) {
    g_frame_tick++;
    g_clip_sp = 0;
    g_cx0 = 0; g_cy0 = 0; g_cx1 = FB_W; g_cy1 = FB_H;
    uint32_t col = pack_argb(255, f_to_u8(r), f_to_u8(g), f_to_u8(b));
    for (int i = 0; i < FB_W * FB_H; i++) g_fb[i] = col;
}

void gfx_end_frame(void) {}

void gfx_window_to_stage(int wx, int wy, float *sx, float *sy) {
    if (sx) *sx = (float)wx;
    if (sy) *sy = (float)wy;
}

void gfx_get_viewport(int *vx, int *vy, int *vw, int *vh) {
    if (vx) *vx = 0;
    if (vy) *vy = 0;
    if (vw) *vw = FB_W;
    if (vh) *vh = FB_H;
}

void gfx_push_clip(float x, float y, float w, float h) {
    if (g_clip_sp < 8) {
        g_clip_stack[g_clip_sp][0] = g_cx0;
        g_clip_stack[g_clip_sp][1] = g_cy0;
        g_clip_stack[g_clip_sp][2] = g_cx1;
        g_clip_stack[g_clip_sp][3] = g_cy1;
        g_clip_sp++;
    }
    int nx0 = (int)floorf(x);
    int ny0 = (int)floorf(y);
    int nx1 = (int)ceilf(x + w);
    int ny1 = (int)ceilf(y + h);
    if (nx0 > g_cx0) g_cx0 = nx0;
    if (ny0 > g_cy0) g_cy0 = ny0;
    if (nx1 < g_cx1) g_cx1 = nx1;
    if (ny1 < g_cy1) g_cy1 = ny1;
}

void gfx_pop_clip(void) {
    if (g_clip_sp > 0) {
        g_clip_sp--;
        g_cx0 = g_clip_stack[g_clip_sp][0];
        g_cy0 = g_clip_stack[g_clip_sp][1];
        g_cx1 = g_clip_stack[g_clip_sp][2];
        g_cy1 = g_clip_stack[g_clip_sp][3];
    } else {
        g_cx0 = 0; g_cy0 = 0; g_cx1 = FB_W; g_cy1 = FB_H;
    }
}

static void blend_px(int x, int y, uint8_t sr, uint8_t sg, uint8_t sb, uint8_t sa) {
    if (sa == 0 || x < g_cx0 || x >= g_cx1 || y < g_cy0 || y >= g_cy1) return;
    uint32_t *dst = &g_fb[y * FB_W + x];
    if (sa == 255) {
        *dst = pack_argb(255, sr, sg, sb);
        return;
    }
    uint32_t d = *dst;
    uint32_t dr = (d >> 16) & 0xFFu;
    uint32_t dg = (d >> 8)  & 0xFFu;
    uint32_t db =  d        & 0xFFu;
    uint32_t inv = 255u - sa;
    uint32_t rr = (sr * sa + dr * inv + 127u) / 255u;
    uint32_t rg = (sg * sa + dg * inv + 127u) / 255u;
    uint32_t rb = (sb * sa + db * inv + 127u) / 255u;
    *dst = pack_argb(255, (uint8_t)rr, (uint8_t)rg, (uint8_t)rb);
}

static void blit_tex_scaled(const SwTex *t, float x, float y, float w, float h, int flip_x,
                            float mr, float mg, float mb, float ma) {
    if (!t || !t->px || w <= 0.0f || h <= 0.0f || ma <= 0.0f) return;
    int x0 = (int)floorf(x);
    int y0 = (int)floorf(y);
    int x1 = (int)ceilf(x + w);
    int y1 = (int)ceilf(y + h);
    if (x0 < g_cx0) x0 = g_cx0;
    if (y0 < g_cy0) y0 = g_cy0;
    if (x1 > g_cx1) x1 = g_cx1;
    if (y1 > g_cy1) y1 = g_cy1;
    if (x0 >= x1 || y0 >= y1) return;

    int imr = (int)(mr * 256.0f + 0.5f);
    int img = (int)(mg * 256.0f + 0.5f);
    int imb = (int)(mb * 256.0f + 0.5f);
    int ima = (int)(ma * 256.0f + 0.5f);
    int tint = (imr != 256 || img != 256 || imb != 256 || ima != 256);

    float sx_step = (float)t->w / w;
    float sy_step = (float)t->h / h;
    int fp_dx = (int)(sx_step * 65536.0f);
    if (flip_x) fp_dx = -fp_dx;

    for (int py = y0; py < y1; py++) {
        int sy = (int)(((float)py + 0.5f - y) * sy_step);
        if (sy < 0) sy = 0;
        if (sy >= t->h) sy = t->h - 1;
        const uint32_t *srow = t->px + sy * t->w;
        float u0 = ((float)x0 + 0.5f - x) * sx_step;
        if (flip_x) u0 = (float)t->w - u0;
        int fp_x = (int)(u0 * 65536.0f);
        uint32_t *drow = g_fb + py * FB_W;

        for (int px = x0; px < x1; px++) {
            int sx = fp_x >> 16;
            fp_x += fp_dx;
            if (sx < 0) sx = 0;
            else if (sx >= t->w) sx = t->w - 1;
            uint32_t sp = srow[sx];
            uint32_t sa = (sp >> 24) & 0xFFu;
            if (sa == 0) continue;
            uint32_t sr = (sp >> 16) & 0xFFu;
            uint32_t sg = (sp >> 8)  & 0xFFu;
            uint32_t sb =  sp        & 0xFFu;
            if (tint) {
                sr = (sr * (uint32_t)imr) >> 8;
                sg = (sg * (uint32_t)img) >> 8;
                sb = (sb * (uint32_t)imb) >> 8;
                sa = (sa * (uint32_t)ima) >> 8;
                if (sa == 0) continue;
            }
            if (sa == 255) {
                drow[px] = pack_argb(255, (uint8_t)sr, (uint8_t)sg, (uint8_t)sb);
            } else {
                uint32_t d = drow[px];
                uint32_t inv = 255u - sa;
                uint32_t rr = (sr * sa + ((d >> 16) & 0xFFu) * inv + 127u) / 255u;
                uint32_t rg = (sg * sa + ((d >> 8)  & 0xFFu) * inv + 127u) / 255u;
                uint32_t rb = (sb * sa + ( d        & 0xFFu) * inv + 127u) / 255u;
                drow[px] = pack_argb(255, (uint8_t)rr, (uint8_t)rg, (uint8_t)rb);
            }
        }
    }
}

Texture *gfx_get_sprite_tex(enum SpriteId id, int frame) {
    if (id < 0 || id >= SPR_COUNT) return NULL;
    const SpriteDef *def = &g_sprite_defs[id];
    if (def->frames <= 0) return NULL;
    int fi = frame % def->frames;
    if (fi < 0) fi += def->frames;
    SwTex *t = load_tex(PAK_KIND_SPRITE, (uint16_t)id, (uint16_t)fi);
    return t ? &t->handle : NULL;
}

Texture *gfx_get_button_tex(enum ButtonId id, int state) {
    if (id < 0 || id >= BTN_COUNT) return NULL;
    if (state < 0) state = 0;
    if (state > 2) state = 2;
    SwTex *t = load_tex(PAK_KIND_BUTTON, (uint16_t)id, (uint16_t)state);
    if (!t && state != 0) t = load_tex(PAK_KIND_BUTTON, (uint16_t)id, 0);
    return t ? &t->handle : NULL;
}

Texture *gfx_get_extra_tex(enum ExtraTex id) {
    if (id < 0 || id >= TEX_EXTRA_COUNT) return NULL;
    SwTex *t = load_tex(PAK_KIND_EXTRA, (uint16_t)id, 0);
    return t ? &t->handle : NULL;
}

Texture *gfx_load_png_file(const char *path) { (void)path; return NULL; }

void gfx_draw_tex(Texture *t, float x, float y, float w, float h, int flip_x,
                  float r, float g, float b, float a) {
    SwTex *st = tex_from_handle(t);
    if (!st) return;
    blit_tex_scaled(st, x, y, w, h, flip_x, r, g, b, a);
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
    int x0 = (int)floorf(x), y0 = (int)floorf(y);
    int x1 = (int)ceilf(x + w), y1 = (int)ceilf(y + h);
    if (x0 < g_cx0) x0 = g_cx0;
    if (y0 < g_cy0) y0 = g_cy0;
    if (x1 > g_cx1) x1 = g_cx1;
    if (y1 > g_cy1) y1 = g_cy1;
    uint8_t sr = f_to_u8(r), sg = f_to_u8(g), sb = f_to_u8(b), sa = f_to_u8(a);
    for (int py = y0; py < y1; py++) {
        for (int px = x0; px < x1; px++) blend_px(px, py, sr, sg, sb, sa);
    }
}

void gfx_fill_gradient_v(float x, float y, float w, float h,
                         float r0, float g0, float b0, float a0,
                         float r1, float g1, float b1, float a1) {
    if (h <= 0.0f) return;
    int x0 = (int)floorf(x), y0 = (int)floorf(y);
    int x1 = (int)ceilf(x + w), y1 = (int)ceilf(y + h);
    if (x0 < g_cx0) x0 = g_cx0;
    if (y0 < g_cy0) y0 = g_cy0;
    if (x1 > g_cx1) x1 = g_cx1;
    if (y1 > g_cy1) y1 = g_cy1;
    for (int py = y0; py < y1; py++) {
        float t = ((float)py - y) / h;
        if (t < 0.0f) t = 0.0f;
        if (t > 1.0f) t = 1.0f;
        uint8_t sr = f_to_u8(r0 + (r1 - r0) * t);
        uint8_t sg = f_to_u8(g0 + (g1 - g0) * t);
        uint8_t sb = f_to_u8(b0 + (b1 - b0) * t);
        uint8_t sa = f_to_u8(a0 + (a1 - a0) * t);
        for (int px = x0; px < x1; px++) blend_px(px, py, sr, sg, sb, sa);
    }
}

void gfx_fill_gradient_h(float x, float y, float w, float h,
                         float r0, float g0, float b0, float a0,
                         float r1, float g1, float b1, float a1) {
    if (w <= 0.0f) return;
    int x0 = (int)floorf(x), y0 = (int)floorf(y);
    int x1 = (int)ceilf(x + w), y1 = (int)ceilf(y + h);
    if (x0 < g_cx0) x0 = g_cx0;
    if (y0 < g_cy0) y0 = g_cy0;
    if (x1 > g_cx1) x1 = g_cx1;
    if (y1 > g_cy1) y1 = g_cy1;
    for (int px = x0; px < x1; px++) {
        float t = ((float)px - x) / w;
        if (t < 0.0f) t = 0.0f;
        if (t > 1.0f) t = 1.0f;
        uint8_t sr = f_to_u8(r0 + (r1 - r0) * t);
        uint8_t sg = f_to_u8(g0 + (g1 - g0) * t);
        uint8_t sb = f_to_u8(b0 + (b1 - b0) * t);
        uint8_t sa = f_to_u8(a0 + (a1 - a0) * t);
        for (int py = y0; py < y1; py++) blend_px(px, py, sr, sg, sb, sa);
    }
}

void gfx_stroke_rect(float x, float y, float w, float h, float thickness, float r, float g, float b, float a) {
    float t = thickness > 0.5f ? thickness : 1.0f;
    gfx_fill_rect(x, y, w, t, r, g, b, a);
    gfx_fill_rect(x, y + h - t, w, t, r, g, b, a);
    gfx_fill_rect(x, y + t, t, h - t * 2.0f, r, g, b, a);
    gfx_fill_rect(x + w - t, y + t, t, h - t * 2.0f, r, g, b, a);
}

void gfx_fill_round_rect(float x, float y, float w, float h, float radius, float r, float g, float b, float a) {
    if (radius <= 0.5f) { gfx_fill_rect(x, y, w, h, r, g, b, a); return; }
    if (radius > w * 0.5f) radius = w * 0.5f;
    if (radius > h * 0.5f) radius = h * 0.5f;
    int x0 = (int)floorf(x), y0 = (int)floorf(y);
    int x1 = (int)ceilf(x + w), y1 = (int)ceilf(y + h);
    if (x0 < g_cx0) x0 = g_cx0;
    if (y0 < g_cy0) y0 = g_cy0;
    if (x1 > g_cx1) x1 = g_cx1;
    if (y1 > g_cy1) y1 = g_cy1;
    uint8_t sr = f_to_u8(r), sg = f_to_u8(g), sb = f_to_u8(b), sa = f_to_u8(a);
    float r2 = radius * radius;
    for (int py = y0; py < y1; py++) {
        float fy = (float)py + 0.5f;
        float dy = 0.0f;
        if (fy < y + radius) dy = (y + radius) - fy;
        else if (fy > y + h - radius) dy = fy - (y + h - radius);
        for (int px = x0; px < x1; px++) {
            float fx = (float)px + 0.5f;
            float dx = 0.0f;
            if (fx < x + radius) dx = (x + radius) - fx;
            else if (fx > x + w - radius) dx = fx - (x + w - radius);
            if (dx > 0.0f && dy > 0.0f && dx * dx + dy * dy > r2) continue;
            blend_px(px, py, sr, sg, sb, sa);
        }
    }
}

void gfx_draw_line_grad(float x1, float y1, float x2, float y2, float thickness,
                        float r0, float g0, float b0, float a0,
                        float r1, float g1, float b1, float a1) {
    float dx = x2 - x1, dy = y2 - y1;
    int steps = (int)ceilf(fmaxf(fabsf(dx), fabsf(dy)));
    if (steps < 1) steps = 1;
    int half = (int)(thickness * 0.5f);
    for (int i = 0; i <= steps; i++) {
        float t = (float)i / (float)steps;
        int px = (int)roundf(x1 + dx * t);
        int py = (int)roundf(y1 + dy * t);
        uint8_t sr = f_to_u8(r0 + (r1 - r0) * t);
        uint8_t sg = f_to_u8(g0 + (g1 - g0) * t);
        uint8_t sb = f_to_u8(b0 + (b1 - b0) * t);
        uint8_t sa = f_to_u8(a0 + (a1 - a0) * t);
        for (int oy = -half; oy <= half; oy++) {
            for (int ox = -half; ox <= half; ox++) {
                blend_px(px + ox, py + oy, sr, sg, sb, sa);
            }
        }
    }
}

void gfx_draw_line(float x1, float y1, float x2, float y2, float thickness, float r, float g, float b, float a) {
    gfx_draw_line_grad(x1, y1, x2, y2, thickness, r, g, b, a, r, g, b, a);
}

void gfx_fill_circle(float cx, float cy, float radius, float r, float g, float b, float a) {
    gfx_fill_round_rect(cx - radius, cy - radius, radius * 2.0f, radius * 2.0f, radius, r, g, b, a);
}

/* ---- Pre-baked bitmap font renderer ---- */
static const SwFont *pick_font(const char *font_name, int bold, float size_px) {
    int want_idx = 0;
    if (font_name && (strstr(font_name, "Cooper") || strstr(font_name, "cooper"))) want_idx = 2;
    else if (bold) want_idx = 1;
    int want_sz = (int)roundf(size_px);
    const SwFont *best = NULL;
    int best_score = 999999;
    for (int i = 0; i < g_font_count; i++) {
        const SwFont *f = &g_fonts[i];
        if (!f->valid) continue;
        int score = abs(f->size_px - want_sz) * 10 + ((f->font_idx == want_idx) ? 0 : 100);
        if (score < best_score) { best_score = score; best = f; }
    }
    return best;
}

static int measure_str(const SwFont *f, const char *s, int len) {
    int w = 0;
    for (int i = 0; i < len; i++) {
        unsigned char c = (unsigned char)s[i];
        if (c < 32 || c > 126) c = ' ';
        w += (int)f->glyphs[c - 32].adv;
    }
    return w;
}

static void draw_str_run(const SwFont *f, const char *s, int len, int x, int y,
                         unsigned int rgba, unsigned int outline_rgba) {
    uint8_t fr = (rgba >> 24) & 0xFFu, fg = (rgba >> 16) & 0xFFu;
    uint8_t fb = (rgba >> 8)  & 0xFFu, fa = rgba & 0xFFu;
    uint8_t or_ = (outline_rgba >> 24) & 0xFFu, og = (outline_rgba >> 16) & 0xFFu;
    uint8_t ob = (outline_rgba >> 8)  & 0xFFu, oa = outline_rgba & 0xFFu;

    int baseline = y;
    if (oa > 0) {
        int pen = x;
        for (int i = 0; i < len; i++) {
            unsigned char c = (unsigned char)s[i];
            if (c < 32 || c > 126) c = ' ';
            const SwGlyph *gl = &f->glyphs[c - 32];
            if (gl->alpha) {
                int gx = pen + gl->xoff;
                int gy = baseline + gl->yoff;
                for (int py = 0; py < gl->h; py++) {
                    for (int px = 0; px < gl->w; px++) {
                        uint8_t a = gl->alpha[py * gl->w + px];
                        if (a < 80) continue;
                        uint8_t eff = (uint8_t)(((uint32_t)a * (uint32_t)oa) / 255u);
                        blend_px(gx + px - 1, gy + py, or_, og, ob, eff);
                        blend_px(gx + px + 1, gy + py, or_, og, ob, eff);
                        blend_px(gx + px, gy + py - 1, or_, og, ob, eff);
                        blend_px(gx + px, gy + py + 1, or_, og, ob, eff);
                    }
                }
            }
            pen += gl->adv;
        }
    }
    int pen = x;
    for (int i = 0; i < len; i++) {
        unsigned char c = (unsigned char)s[i];
        if (c < 32 || c > 126) c = ' ';
        const SwGlyph *gl = &f->glyphs[c - 32];
        if (gl->alpha) {
            int gx = pen + gl->xoff;
            int gy = baseline + gl->yoff;
            for (int py = 0; py < gl->h; py++) {
                for (int px = 0; px < gl->w; px++) {
                    uint8_t a = gl->alpha[py * gl->w + px];
                    if (a == 0) continue;
                    blend_px(gx + px, gy + py, fr, fg, fb,
                             (uint8_t)(((uint32_t)a * (uint32_t)fa) / 255u));
                }
            }
        }
        pen += gl->adv;
    }
}

void gfx_draw_text(const char *text, float x, float y, float size_px, const char *font_name,
                   int bold, unsigned int rgba, int align, unsigned int outline_rgba) {
    if (!text || !text[0]) return;
    const SwFont *f = pick_font(font_name, bold, size_px);
    if (!f) return;
    int len = (int)strlen(text);
    int w = measure_str(f, text, len);
    int dx = (int)roundf(x);
    if (align == 1) dx -= w / 2;
    else if (align == 2) dx -= w;
    draw_str_run(f, text, len, dx, (int)roundf(y), rgba, outline_rgba);
}

void gfx_draw_text_wrapped(const char *text, float x, float y, float max_w, float size_px,
                           const char *font_name, int bold, unsigned int rgba, int align) {
    if (!text || !text[0]) return;
    const SwFont *f = pick_font(font_name, bold, size_px);
    if (!f) return;
    int mw = (int)max_w;
    const char *p = text;
    int cur_y = (int)roundf(y);
    while (*p) {
        while (*p == ' ') p++;
        if (!*p) break;
        const char *line_start = p;
        const char *last_space = NULL;
        int line_len = 0;
        while (*p && *p != '\n') {
            if (*p == ' ') last_space = p;
            int w = measure_str(f, line_start, (int)(p - line_start) + 1);
            if (w > mw && last_space && last_space > line_start) {
                line_len = (int)(last_space - line_start);
                p = last_space + 1;
                break;
            }
            p++;
            line_len = (int)(p - line_start);
        }
        if (*p == '\n') p++;
        int lw = measure_str(f, line_start, line_len);
        int dx = (int)roundf(x);
        if (align == 1) dx += (mw - lw) / 2;
        else if (align == 2) dx += (mw - lw);
        draw_str_run(f, line_start, line_len, dx, cur_y, rgba, 0);
        cur_y += f->line_h;
    }
}

void gfx_draw_text_world(const char *text, float wx, float wy, float cam_x, float cam_y, float zoom,
                         float size_px, unsigned int rgba, unsigned int outline_rgba) {
    float sx = (wx - cam_x) * zoom + STAGE_W * 0.5f;
    float sy = (wy - cam_y) * zoom + STAGE_H * 0.5f;
    gfx_draw_text(text, sx, sy, size_px * zoom, "Arial", 1, rgba, 1, outline_rgba);
}

/* ---- Modular SWF character rig with exact 2x2 affine blit ---- */
static void blit_tex_affine(const SwTex *t, float a, float b, float c, float d, float tx, float ty,
                            float u_off, float v_off, float mr, float mg, float mb, float ma) {
    float det = a * d - b * c;
    if (!t || !t->px || fabsf(det) < 1e-6f || ma <= 0.0f) return;

    float u0 = u_off, v0 = v_off;
    float u1 = u_off + (float)t->w, v1 = v_off + (float)t->h;
    float cx[4] = { a*u0+b*v0+tx, a*u1+b*v0+tx, a*u1+b*v1+tx, a*u0+b*v1+tx };
    float cy[4] = { c*u0+d*v0+ty, c*u1+d*v0+ty, c*u1+d*v1+ty, c*u0+d*v1+ty };
    float minx = cx[0], maxx = cx[0], miny = cy[0], maxy = cy[0];
    for (int i = 1; i < 4; i++) {
        if (cx[i] < minx) minx = cx[i];
        if (cx[i] > maxx) maxx = cx[i];
        if (cy[i] < miny) miny = cy[i];
        if (cy[i] > maxy) maxy = cy[i];
    }
    int x0 = (int)floorf(minx), y0 = (int)floorf(miny);
    int x1 = (int)ceilf(maxx),  y1 = (int)ceilf(maxy);
    if (x0 < g_cx0) x0 = g_cx0;
    if (y0 < g_cy0) y0 = g_cy0;
    if (x1 > g_cx1) x1 = g_cx1;
    if (y1 > g_cy1) y1 = g_cy1;

    float inv = 1.0f / det;
    float ia =  d * inv, ib = -b * inv;
    float ic = -c * inv, id =  a * inv;
    int imr = (int)(mr * 256.0f + 0.5f);
    int img = (int)(mg * 256.0f + 0.5f);
    int imb = (int)(mb * 256.0f + 0.5f);
    int ima = (int)(ma * 256.0f + 0.5f);

    for (int py = y0; py < y1; py++) {
        float dy = (float)py + 0.5f - ty;
        for (int px = x0; px < x1; px++) {
            float dx = (float)px + 0.5f - tx;
            int sx = (int)(ia * dx + ib * dy - u_off);
            int sy = (int)(ic * dx + id * dy - v_off);
            if (sx < 0 || sx >= t->w || sy < 0 || sy >= t->h) continue;
            uint32_t sp = t->px[sy * t->w + sx];
            uint32_t sa = ((sp >> 24) & 0xFFu) * (uint32_t)ima >> 8;
            if (sa == 0) continue;
            uint8_t sr = clamp_u8(((int)((sp >> 16) & 0xFFu) * imr) >> 8);
            uint8_t sg = clamp_u8(((int)((sp >> 8)  & 0xFFu) * img) >> 8);
            uint8_t sb = clamp_u8(((int)( sp        & 0xFFu) * imb) >> 8);
            blend_px(px, py, sr, sg, sb, (uint8_t)sa);
        }
    }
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
        const RigPartDef *def = &g_rig_parts[pid];
        if (def->frames <= 0) continue;
        int fi = pf % def->frames;
        if (fi < 0) fi += def->frames;
        SwTex *t = load_tex(PAK_KIND_RIGPART, (uint16_t)pid, (uint16_t)fi);
        if (!t) continue;
        float a = dir * ly->sx;
        float bb = dir * ly->r1;
        float c = scale * ly->r0;
        float d = scale * ly->sy;
        float tx = x + dir * ly->tx;
        float ty = y + scale * ly->ty;
        blit_tex_affine(t, a, bb, c, d, tx, ty, def->ox, def->oy, r, g, b, alpha);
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
        SwTex *t = load_tex(PAK_KIND_DIRT, (uint16_t)ti, 0);
        if (!t) continue;
        float dx = sx_base + (slots[i].tx + g_dirt_tex_defs[ti].ox) * zoom;
        float dy = sy_base + (slots[i].ty + g_dirt_tex_defs[ti].oy) * zoom;
        blit_tex_scaled(t, dx, dy, (float)t->w * zoom, (float)t->h * zoom, 0, 1, 1, 1, 1);
    }
}

void gfx_sw_save_png_test(const char *path) {
    /* Write uncompressed 24-bit BMP (zero external deps, readable everywhere) */
    FILE *f = fopen(path, "wb");
    if (!f) return;
    int row = ((FB_W * 3 + 3) & ~3);
    int imgsz = row * FB_H;
    uint8_t hdr[54];
    memset(hdr, 0, sizeof(hdr));
    hdr[0] = 'B'; hdr[1] = 'M';
    hdr[2] = (uint8_t)(54 + imgsz); hdr[3] = (uint8_t)((54 + imgsz) >> 8);
    hdr[4] = (uint8_t)((54 + imgsz) >> 16); hdr[5] = (uint8_t)((54 + imgsz) >> 24);
    hdr[10] = 54; hdr[14] = 40;
    hdr[18] = (uint8_t)FB_W; hdr[19] = (uint8_t)(FB_W >> 8);
    hdr[22] = (uint8_t)FB_H; hdr[23] = (uint8_t)(FB_H >> 8);
    hdr[26] = 1; hdr[28] = 24;
    hdr[34] = (uint8_t)imgsz; hdr[35] = (uint8_t)(imgsz >> 8);
    hdr[36] = (uint8_t)(imgsz >> 16); hdr[37] = (uint8_t)(imgsz >> 24);
    fwrite(hdr, 1, 54, f);
    uint8_t pad[4] = {0};
    for (int y = FB_H - 1; y >= 0; y--) {
        for (int x = 0; x < FB_W; x++) {
            uint32_t px = g_fb[y * FB_W + x];
            uint8_t bgr[3] = { (uint8_t)(px & 0xFFu), (uint8_t)((px >> 8) & 0xFFu), (uint8_t)((px >> 16) & 0xFFu) };
            fwrite(bgr, 1, 3, f);
        }
        if (row > FB_W * 3) fwrite(pad, 1, (size_t)(row - FB_W * 3), f);
    }
    fclose(f);
}
