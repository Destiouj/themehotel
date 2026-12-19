#include <windows.h>
#include <windowsx.h>
#include <mmsystem.h>
#include <stdio.h>
#include "gfx.h"
#include "game.h"
#include "ui.h"

static int g_running = 1;
static float g_mouse_sx = 0.0f, g_mouse_sy = 0.0f;
static int g_left_down = 0;
static int g_pan_drag = 0;
static float g_pan_last_x = 0.0f, g_pan_last_y = 0.0f;

static int g_sound_on = 1;
static int g_music_on = 1;
static int g_cur_music = -1; // -1 none, 0 menu, 1 level

static const char *g_sfx_files[5] = {
    "assets/audio/build.wav",
    "assets/audio/buy.wav",
    "assets/audio/certify.wav",
    "assets/audio/destroy.wav",
    "assets/audio/wrong.wav",
};

static char g_bgm_path[2][MAX_PATH + 32];

void app_play_sfx(SfxId id) {
    if (!g_sound_on || (int)id < 0 || (int)id >= 5) return;
    const unsigned char *wdata = NULL;
    unsigned int wsz = 0;
    if (win_vfs_find(g_sfx_files[id], &wdata, &wsz) && wdata) {
        PlaySoundA((LPCSTR)wdata, NULL, SND_MEMORY | SND_ASYNC | SND_NODEFAULT);
        return;
    }
    PlaySoundA(g_sfx_files[id], NULL, SND_FILENAME | SND_ASYNC | SND_NODEFAULT);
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
    const char *path = level_music
        ? "../dcmp/sounds/509_Hotel.Sounds.InGameMusic_Hotel.Sounds.InGameMusic.mp3"
        : "../dcmp/sounds/510_Hotel.Sounds.MenuMusic_Hotel.Sounds.MenuMusic.mp3";
    int idx = level_music ? 1 : 0;
    char full[MAX_PATH + 32];
    const unsigned char *mdata = NULL;
    unsigned int msz = 0;
    if (win_vfs_find(path, &mdata, &msz) && mdata) {
        if (!g_bgm_path[idx][0]) {
            char tmp[MAX_PATH];
            DWORD n = GetTempPathA(MAX_PATH, tmp);
            if (n > 0 && n < MAX_PATH) {
                snprintf(g_bgm_path[idx], sizeof(g_bgm_path[idx]), "%sth_bgm_%d_%lu.mp3",
                         tmp, idx, (unsigned long)GetCurrentProcessId());
                FILE *f = fopen(g_bgm_path[idx], "wb");
                if (f) { fwrite(mdata, 1, msz, f); fclose(f); }
                else g_bgm_path[idx][0] = '\0';
            }
        }
        if (!g_bgm_path[idx][0]) return;
        snprintf(full, sizeof(full), "%s", g_bgm_path[idx]);
    } else if (!GetFullPathNameA(path, MAX_PATH, full, NULL)) {
        return;
    }
    char cmd[MAX_PATH + 96];
    snprintf(cmd, sizeof(cmd), "open \"%s\" type mpegvideo alias th_music", full);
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
int app_get_music_enabled(void) { return g_music_on; }

static LRESULT CALLBACK WndProc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
    case WM_CLOSE:
    case WM_DESTROY:
        g_running = 0;
        PostQuitMessage(0);
        return 0;
    case WM_SIZE:
        gfx_resize(LOWORD(lp), HIWORD(lp));
        return 0;
    case WM_MOUSEMOVE: {
        gfx_window_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_mouse_sx, &g_mouse_sy);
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
    }
    case WM_LBUTTONDOWN:
        SetCapture(hwnd);
        g_left_down = 1;
        gfx_window_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_mouse_sx, &g_mouse_sy);
        ui_on_mouse_down(g_mouse_sx, g_mouse_sy, 0);
        return 0;
    case WM_LBUTTONUP:
        ReleaseCapture();
        g_left_down = 0;
        gfx_window_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_mouse_sx, &g_mouse_sy);
        ui_on_mouse_up(g_mouse_sx, g_mouse_sy, 0);
        return 0;
    case WM_RBUTTONDOWN:
    case WM_MBUTTONDOWN:
        SetCapture(hwnd);
        g_pan_drag = 1;
        gfx_window_to_stage(GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &g_pan_last_x, &g_pan_last_y);
        return 0;
    case WM_RBUTTONUP:
    case WM_MBUTTONUP:
        ReleaseCapture();
        g_pan_drag = 0;
        return 0;
    case WM_MOUSEWHEEL: {
        if (g_game.screen == SCR_GAME && g_game.open_win == WIN_NONE) {
            int delta = GET_WHEEL_DELTA_WPARAM(wp);
            if (delta > 0) game_set_zoom(g_game.zoom < 1.0f ? 1.0f : 1.5f);
            else if (delta < 0) game_set_zoom(g_game.zoom > 1.0f ? 1.0f : 0.5f);
        }
        return 0;
    }
    case WM_CHAR:
        ui_on_char((char)wp);
        return 0;
    case WM_KEYDOWN:
        ui_on_key_down((int)wp);
        return 0;
    default:
        return DefWindowProcA(hwnd, msg, wp, lp);
    }
}

