/* Theme Hotel: Single self-contained Windows x64 executable.
 * Embeds themehotel.pak (sprites, buttons, UI, rig, fonts, SFX) and both
 * original MP3 music tracks directly in the binary — zero external files! */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <windowsx.h>
#include <mmsystem.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "gfx.h"
#include "game.h"
#include "ui.h"

extern int gfx_sw_load_sfx(int sfx_id, unsigned char **out_pcm, unsigned int *out_len);

static int load_rcdata(int id, const unsigned char **out_ptr, unsigned int *out_sz) {
    HRSRC hr = FindResourceA(NULL, MAKEINTRESOURCEA(id), RT_RCDATA);
    if (!hr) return 0;
    DWORD sz = SizeofResource(NULL, hr);
    HGLOBAL hg = LoadResource(NULL, hr);
    if (!hg || sz == 0) return 0;
    const void *p = LockResource(hg);
    if (!p) return 0;
    *out_ptr = (const unsigned char *)p;
    *out_sz = (unsigned int)sz;
    return 1;
}

static int   g_running = 1;
static HWND  g_hwnd = NULL;
static int   g_win_w = 1050, g_win_h = 750;
static int   g_vp_x = 0, g_vp_y = 0, g_vp_w = 1050, g_vp_h = 750;
static float g_mouse_sx = 0.0f, g_mouse_sy = 0.0f;
static int   g_left_down = 0;
static int   g_pan_drag = 0;
static float g_pan_last_x = 0.0f, g_pan_last_y = 0.0f;

static int g_sound_on = 1;
static int g_music_on = 1;
static int g_cur_music = -1;
static char g_bgm_path[2][MAX_PATH];

/* In-memory WAV buffers wrapping 22050Hz mono unsigned 8-bit PCM from pak */
static unsigned char *g_sfx_wav[5];

static void init_sfx(void) {
    for (int i = 0; i < 5; i++) {
        unsigned char *pcm = NULL;
        unsigned int plen = 0;
        if (!gfx_sw_load_sfx(i, &pcm, &plen) || !pcm || plen == 0) continue;
        unsigned char *wav = (unsigned char *)malloc(44u + plen);
        if (!wav) { free(pcm); continue; }
        unsigned int riff_sz = 36u + plen;
        unsigned int sr = 22050u;
        unsigned short fmt = 1, ch = 1, bps = 8, align = 1;
        unsigned int br = sr;
        memcpy(wav + 0,  "RIFF", 4);
        memcpy(wav + 4,  &riff_sz, 4);
        memcpy(wav + 8,  "WAVEfmt ", 8);
        unsigned int fmt_sz = 16;
        memcpy(wav + 16, &fmt_sz, 4);
        memcpy(wav + 20, &fmt, 2);
        memcpy(wav + 22, &ch, 2);
        memcpy(wav + 24, &sr, 4);
        memcpy(wav + 28, &br, 4);
        memcpy(wav + 32, &align, 2);
        memcpy(wav + 34, &bps, 2);
        memcpy(wav + 36, "data", 4);
        memcpy(wav + 40, &plen, 4);
        memcpy(wav + 44, pcm, plen);
        free(pcm);
        g_sfx_wav[i] = wav;
    }
}

static void shutdown_sfx(void) {
    PlaySoundA(NULL, NULL, 0);
    for (int i = 0; i < 5; i++) {
        if (g_sfx_wav[i]) { free(g_sfx_wav[i]); g_sfx_wav[i] = NULL; }
    }
}

void app_play_sfx(SfxId id) {
    if (!g_sound_on || (int)id < 0 || (int)id >= 5 || !g_sfx_wav[id]) return;
    PlaySoundA((LPCSTR)g_sfx_wav[id], NULL, SND_MEMORY | SND_ASYNC | SND_NODEFAULT);
}

static void extract_bgm(int idx, const unsigned char *data, size_t sz) {
    if (g_bgm_path[idx][0]) return;
    char tmp[MAX_PATH];
    DWORD n = GetTempPathA(MAX_PATH, tmp);
    if (n == 0 || n >= MAX_PATH) return;
    snprintf(g_bgm_path[idx], MAX_PATH, "%sth_bgm_%d_%lu.mp3", tmp, idx, (unsigned long)GetCurrentProcessId());
    FILE *f = fopen(g_bgm_path[idx], "wb");
    if (!f) { g_bgm_path[idx][0] = '\0'; return; }
    fwrite(data, 1, sz, f);
    fclose(f);
}

static void stop_music(void) {
    mciSendStringA("stop th_music", NULL, 0, NULL);
    mciSendStringA("close th_music", NULL, 0, NULL);
}

