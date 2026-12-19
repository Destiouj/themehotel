/* Headless C99 host test driver for the software renderer + game logic. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "gfx.h"
#include "game.h"
#include "ui.h"

static int g_sound_on = 1;
static int g_music_on = 0;

void app_play_sfx(SfxId id)        { (void)id; }
void app_play_music(int level)     { (void)level; }
void app_set_sound_enabled(int on) { g_sound_on = on ? 1 : 0; }
int  app_get_sound_enabled(void)   { return g_sound_on; }
void app_set_music_enabled(int on) { g_music_on = on ? 1 : 0; }
int  app_get_music_enabled(void)   { return g_music_on; }

int main(int argc, char **argv) {
    const char *pak = (argc > 1) ? argv[1] : "c_port/assets/themehotel.pak";
    int dump_bmps = (argc > 2 && strcmp(argv[2], "--dump") == 0);

    if (!gfx_init(pak)) {
        fprintf(stderr, "FAIL: Could not open pak file: %s\n", pak);
        return 1;
    }

    int ok = 1;
    #define CHECK(cond, msg) do { \
        if (!(cond)) { ok = 0; fprintf(stderr, "FAIL: %s\n", msg); } \
        else { printf("PASS: %s\n", msg); } \
    } while (0)

    game_init();
    if (dump_bmps) {
        g_game.screen = SCR_MAIN_MENU;
        for (int f = 0; f < 40; f++) game_update(0.033f);
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(350.0f, 236.0f, 0);
        gfx_sw_save_png_test("sw_menu.bmp");
    }

    game_new_hotel("My hotel");
    g_game.tutorial_step = 0;
    CHECK(g_game.money == 40000.0, "Start money == $40000");
    CHECK(game_max_loan() == 20000, "Max loan at 0* == $20000");

    int rec_id = game_place_building(BT_RECEPTION, 2160.0f, 0);
    int r1 = game_place_building(BT_ROOM, 2400.0f, 0);
    int r2 = game_place_building(BT_ROOM, 2520.0f, 0);
    int r3 = game_place_building(BT_ROOM, 2640.0f, 0);
    CHECK(rec_id > 0 && r1 > 0 && r2 > 0 && r3 > 0, "Place Reception + 3 Rooms");

    int m_idle = game_place_staff_at(ROLE_CLEANER, 2260.0f, 0);
    int m_clean = game_place_staff_at(ROLE_CLEANER, 2680.0f, 0);
    int st_id = game_place_staff_at(ROLE_RECEPTIONIST, 2360.0f, 0);
    CHECK(m_idle > 0 && m_clean > 0 && st_id > 0, "Hire staff (no upfront fee)");

    /* Save / Load round-trip */
    double pre = g_game.money;
    CHECK(game_save_slot(1) == 1, "Save slot 1 succeeded");
    g_game.money = 123.0;
    CHECK(game_load_slot(1) == 1 && g_game.money == pre, "Load slot 1 restored exact money");
    remove("th_save1.dat");

    /* Camera follow */
    g_game.cam_x = 2400.0f;
    g_game.selected_person = st_id;
    game_set_cam_follow(1);
    Person *fp = game_get_person_by_id(st_id);
    if (fp) fp->x = 2850.0f;
    float cx0 = g_game.cam_x;
    game_update(0.1f);
    CHECK(g_game.cam_x > cx0, "Camera follows selected person");
    game_set_cam_follow(0);
    cx0 = g_game.cam_x;
    game_update(0.1f);
    CHECK(g_game.cam_x == cx0, "Camera stops following when cleared");

    /* Render Maid & Room inspector frames through software renderer */
    Building *b1 = game_get_building_by_id(r1);
    Building *b2 = game_get_building_by_id(r2);
    Building *b3 = game_get_building_by_id(r3);
    if (b1) { b1->occupied_by = 99; b1->guests_served = 9; b1->cleanness = 100.0f; }
    if (b2) { b2->occupied_by = 100; b2->cleanness = 55.0f; }
    if (b3) { b3->cleanness = 10.0f; }
    Person *pm = game_get_person_by_id(m_clean);
    if (pm) { pm->target_building = r3; pm->state = PS_STAFF_WORK; pm->anim = SPR_ANIM_MAID; }
    if (fp) { fp->x = 2545.0f; fp->entering_room = r2; fp->facing_right = 1; fp->anim = SPR_ANIM_WALK; }
    for (int i = 0; i < MAX_POPUPS; i++) g_game.popups[i].active = 0;
    g_game.cam_x = 2510.0f;
    g_game.cam_y = 2780.0f;
    g_game.selected_person = -1;
    g_game.selected_building = r1;
    g_game.tip_active = 1;
    gfx_begin_frame(0.32f, 0.67f, 0.96f);
    ui_render(350.0f, 250.0f, 0);
    if (dump_bmps) gfx_sw_save_png_test("sw_room.bmp");

    g_game.selected_building = -1;
    g_game.selected_person = m_idle;
    g_game.tip_active = 0;
    gfx_begin_frame(0.32f, 0.67f, 0.96f);
    ui_render(350.0f, 250.0f, 0);
    if (dump_bmps) gfx_sw_save_png_test("sw_maid.bmp");

    CHECK(gfx_sw_framebuffer() != NULL, "Software framebuffer rendered cleanly");

    gfx_shutdown();

    /* Also verify embedded in-memory pak path used by self-contained Mac OS 9 app */
    FILE *pf = fopen(pak, "rb");
    if (pf) {
        fseek(pf, 0, SEEK_END);
        long sz = ftell(pf);
        fseek(pf, 0, SEEK_SET);
        unsigned char *buf = (sz > 0) ? (unsigned char *)malloc((size_t)sz) : NULL;
        int mem_ok = 0;
        if (buf && fread(buf, 1, (size_t)sz, pf) == (size_t)sz) {
            if (gfx_init_mem(buf, (unsigned int)sz)) {
                gfx_begin_frame(0.32f, 0.67f, 0.96f);
                ui_render(350.0f, 250.0f, 0);
                mem_ok = (gfx_sw_framebuffer() != NULL);
                gfx_shutdown();
            }
        }
        free(buf);
        fclose(pf);
        CHECK(mem_ok, "In-memory embedded pak init + render works");
    }

    printf("SUMMARY: %s\n", ok ? "ALL PASS" : "HAS FAIL");
    return ok ? 0 : 1;
}