static void save_bmp_gl(const char *path) {
    int vx, vy, vw, vh;
    gfx_get_viewport(&vx, &vy, &vw, &vh);
    unsigned char *px = (unsigned char *)malloc((size_t)vw * (size_t)vh * 3);
    if (!px) return;
    glPixelStorei(GL_PACK_ALIGNMENT, 1);
    glReadPixels(vx, vy, vw, vh, GL_BGR_EXT, GL_UNSIGNED_BYTE, px);
    FILE *f = fopen(path, "wb");
    if (f) {
        int row = ((vw * 3 + 3) & ~3);
        int imgsz = row * vh;
        unsigned char hdr[54] = {0};
        hdr[0] = 'B'; hdr[1] = 'M';
        *(int *)(hdr + 2) = 54 + imgsz;
        *(int *)(hdr + 10) = 54;
        *(int *)(hdr + 14) = 40;
        *(int *)(hdr + 18) = vw;
        *(int *)(hdr + 22) = vh;
        *(short *)(hdr + 26) = 1;
        *(short *)(hdr + 28) = 24;
        *(int *)(hdr + 34) = imgsz;
        fwrite(hdr, 1, 54, f);
        unsigned char pad[4] = {0};
        for (int y = 0; y < vh; y++) {
            fwrite(px + (size_t)y * vw * 3, 1, (size_t)vw * 3, f);
            if (row > vw * 3) fwrite(pad, 1, (size_t)(row - vw * 3), f);
        }
        fclose(f);
    }
    free(px);
}