static void cleanup_bgm_files(void) {
    stop_music();
    for (int i = 0; i < 2; i++) {
        if (g_bgm_path[i][0]) {
            DeleteFileA(g_bgm_path[i]);
            g_bgm_path[i][0] = '\0';
        }
    }
}

static void start_music(int level_music) {
    stop_music();
    if (!g_music_on) return;
    int idx = level_music ? 1 : 0;
    const unsigned char *data = NULL;
    unsigned int sz = 0;
    if (!load_rcdata(idx == 0 ? 102 : 103, &data, &sz)) return;
    extract_bgm(idx, data, (size_t)sz);
    if (!g_bgm_path[idx][0]) return;
    char cmd[MAX_PATH + 64];
    snprintf(cmd, sizeof(cmd), "open \"%s\" type mpegvideo alias th_music", g_bgm_path[idx]);
    if (mciSendStringA(cmd, NULL, 0, NULL) == 0) {
        mciSendStringA("setaudio th_music volume to 450", NULL, 0, NULL);
        mciSendStringA("play th_music repeat", NULL, 0, NULL);
    }
}

void app_play_music(int level_music) {
    if (g_cur_music == level_music) return;
    g_cur_music = level_music;
    start_music(level_music);
}

void app_set_sound_enabled(int on) { g_sound_on = on ? 1 : 0; }
int  app_get_sound_enabled(void)   { return g_sound_on; }
void app_set_music_enabled(int on) {
    g_music_on = on ? 1 : 0;
    if (!g_music_on) stop_music();
    else if (g_cur_music >= 0) start_music(g_cur_music);
}
int  app_get_music_enabled(void)   { return g_music_on; }

static void update_viewport(int w, int h) {
    if (w < 1) w = 1;
    if (h < 1) h = 1;
    g_win_w = w;
    g_win_h = h;
    float target = STAGE_W / STAGE_H;
    float cur = (float)w / (float)h;
    if (cur > target) {
        g_vp_h = h;
        g_vp_w = (int)((float)h * target + 0.5f);
        g_vp_x = (w - g_vp_w) / 2;
        g_vp_y = 0;
    } else {
        g_vp_w = w;
        g_vp_h = (int)((float)w / target + 0.5f);
        g_vp_x = 0;
        g_vp_y = (h - g_vp_h) / 2;
    }
}

static void win_to_stage(int wx, int wy, float *sx, float *sy) {
    if (g_vp_w < 1 || g_vp_h < 1) { *sx = 0; *sy = 0; return; }
    *sx = (float)(wx - g_vp_x) * (STAGE_W / (float)g_vp_w);
    *sy = (float)(wy - g_vp_y) * (STAGE_H / (float)g_vp_h);
}

static void present_frame(HDC hdc) {
    const unsigned int *fb = gfx_sw_framebuffer();
    if (!fb) return;

    /* Letterbox bars */
    if (g_vp_x > 0 || g_vp_y > 0) {
        HBRUSH blk = (HBRUSH)GetStockObject(BLACK_BRUSH);
        RECT rc;
        if (g_vp_x > 0) {
            SetRect(&rc, 0, 0, g_vp_x, g_win_h); FillRect(hdc, &rc, blk);
            SetRect(&rc, g_vp_x + g_vp_w, 0, g_win_w, g_win_h); FillRect(hdc, &rc, blk);
        }
        if (g_vp_y > 0) {
            SetRect(&rc, 0, 0, g_win_w, g_vp_y); FillRect(hdc, &rc, blk);
            SetRect(&rc, 0, g_vp_y + g_vp_h, g_win_w, g_win_h); FillRect(hdc, &rc, blk);
        }
    }

    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = (LONG)STAGE_W;
    bmi.bmiHeader.biHeight = -(LONG)STAGE_H; /* top-down 0xAARRGGBB = BGRA LE */
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    SetStretchBltMode(hdc, COLORONCOLOR);
    StretchDIBits(hdc, g_vp_x, g_vp_y, g_vp_w, g_vp_h,
                  0, 0, (int)STAGE_W, (int)STAGE_H,
                  fb, &bmi, DIB_RGB_COLORS, SRCCOPY);
}