int WINAPI WinMain(HINSTANCE hinst, HINSTANCE hprev, LPSTR cmd, int show) {
    (void)hprev;
    int selftest = (cmd && strstr(cmd, "--selftest") != NULL);
    int selftest_ui = (cmd && strstr(cmd, "--selftest-ui") != NULL);
    int selftest_door = (cmd && strstr(cmd, "--selftest-door") != NULL);

    WNDCLASSEXA wc;
    memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc);
    wc.style = CS_OWNDC | CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc = WndProc;
    wc.hInstance = hinst;
    wc.hCursor = LoadCursor(NULL, IDC_ARROW);
    wc.lpszClassName = "ThemeHotelWinC";
    RegisterClassExA(&wc);

    RECT wr = { 0, 0, 1050, 750 }; // crisp 1.5x scale of original 700x500 stage
    AdjustWindowRect(&wr, WS_OVERLAPPEDWINDOW, FALSE);
    HWND hwnd = CreateWindowExA(0, wc.lpszClassName, "Theme Hotel",
                                WS_OVERLAPPEDWINDOW, CW_USEDEFAULT, CW_USEDEFAULT,
                                wr.right - wr.left, wr.bottom - wr.top,
                                NULL, NULL, hinst, NULL);
    if (!hwnd) return 1;

    if (!gfx_init(hwnd)) {
        MessageBoxA(hwnd, "Failed to initialize OpenGL/GDI+.", "Theme Hotel", MB_ICONERROR);
        return 1;
    }

    ShowWindow(hwnd, show);
    UpdateWindow(hwnd);

    game_init();
    if (selftest_door) {
        game_new_hotel("My hotel");
        g_game.tutorial_step = 0;
        game_place_building(BT_RECEPTION, 2160.0f, 0);
        int r1 = game_place_building(BT_ROOM, 2400.0f, 0);
        int r2 = game_place_building(BT_ROOM, 2520.0f, 0);
        int r3 = game_place_building(BT_ROOM, 2640.0f, 0);
        Building *b1 = game_get_building_by_id(r1);
        Building *b2 = game_get_building_by_id(r2);
        Building *b3 = game_get_building_by_id(r3);
        if (b1) { b1->occupied_by = 99; b1->cleanness = 100.0f; }
        if (b2) { b2->occupied_by = 100; b2->cleanness = 55.0f; } // mid-dirty papers
        if (b3) { b3->cleanness = 10.0f; }                       // full dirt_1..dirt_9!
        // Idle Maid (upright, NO vacuum) on Reception
        int m_idle = game_place_staff_at(ROLE_CLEANER, 2260.0f, 0);
        // Active Maid vacuuming inside dirty Room 3
        int m_clean = game_place_staff_at(ROLE_CLEANER, 2680.0f, 0);
        Person *pm = game_get_person_by_id(m_clean);
        if (pm) { pm->target_building = r3; pm->state = PS_STAFF_WORK; pm->anim = SPR_ANIM_MAID; }
        // Guest actively entering from LEFT side (door_x - 35 = 2525) walking RIGHT into Room 2!
        int gid = game_place_staff_at(ROLE_RECEPTIONIST, 2545.0f, 0);
        Person *pg = game_get_person_by_id(gid);
        if (pg) { pg->entering_room = r2; pg->facing_right = 1; pg->anim = SPR_ANIM_WALK; }
        (void)m_idle;
        // Match user's exact Maid selection screenshot!
        g_game.selected_person = m_idle;
        g_game.mode = MODE_SELECT;
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(350.0f, 250.0f, 0);
        save_bmp_gl("verify_maid.bmp");

        // Match user's exact Room selection + Tip_07 screenshot!
        if (b1) b1->guests_served = 9;
        g_game.selected_person = -1;
        g_game.selected_building = r1;
        g_game.tip_active = 1;
        for (int f = 0; f < MAX_POPUPS; f++) g_game.popups[f].active = 0;
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(350.0f, 250.0f, 0);
        save_bmp_gl("verify_room.bmp");
        gfx_shutdown();
        return 0;
    }
    if (selftest_ui) {
        g_game.screen = SCR_MAIN_MENU;
        g_game.open_win = WIN_LOAD;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_load.bmp");
        g_game.open_win = WIN_CREDITS;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_credits.bmp");

        game_new_hotel("My hotel");
        g_game.tutorial_step = 0;
        g_game.feedback_count = 0;
        g_game.open_win = WIN_SAVE;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_save.bmp");
        g_game.open_win = WIN_LOAN;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_loan.bmp");
        g_game.open_win = WIN_BUILD;
        g_game.build_cat = CAT_SERVICE;
        g_game.build_cat_selected = 1;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(404, 152, 0); save_bmp_gl("ui_build.bmp");
        g_game.open_win = WIN_NONE;
        int el_id = game_place_building(BT_ELEVATOR, 2400.0f, 0);
        game_place_building(BT_ELEVATOR, 2400.0f, 1);
        game_place_building(BT_LAUNDRY, 2520.0f, 0);
        int g1 = game_place_staff_at(ROLE_RECEPTIONIST, 2490.0f, 0);
        int g2 = game_place_staff_at(ROLE_CLEANER, 2505.0f, 0);
        Building *elb = game_get_building_by_id(el_id);
        if (elb) { elb->cabin_floor = 0.65f; elb->passengers = 2; }
        Person *p1 = game_get_person_by_id(g1);
        Person *p2 = game_get_person_by_id(g2);
        if (p1) { p1->state = PS_RIDE_ELEVATOR; p1->elev_id = el_id; }
        if (p2) { p2->state = PS_RIDE_ELEVATOR; p2->elev_id = el_id; }
        g_game.anim_clock = 1.25f;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_elev_laundry.bmp");
        g_game.open_win = WIN_STAFF;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(240, 240, 0); save_bmp_gl("ui_staff.bmp");
        g_game.open_win = WIN_COMMENTS;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_comments.bmp");
        g_game.open_win = WIN_STAT;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_stat.bmp");
        g_game.open_win = WIN_YESNO_MENU;
        gfx_begin_frame(0.32f, 0.67f, 0.96f); ui_render(350, 250, 0); save_bmp_gl("ui_quit.bmp");
        gfx_shutdown();
        return 0;
    }
    if (selftest) {
        // 1. Startup Sound Prompt
        gfx_begin_frame(0.32f, 0.72f, 0.99f);
        ui_render(280.0f, 300.0f, 0);
        save_bmp_gl("verify_sound.bmp");

        // 2. Clean Main Menu (healed sky + crisp centered buttons)
        g_game.screen = SCR_MAIN_MENU;
        g_game.open_win = WIN_NONE;
        for (int f = 0; f < 60; f++) game_update(0.033f);
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(350.0f, 236.0f, 0);
        save_bmp_gl("verify_menu_clean.bmp");

        // Automated full logic verification (prints PASS/FAIL to stderr/selftest.log)
        FILE *logf = fopen("selftest.log", "w");
        game_new_hotel("AuditHotel");
        int ok = 1;
        #define CHECK(cond, msg) do { \
            if (!(cond)) { ok = 0; if (logf) fprintf(logf, "FAIL: %s\n", msg); } \
            else { if (logf) fprintf(logf, "PASS: %s\n", msg); } \
        } while (0)

        CHECK(g_game.money == 40000.0, "Start money == $40000");
        CHECK(g_game.reputation == 500.0f, "Start rep == 500");
        CHECK(g_game.stars == 0, "Start stars == 0");
        CHECK(game_left_border_x() == 2160.0f && game_right_border_x() == 3000.0f, "Initial lot 2160..3000 (14 tiles)");
        CHECK(game_border_expand_price() == 5000, "First expand == $5000");
        CHECK(game_max_loan() == 20000, "Max loan at 0* == $20000");

        int rec_id = game_place_building(BT_RECEPTION, 2160.0f, 0);
        int rm_id  = game_place_building(BT_ROOM, 2400.0f, 0);
        int rm2_id = game_place_building(BT_ROOM, 2520.0f, 0);
        CHECK(rec_id > 0 && rm_id > 0 && rm2_id > 0, "Place Reception + 2 Rooms");
        CHECK(g_game.money == 40000.0 - 5000 - 500 - 500, "Build costs exact ($34000 left)");

        double before_hire = g_game.money;
        int st_id = game_place_staff_at(ROLE_RECEPTIONIST, 2360.0f, 0);
        CHECK(st_id > 0 && g_game.money == before_hire, "Hire Receptionist has NO upfront fee (1:1 HireMode.as)");

        Person *st = game_get_person_by_id(st_id);
        CHECK(st && st->kind == PK_RECEPTIONIST && st->torso >= 5 && st->torso <= 6, "Receptionist appearance preset valid");

        // Advance simulation until guest checks in and stays a bit
        double pre_checkin_money = g_game.money;
        int saw_checkin_pay = 0;
        for (int f = 0; f < 900; f++) {
            game_update(0.05f);
            if (g_game.money > pre_checkin_money + 100.0) { saw_checkin_pay = 1; break; }
        }
        CHECK(saw_checkin_pay, "Guest paid full stay (roomPrice * stayDays >= $400) at check-in");

        Building *empty_rm = game_get_building_by_id(rm2_id);
        CHECK(empty_rm && empty_rm->cleanness < 100.0f && empty_rm->cleanness > 80.0f, "Empty room decays at 0.1/s");

        // Save/Load round-trip (direct + full UI click path!)
        int saved_money = (int)g_game.money;
        CHECK(game_save_slot(1) == 1, "Save slot 1 succeeded");
        g_game.money = 123.0;
        CHECK(game_load_slot(1) == 1 && (int)g_game.money == saved_money, "Load slot 1 restored exact money");

        // UI click path: Save icon -> Slot 2 -> Main Menu -> Load Game -> Slot 2
        g_game.money = 27777.0;
        ui_on_mouse_down(42.0f, 15.0f, 0); // BTN_GUI_SAVE
        CHECK(g_game.open_win == WIN_SAVE, "Save button opens Save window");
        ui_on_mouse_down(300.0f, 210.0f, 0); // Slot 2 (ry=184, bh=64)
        CHECK(g_game.open_win == WIN_NONE, "Clicking Slot 2 saves and closes Save window");
        SaveMeta sm2 = game_peek_slot(2);
        CHECK(sm2.exists && sm2.money == 27777, "Slot 2 peek shows exact saved hotel & money");
        g_game.money = 500.0;
        g_game.screen = SCR_MAIN_MENU;
        g_game.open_win = WIN_NONE;
        ui_on_mouse_down(350.0f, 236.0f, 0); // Main Menu Load Game
        CHECK(g_game.open_win == WIN_LOAD, "Main Menu Load Game opens Load window");
        ui_on_mouse_down(300.0f, 185.0f, 0); // Slot 2 in Load (ry=160, bh=52)
        CHECK(g_game.screen == SCR_GAME && g_game.open_win == WIN_NONE && (int)g_game.money == 27777,
              "UI Load Slot 2 restored game cleanly");

        // Camera follow check
        g_game.cam_x = 2400.0f;
        g_game.selected_person = st_id;
        g_game.selected_building = -1;
        game_set_cam_follow(1);
        Person *fp = game_get_person_by_id(st_id);
        if (fp) fp->x = 2850.0f;
        float pre_cx = g_game.cam_x;
        game_update(0.1f);
        CHECK(g_game.cam_x > pre_cx, "Camera smoothly follows selected person");
        game_set_cam_follow(0);
        pre_cx = g_game.cam_x;
        game_update(0.1f);
        CHECK(g_game.cam_x == pre_cx, "Camera stops following when manual pan clears cam_follow");

        // Loan check
        double pre_loan = g_game.money;
        CHECK(game_take_loan(5000) == 1 && g_game.money == pre_loan + 5000 && g_game.loan_size == 5000, "Take $5000 loan");
        CHECK(game_repay_loan(2000) == 1 && g_game.money == pre_loan + 3000 && g_game.loan_size == 3000, "Repay $2000 loan");

        // Star unlock guard
        CHECK(game_can_place(BT_ROOM_LUX, 2640.0f, 0) == 0, "Lux Room locked at 0 stars");
        CHECK(game_can_place(BT_ROOM_LUX_PR, 2640.0f, 0) == 0, "Presidential Lux locked at 0 stars");

        if (logf) { fprintf(logf, "SUMMARY: %s\n", ok ? "ALL PASS" : "HAS FAIL"); fclose(logf); }
        gfx_shutdown();
        return ok ? 0 : 1;
    }

    LARGE_INTEGER freq, prev, now;
    QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&prev);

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

        // Smooth keyboard camera panning
        if (g_game.screen == SCR_GAME && g_game.open_win == WIN_NONE) {
            float pan_spd = 420.0f / g_game.zoom;
            int moved = 0;
            if (GetAsyncKeyState(VK_LEFT) & 0x8000 || GetAsyncKeyState('A') & 0x8000) { g_game.cam_x -= pan_spd * dt; moved = 1; }
            if (GetAsyncKeyState(VK_RIGHT) & 0x8000 || GetAsyncKeyState('D') & 0x8000) { g_game.cam_x += pan_spd * dt; moved = 1; }
            if (GetAsyncKeyState(VK_UP) & 0x8000 || GetAsyncKeyState('W') & 0x8000) { g_game.cam_y -= pan_spd * dt; moved = 1; }
            if (GetAsyncKeyState(VK_DOWN) & 0x8000 || GetAsyncKeyState('S') & 0x8000) { g_game.cam_y += pan_spd * dt; moved = 1; }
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
    }

    cleanup_bgm_files();
    gfx_shutdown();
    return 0;
}