static LRESULT CALLBACK WndProc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
    case WM_CLOSE:
    case WM_DESTROY:
        g_running = 0;
        PostQuitMessage(0);
        return 0;
    case WM_SIZE:
        update_viewport(LOWORD(lp), HIWORD(lp));
        return 0;
    case WM_MOUSEMOVE:
        win_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_mouse_sx, &g_mouse_sy);
        if (g_pan_drag && g_game.screen == SCR_GAME) {
            float dx = g_mouse_sx - g_pan_last_x;
            float dy = g_mouse_sy - g_pan_last_y;
            g_game.cam_x -= dx / g_game.zoom;
            g_game.cam_y -= dy / g_game.zoom;
            game_set_cam_follow(0);
            game_clamp_camera();
            g_pan_last_x = g_mouse_sx;
            g_pan_last_y = g_mouse_sy;
        }
        ui_on_mouse_move(g_mouse_sx, g_mouse_sy);
        return 0;
    case WM_LBUTTONDOWN:
        SetCapture(hwnd);
        g_left_down = 1;
        win_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_mouse_sx, &g_mouse_sy);
        ui_on_mouse_down(g_mouse_sx, g_mouse_sy, 0);
        return 0;
    case WM_LBUTTONUP:
        ReleaseCapture();
        g_left_down = 0;
        win_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_mouse_sx, &g_mouse_sy);
        ui_on_mouse_up(g_mouse_sx, g_mouse_sy, 0);
        return 0;
    case WM_RBUTTONDOWN:
    case WM_MBUTTONDOWN:
        SetCapture(hwnd);
        g_pan_drag = 1;
        win_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_pan_last_x, &g_pan_last_y);
        return 0;
    case WM_RBUTTONUP:
    case WM_MBUTTONUP:
        ReleaseCapture();
        g_pan_drag = 0;
        return 0;
    case WM_MOUSEWHEEL:
        if (g_game.screen == SCR_GAME && g_game.open_win == WIN_NONE) {
            int delta = GET_WHEEL_DELTA_WPARAM(wp);
            if (delta > 0) game_set_zoom(g_game.zoom < 1.0f ? 1.0f : 1.5f);
            else if (delta < 0) game_set_zoom(g_game.zoom > 1.0f ? 1.0f : 0.5f);
        }
        return 0;
    case WM_KEYDOWN:
        if (wp == VK_ESCAPE) ui_on_key_down(TH_KEY_ESCAPE);
        else if (wp == VK_SPACE) ui_on_key_down(TH_KEY_SPACE);
        else ui_on_key_down((int)wp);
        return 0;
    case WM_CHAR:
        ui_on_char((char)wp);
        return 0;
    case WM_ERASEBKGND:
        return 1;
    case WM_PAINT: {
        PAINTSTRUCT ps;
        HDC hdc = BeginPaint(hwnd, &ps);
        present_frame(hdc);
        EndPaint(hwnd, &ps);
        return 0;
    }
    default:
        return DefWindowProcA(hwnd, msg, wp, lp);
    }
}

static int run_selftest(void) {
    FILE *logf = fopen("selftest.log", "w");
    int ok = 1;
    #define CHECK(cond, msg) do { \
        if (!(cond)) { ok = 0; if (logf) fprintf(logf, "FAIL: %s\n", msg); } \
        else { if (logf) fprintf(logf, "PASS: %s\n", msg); } \
    } while (0)

    game_new_hotel("AuditHotel");
    CHECK(g_game.money == 40000.0, "Start money == $40000");
    CHECK(game_max_loan() == 20000, "Max loan at 0* == $20000");
    int rec_id = game_place_building(BT_RECEPTION, 2160.0f, 0);
    int rm_id  = game_place_building(BT_ROOM, 2400.0f, 0);
    int lnd_id = game_place_building(BT_LAUNDRY, 2520.0f, 0);
    CHECK(rec_id > 0 && rm_id > 0 && lnd_id > 0, "Place Reception + Room + Laundry");
    Building *lb = game_get_building_by_id(lnd_id);
    CHECK(lb && lb->w == 240.0f, "Laundry width is 240px (4 tiles)");

    int st_id = game_place_staff_at(ROLE_RECEPTIONIST, 2360.0f, 0);
    CHECK(st_id > 0, "Hire Receptionist");

    /* Verify guest in Laundry uses SPR_ANIM_IDLE (never SPR_ANIM_MANAGER repair anim) & zero jitter */
    int gid = 0;
    for (int f = 0; f < 600 && gid == 0; f++) {
        game_update(0.05f);
        for (int i = 0; i < MAX_PEOPLE; i++) {
            if (g_game.people[i].active && g_game.people[i].kind == PK_GUEST) { gid = g_game.people[i].id; break; }
        }
    }
    Person *gp = game_get_person_by_id(gid);
    if (gp && lb) {
        gp->target_building = lnd_id;
        gp->floor = 0;
        gp->x = lb->x + 85.0f;
        gp->state = PS_IN_SERVICE;
        lb->users_count = 1;
        game_update(0.05f);
        CHECK(gp->anim == SPR_ANIM_IDLE, "Guest in Laundry uses IDLE (not MANAGER repair anim)");
        float x0 = gp->x;
        game_update(0.05f);
        CHECK(gp->x == x0, "Guest in Laundry has zero position jitter");
        lb->broken = 1;
        game_update(0.05f);
        CHECK(lb->users_count == 0, "Broken Laundry releases guest slot (no leak)");
    }

    /* Save / Load round-trip */
    double pre = g_game.money;
    CHECK(game_save_slot(1) == 1, "Save slot 1 succeeded");
    g_game.money = 123.0;
    CHECK(game_load_slot(1) == 1 && g_game.money == pre, "Load slot 1 restored exact money");

    if (logf) { fprintf(logf, "SUMMARY: %s\n", ok ? "ALL PASS" : "HAS FAIL"); fclose(logf); }
    return ok ? 0 : 1;
}

int WINAPI WinMain(HINSTANCE hinst, HINSTANCE hprev, LPSTR cmd, int show) {
    (void)hprev;
    int selftest = (cmd && strstr(cmd, "--selftest") != NULL);

    const unsigned char *pak_data = NULL;
    unsigned int pak_sz = 0;
    if (!load_rcdata(101, &pak_data, &pak_sz) || !gfx_init_mem(pak_data, pak_sz)) {
        MessageBoxA(NULL, "Failed to initialize embedded Theme Hotel assets.", "Theme Hotel", MB_ICONERROR);
        return 1;
    }

    init_sfx();
    game_init();
    if (selftest) {
        int rc = run_selftest();
        shutdown_sfx();
        gfx_shutdown();
        return rc;
    }

    WNDCLASSEXA wc;
    memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc);
    wc.style = CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc = WndProc;
    wc.hInstance = hinst;
    wc.hCursor = LoadCursor(NULL, IDC_ARROW);
    wc.lpszClassName = "ThemeHotelWinSingle";
    RegisterClassExA(&wc);

    RECT wr = { 0, 0, 1050, 750 };
    AdjustWindowRect(&wr, WS_OVERLAPPEDWINDOW, FALSE);
    g_hwnd = CreateWindowExA(0, wc.lpszClassName, "Theme Hotel",
                             WS_OVERLAPPEDWINDOW, CW_USEDEFAULT, CW_USEDEFAULT,
                             wr.right - wr.left, wr.bottom - wr.top,
                             NULL, NULL, hinst, NULL);
    if (!g_hwnd) {
        shutdown_sfx();
        gfx_shutdown();
        return 1;
    }
    update_viewport(1050, 750);
    ShowWindow(g_hwnd, show);
    UpdateWindow(g_hwnd);

    LARGE_INTEGER freq, prev, now;
    QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&prev);
    HDC hdc = GetDC(g_hwnd);

    MSG msg;
    while (g_running) {
        while (PeekMessageA(&msg, NULL, 0, 0, PM_REMOVE)) {
            if (msg.message == WM_QUIT) g_running = 0;
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        }
        if (!g_running) break;

        QueryPerformanceCounter(&now);
        float dt = (float)(now.QuadPart - prev.QuadPart) / (float)freq.QuadPart;
        prev = now;
        if (dt > 0.1f) dt = 0.1f;

        if (g_game.screen == SCR_GAME && g_game.open_win == WIN_NONE) {
            float pan_spd = 420.0f / g_game.zoom;
            int moved = 0;
            if ((GetAsyncKeyState(VK_LEFT) & 0x8000) || (GetAsyncKeyState('A') & 0x8000)) { g_game.cam_x -= pan_spd * dt; moved = 1; }
            if ((GetAsyncKeyState(VK_RIGHT) & 0x8000) || (GetAsyncKeyState('D') & 0x8000)) { g_game.cam_x += pan_spd * dt; moved = 1; }
            if ((GetAsyncKeyState(VK_UP) & 0x8000) || (GetAsyncKeyState('W') & 0x8000)) { g_game.cam_y -= pan_spd * dt; moved = 1; }
            if ((GetAsyncKeyState(VK_DOWN) & 0x8000) || (GetAsyncKeyState('S') & 0x8000)) { g_game.cam_y += pan_spd * dt; moved = 1; }
            if (moved) {
                game_set_cam_follow(0);
                game_clamp_camera();
                ui_on_mouse_move(g_mouse_sx, g_mouse_sy);
            }
        }

        game_update(dt);
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(g_mouse_sx, g_mouse_sy, g_left_down);
        gfx_end_frame();
        present_frame(hdc);
        Sleep(16);
    }

    ReleaseDC(g_hwnd, hdc);
    cleanup_bgm_files();
    shutdown_sfx();
    gfx_shutdown();
    return 0;
}
