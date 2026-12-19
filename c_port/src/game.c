#include "game.h"
#include "gfx.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>
#ifdef _WIN32
#include <direct.h>
#include <windows.h>
#endif

GameState g_game;
static int g_cam_follow = 0;

void game_set_cam_follow(int on) { g_cam_follow = on ? 1 : 0; }
int  game_get_cam_follow(void)   { return g_cam_follow; }

static float advance_number(float cur, float target, float max_step) {
    if (cur < target) { cur += max_step; if (cur > target) cur = target; }
    else if (cur > target) { cur -= max_step; if (cur < target) cur = target; }
    return cur;
}

static void update_cam_follow(float real_dt) {
    if (g_game.screen != SCR_GAME || g_game.open_win != WIN_NONE || !g_cam_follow) return;
    if (g_game.mode != MODE_SELECT) return;
    float z = g_game.zoom > 0.01f ? g_game.zoom : 1.0f;
    float spd = (800.0f / z) * real_dt;
    float tx = 0.0f, ty = 0.0f;
    int has_target = 0;

    if (g_game.selected_person > 0) {
        Person *p = game_get_person_by_id(g_game.selected_person);
        if (!p) { g_game.selected_person = -1; g_cam_follow = 0; return; }
        float px = p->x;
        float py = GROUND_Y - (float)p->floor * FLOOR_H - 25.0f;
        if (p->state == PS_IN_ROOM && p->room_id > 0) {
            Building *rm = game_get_building_by_id(p->room_id);
            if (rm) {
                px = rm->x + rm->w * 0.5f;
                py = GROUND_Y - (float)rm->floor * FLOOR_H - FLOOR_H * 0.5f;
            }
        }
        // Keep person framed cleanly left of the right-side Properties panel
        tx = px + 110.0f / z;
        ty = py;
        has_target = 1;
    } else if (g_game.selected_building > 0) {
        Building *b = game_get_building_by_id(g_game.selected_building);
        if (!b) { g_game.selected_building = -1; g_cam_follow = 0; return; }
        tx = b->x + b->w * 0.5f + 110.0f / z;
        ty = GROUND_Y - (float)b->floor * FLOOR_H - FLOOR_H * 0.5f;
        has_target = 1;
    } else {
        g_cam_follow = 0;
        return;
    }

    if (has_target) {
        g_game.cam_x = advance_number(g_game.cam_x, tx, spd);
        float half_h = (STAGE_H * 0.5f) / z;
        if (ty < g_game.cam_y - half_h + 100.0f / z) {
            g_game.cam_y = advance_number(g_game.cam_y, ty + 40.0f / z, spd);
        } else if (ty > g_game.cam_y + half_h - 110.0f / z) {
            g_game.cam_y = advance_number(g_game.cam_y, ty - 40.0f / z, spd);
        }
        game_clamp_camera();
    }
}

#ifndef MAX_PATH
#define MAX_PATH 260
#endif

static void get_save_path(int slot, char *out, size_t out_sz, int make_dir) {
#if defined(_WIN32)
    char exe[MAX_PATH];
    DWORD len = GetModuleFileNameA(NULL, exe, MAX_PATH);
    if (len > 0 && len < MAX_PATH) {
        char *slash = strrchr(exe, '\\');
        if (!slash) slash = strrchr(exe, '/');
        if (slash) *slash = '\0';
        char dir[MAX_PATH + 16];
        snprintf(dir, sizeof(dir), "%s\\saves", exe);
        if (make_dir) _mkdir(dir);
        snprintf(out, out_sz, "%s\\slot%d.dat", dir, slot);
    } else {
        if (make_dir) _mkdir("saves");
        snprintf(out, out_sz, "saves/slot%d.dat", slot);
    }
#elif defined(TH_MACOS9)
    /* Keep short filenames (well under HFS+ 31-char FSSpec limit) next to app */
    (void)make_dir;
    snprintf(out, out_sz, "th_save%d.dat", slot);
#else
    (void)make_dir;
    snprintf(out, out_sz, "th_save%d.dat", slot);
#endif
}

// Exact 1:1 tables from dcmp/scripts/HotelCommon/Config.as
const BuildingDef g_building_defs[BT_TYPE_COUNT] = {
    [BT_ROOM] = {
        BT_ROOM, CAT_ROOMS, "Room", "Room", "Standard single room",
        SPR_ROOM_SINGLE, SPR_ROOM_SINGLE, BTN_BW_STANDARD,
        2, 120, 500, 20, 6, 0, 0, 1, 0, 0, 0, 0, 0, 1, 40.0f
    },
    [BT_ROOM_LUX] = {
        BT_ROOM_LUX, CAT_ROOMS, "Room_Lux", "Lux Room", "Enhanced room for rich guests with high expectations",
        SPR_ROOM_LUX, SPR_ROOM_LUX, BTN_BW_LUX,
        4, 240, 2500, 100, 30, 0, 3, 1, 0, 0, 0, 0, 0, 1, 112.0f
    },
    [BT_ROOM_LUX_PR] = {
        BT_ROOM_LUX_PR, CAT_ROOMS, "Room_Lux_Pr", "Presidental Lux", "VIP class room for the most pretentious guests",
        SPR_ROOM_LUX_PR, SPR_ROOM_LUX_PR, BTN_BW_PRLUX,
        8, 480, 7500, 300, 90, 0, 4, 1, 0, 0, 0, 0, 0, 1, 238.0f
    },
    [BT_RECEPTION] = {
        BT_RECEPTION, CAT_SERVICE, "Reception", "Reception", "A service where guests check in and check out. Requires receptionist",
        SPR_RECEPTION, SPR_RECEPTION, BTN_BW_RECEPTION,
        4, 240, 5000, 200, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 120.0f
    },
    [BT_LAUNDRY] = {
        BT_LAUNDRY, CAT_SERVICE, "Laundry", "Laundry", "A room with automatic washing machines, where guests can launder their clothes",
        SPR_LAUNDRY, SPR_LAUNDRY, BTN_BW_LAUNDRY,
        4, 240, 2000, 80, 0, 30, 0, 0, 0, 0, 0, 0, 0, 4, 125.0f
    },
    [BT_INTERNET] = {
        BT_INTERNET, CAT_SERVICE, "Internet", "Internet", "Cyber cafe, where guests can get access to the internet",
        SPR_INTERNET, SPR_INTERNET, BTN_BW_INTERNET,
        4, 240, 5000, 200, 0, 135, 1, 0, 0, 0, 0, 0, 0, 4, 120.0f
    },
    [BT_CAFE] = {
        BT_CAFE, CAT_FOOD, "Cafe", "Cafe", "Small but neat cafe with tasty food and affordable prices. Requires waiter",
        SPR_CAFE, SPR_CAFE, BTN_BW_CAFE,
        4, 240, 3000, 120, 0, 40, 0, 0, 0, 0, 0, 1, 0, 4, 120.0f
    },
    [BT_ROOF_CAFE] = {
        BT_ROOF_CAFE, CAT_FOOD, "RoofCafe", "Open Air Cafe", "Fashionable cafe with panoramic view and good menu. Requires waiter",
        SPR_ROOF_CAFE, SPR_ROOF_CAFE, BTN_BW_ROOFCAFE,
        5, 300, 25000, 1000, 0, 165, 2, 0, 0, 0, 0, 1, 0, 5, 150.0f
    },
    [BT_RESTAURANT] = {
        BT_RESTAURANT, CAT_FOOD, "Restaurant", "Restaurant", "Luxury restaurant for high-ranking guests. Requires waiter",
        SPR_RESTAURANT, SPR_RESTAURANT, BTN_BW_RESTAURANT,
        6, 360, 80000, 3200, 0, 540, 4, 0, 0, 0, 0, 1, 0, 6, 180.0f
    },
    [BT_ELEVATOR] = {
        BT_ELEVATOR, CAT_ELEVATOR, "Elevator", "Elevator", "Elevator with 5 persons capacity",
        SPR_ELEV_CABIN_5, SPR_ELEV_SHAFT_5, BTN_BW_ELEV5,
        1, 60, 5000, 200, 0, 0, 0, 0, 1, 5, 0, 0, 0, 5, 30.0f
    },
    [BT_SERVICE_ELEVATOR] = {
        BT_SERVICE_ELEVATOR, CAT_ELEVATOR, "ServiceElevator", "Staff elevator", "Elevator used by hotel staff decreases workload of guest elevators",
        SPR_ELEV_CABIN_STAFF, SPR_ELEV_SHAFT_STAFF, BTN_BW_ELEVSTAFF,
        1, 60, 10000, 400, 0, 0, 1, 0, 1, 5, 1, 0, 0, 5, 30.0f
    },
    [BT_ELEVATOR10] = {
        BT_ELEVATOR10, CAT_ELEVATOR, "Elevator10", "Big Elevator", "Big elevator, with 10 persons capacity",
        SPR_ELEV_CABIN_10, SPR_ELEV_SHAFT_10, BTN_BW_ELEV10,
        2, 120, 25000, 1000, 0, 0, 2, 0, 1, 10, 0, 0, 0, 10, 60.0f
    },
    [BT_GYM] = {
        BT_GYM, CAT_HEALTH, "Gym", "Gym", "Excercise room with treadmills for athletic guests who wants to work out",
        SPR_GYM, SPR_GYM, BTN_BW_GYM,
        4, 240, 8000, 320, 0, 210, 1, 0, 0, 0, 0, 0, 0, 4, 120.0f
    },
    [BT_BEAUTY] = {
        BT_BEAUTY, CAT_HEALTH, "BeautySalon", "Beauty Salon", "A room for guests, who cares on their appearance",
        SPR_BEAUTY, SPR_BEAUTY, BTN_BW_BEAUTY,
        4, 240, 20000, 800, 0, 540, 2, 0, 0, 0, 0, 0, 0, 4, 120.0f
    },
    [BT_POOL] = {
        BT_POOL, CAT_HEALTH, "Pool", "Pool", "Swimming pool with comfortable deck chairs for total relax",
        SPR_POOL, SPR_POOL, BTN_BW_POOL,
        6, 360, 40000, 160, 0, 1080, 3, 0, 0, 0, 0, 0, 0, 6, 180.0f
    },
    [BT_ARCADE] = {
        BT_ARCADE, CAT_ENT, "Arcade", "Arcade", "A room with playing machines for entertaining your guests",
        SPR_ARCADE, SPR_ARCADE, BTN_BW_ARCADE,
        4, 240, 10000, 400, 0, 270, 1, 0, 0, 0, 0, 0, 0, 4, 120.0f
    },
    [BT_BOWLING] = {
        BT_BOWLING, CAT_ENT, "Bowling", "Bowling", "Modern automatic bowling lane for maximum fun",
        SPR_BOWLING, SPR_BOWLING, BTN_BW_BOWLING,
        5, 300, 15000, 610, 0, 390, 2, 0, 0, 0, 0, 0, 0, 4, 150.0f
    },
    [BT_CINEMA] = {
        BT_CINEMA, CAT_ENT, "Cinema", "Cinema", "State-of-the-art cinema",
        SPR_CINEMA, SPR_CINEMA, BTN_BW_CINEMA,
        6, 360, 45000, 1800, 0, 360, 3, 0, 0, 0, 0, 0, 0, 6, 180.0f
    },
    [BT_DISCO] = {
        BT_DISCO, CAT_ENT, "DiscoBar", "Disco Bar", "A club where guests can relax and dance",
        SPR_DISCO, SPR_DISCO, BTN_BW_BAR,
        6, 360, 85000, 3400, 0, 600, 4, 0, 0, 0, 0, 0, 0, 8, 180.0f
    },
};

const StaffDef g_staff_defs[ROLE_COUNT] = {
    [ROLE_RECEPTIONIST] = { ROLE_RECEPTIONIST, "Receptionist", "Works at reception. Performs checkin and checkout for guests", 400 },
    [ROLE_CLEANER]      = { ROLE_CLEANER,      "Maid",         "Cleans rooms. Keeps the hotel tidy",                             200 },
    [ROLE_WAITER]       = { ROLE_WAITER,       "Waiter",       "Serves at cafes and restaurants",                                300 },
    [ROLE_MECHANIC]     = { ROLE_MECHANIC,     "Engineer",     "Fixes broken facilities",                                        500 },
};

const StarCriteria g_star_criteria[6] = {
    { 10000,  20,  550 },
    { 30000,  40,  600 },
    { 50000,  60,  650 },
    { 100000, 90,  700 },
    { 200000, 150, 750 },
    { 200000, 150, 750 },
};

static float clampf(float v, float lo, float hi) {
    return v < lo ? lo : (v > hi ? hi : v);
}

static float frand(float lo, float hi) {
    return lo + ((float)rand() / (float)RAND_MAX) * (hi - lo);
}

static int days_in_month(int year, int month) {
    static const int md[12] = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
    if (month == 2 && ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0))) return 29;
    return md[(month - 1) % 12];
}

void game_format_date(char *buf, int bufsz) {
    static const char *mnames[12] = {
        "Jan", "Feb", "Mar", "Apr", "May", "Jun",
        "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    };
    int mi = (g_game.month >= 1 && g_game.month <= 12) ? g_game.month - 1 : 0;
    snprintf(buf, bufsz, "%d %s %d", g_game.dom, mnames[mi], g_game.year);
}

// Compute actual sprite pixel widths once? Wait - keep tile widths synchronized to PNG widths
static float get_building_pixel_w(BuildingType t) {
    const BuildingDef *d = &g_building_defs[t];
    if (d->is_elevator) {
        Texture *tex = gfx_get_sprite_tex(d->shaft_sprite, 0);
        if (tex && tex->w > 0) {
            return ceilf((float)(tex->w - 6) / TILE_W) * TILE_W;
        }
    } else {
        Texture *tex = gfx_get_sprite_tex(d->sprite, 0);
        if (tex && tex->w > 0) {
            return ceilf((float)(tex->w - 16) / TILE_W) * TILE_W;
        }
    }
    return (float)d->width_tiles * TILE_W;
}

float game_left_border_x(void) {
    return 2160.0f - (float)g_game.left_border_steps * BORDER_INCREASE;
}

float game_right_border_x(void) {
    return 3000.0f + (float)g_game.right_border_steps * BORDER_INCREASE;
}

int game_border_expand_price(void) {
    int sum = g_game.left_border_steps + g_game.right_border_steps;
    return sum == 0 ? 5000 : sum * 50000;
}

int game_expand_border(int left_side) {
    int price = game_border_expand_price();
    if (g_game.money < price) {
        app_play_sfx(SFX_WRONG);
        game_add_feedback("Not enough money to expand!", 0);
        return 0;
    }
    if (left_side && game_left_border_x() <= 240.0f) return 0;
    if (!left_side && game_right_border_x() >= WORLD_W - 240.0f) return 0;
    g_game.money -= price;
    g_game.cur_month_cost += price;
    if (left_side) g_game.left_border_steps++;
    else g_game.right_border_steps++;
    app_play_sfx(SFX_BUILD);
    game_add_feedback("Hotel lot expanded!", 1);
    return 1;
}

int game_max_loan(void) {
    return 20000 + g_game.stars * 30000;
}

int game_total_guest_rooms(void) {
    int cnt = 0;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        if (g_game.buildings[i].active && g_building_defs[g_game.buildings[i].type].is_guest_room) {
            cnt++;
        }
    }
    return cnt;
}

int game_guest_count(void) {
    int cnt = 0;
    for (int i = 0; i < MAX_PEOPLE; i++) {
        if (g_game.people[i].active && g_game.people[i].kind == PK_GUEST) cnt++;
    }
    return cnt;
}

int game_staff_count(StaffRole role) {
    PersonKind pk = (PersonKind)(PK_RECEPTIONIST + (int)role);
    int cnt = 0;
    for (int i = 0; i < MAX_PEOPLE; i++) {
        if (g_game.people[i].active && g_game.people[i].kind == pk) cnt++;
    }
    return cnt;
}

void game_add_feedback(const char *msg, int good) {
    if (!msg || !msg[0]) return;
    if (g_game.feedback_count >= MAX_FEEDBACK) {
        memmove(&g_game.feedbacks[0], &g_game.feedbacks[1], sizeof(FeedbackMsg) * (MAX_FEEDBACK - 1));
        g_game.feedback_count = MAX_FEEDBACK - 1;
    }
    FeedbackMsg *f = &g_game.feedbacks[g_game.feedback_count++];
    strncpy(f->text, msg, sizeof(f->text) - 1);
    f->text[sizeof(f->text) - 1] = '\0';
    f->good = good;
    f->day = g_game.day;
}

static void spawn_popup(float wx, float wy, const char *text, unsigned int color) {
    for (int i = 0; i < MAX_POPUPS; i++) {
        if (!g_game.popups[i].active) {
            g_game.popups[i].active = 1;
            g_game.popups[i].x = wx;
            g_game.popups[i].y = wy;
            g_game.popups[i].life = 1.6f;
            strncpy(g_game.popups[i].text, text, sizeof(g_game.popups[i].text) - 1);
            g_game.popups[i].color = color;
            return;
        }
    }
}

void game_add_money(double delta, float wx, float wy, int show_popup) {
    g_game.money += delta;
    if (delta >= 0) g_game.cur_month_income += delta;
    else g_game.cur_month_cost += (-delta);
    if (show_popup) {
        char buf[32];
        if (delta >= 0) snprintf(buf, sizeof(buf), "+$%.0f", delta);
        else snprintf(buf, sizeof(buf), "-$%.0f", -delta);
        spawn_popup(wx, wy, buf, delta >= 0 ? 0x4CFF6EFFu : 0xFF5555FFu);
    }
}

Building *game_get_building_by_id(int id) {
    if (id <= 0) return NULL;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        if (g_game.buildings[i].active && g_game.buildings[i].id == id) return &g_game.buildings[i];
    }
    return NULL;
}

Person *game_get_person_by_id(int id) {
    if (id <= 0) return NULL;
    for (int i = 0; i < MAX_PEOPLE; i++) {
        if (g_game.people[i].active && g_game.people[i].id == id) return &g_game.people[i];
    }
    return NULL;
}

static int irand(int lo, int hi) {
    if (hi <= lo) return lo;
    return lo + (rand() % (hi - lo + 1));
}

// Exact 1:1 PersonAppearance.as presets (0-based indices for frame files)
static void randomize_appearance(PersonKind kind, int *hair, int *torso, int *head, int *leg, int *bag) {
    *head = irand(0, 2);
    *bag = irand(0, 10);
    if (kind == PK_CLEANER) {
        *hair = irand(0, 2);
        *torso = 0;
        *leg = *head;
    } else if (kind == PK_MECHANIC) {
        *hair = irand(14, 16);
        *torso = irand(7, 9);
        *leg = 5;
    } else if (kind == PK_WAITER) {
        if (rand() & 1) {
            *hair = irand(3, 5);
            *torso = irand(1, 2);
            *leg = *head;
        } else {
            *hair = irand(6, 8);
            *torso = irand(3, 4);
            *leg = 3;
        }
    } else if (kind == PK_RECEPTIONIST) {
        if (rand() & 1) {
            *hair = irand(9, 10);
            *torso = 5;
            *leg = *head;
        } else {
            *hair = irand(11, 13);
            *torso = 6;
            *leg = 4;
        }
    } else {
        // Guests: 4 pools from PersonAppearance.as (weighted same as original)
        int pool = irand(0, 5);
        if (pool == 0) {
            *hair = irand(17, 20);
            *torso = irand(10, 13);
            *leg = *head;
        } else if (pool == 1) {
            *hair = irand(21, 23);
            *torso = irand(14, 16);
            *leg = 6;
        } else if (pool == 2 || pool == 3) {
            *hair = irand(24, 29);
            *torso = irand(17, 20);
            *leg = 7;
        } else {
            *hair = irand(30, 34);
            *torso = irand(21, 25);
            *leg = *head;
        }
    }
}

static void spawn_menu_guest(float start_x, int dir_mode) {
    for (int i = 0; i < MAX_MENU_GUESTS; i++) {
        MenuGuest *mg = &g_game.menu_guests[i];
        if (!mg->active) {
            mg->active = 1;
            mg->going_right = (dir_mode >= 0) ? dir_mode : (rand() & 1);
            mg->x = (start_x > -900.0f) ? start_x : (mg->going_right ? -25.0f : 725.0f);
            mg->y = mg->x < 560.0f ? 470.0f : 465.0f;
            mg->speed = frand(100.0f, 150.0f);
            mg->layer = irand(100, 500);
            mg->anim_time = frand(0.0f, 2.0f);
            randomize_appearance(PK_GUEST, &mg->hair, &mg->torso, &mg->head, &mg->leg, &mg->bag);
            return;
        }
    }
}

void game_init(void) {
    memset(&g_game, 0, sizeof(g_game));
#ifdef _WIN32
    srand(GetTickCount());
#else
    srand((unsigned int)time(NULL));
#endif
    g_game.screen = SCR_SOUND_PROMPT;
    g_game.open_win = WIN_NONE;
    g_game.mode = MODE_SELECT;
    g_game.build_cat = CAT_ROOMS;
    g_game.build_cat_selected = 0;
    g_game.build_type = BT_ROOM;
    g_game.has_build_type = 0;
    g_game.zoom = 1.0f;
    g_game.speed = 1;
    g_game.cam_x = 2490.0f;
    g_game.cam_y = 2780.0f;
    g_game.selected_building = -1;
    g_game.selected_person = -1;
    g_game.hover_person = -1;
    g_game.menu_spawn_timer = 0.25f;
    strcpy(g_game.hotel_name, "My hotel");
    strcpy(g_game.name_input, "My hotel");
    // Pre-populate lawn so main menu feels alive on the very first frame!
    for (int i = 0; i < 6; i++) {
        spawn_menu_guest(frand(30.0f, 670.0f), -1);
    }
#ifdef _WIN32
    _mkdir("saves");
#endif
}

void game_new_hotel(const char *name) {
    int keep_sound = app_get_sound_enabled();
    int keep_music = app_get_music_enabled();
    (void)keep_sound; (void)keep_music;

    memset(&g_game, 0, sizeof(g_game));
    g_game.screen = SCR_GAME;
    g_game.open_win = WIN_NONE;
    g_game.mode = MODE_SELECT;
    g_game.build_cat = CAT_ROOMS;
    g_game.build_cat_selected = 0;
    g_game.build_type = BT_ROOM;
    g_game.has_build_type = 0;
    g_game.tutorial_step = 1;
    g_game.next_id = 1;
    g_game.selected_building = -1;

    strncpy(g_game.hotel_name, (name && name[0]) ? name : "My hotel", sizeof(g_game.hotel_name) - 1);
    strncpy(g_game.name_input, g_game.hotel_name, sizeof(g_game.name_input) - 1);
    g_game.money = 40000.0;
    g_game.day = 1;
    g_game.year = 2001;
    g_game.month = 1;
    g_game.dom = 1;
    g_game.reputation = 500.0f;
    g_game.stars = 0;
    g_game.speed = 1;
    g_game.zoom = 1.0f;
    g_game.cam_x = 2490.0f;
    g_game.cam_y = 2780.0f;
    g_game.spawn_timer = 1.5f;
    g_game.autosave_timer = 120.0f;

    // Initial chart point
    g_game.chart[0].day = 1;
    g_game.chart[0].money = (float)g_game.money;
    g_game.chart[0].guests = 0;
    g_game.chart[0].reputation = g_game.reputation;
    g_game.chart_count = 1;

    game_add_feedback("Welcome! Build a Reception, Rooms, and hire a Receptionist.", 2);
    app_play_music(1);
}

void game_set_zoom(float z) {
    if (z < 0.5f) z = 0.5f;
    if (z > 1.5f) z = 1.5f;
    g_game.zoom = z;
    game_clamp_camera();
}

void game_clamp_camera(void) {
    float half_w = (STAGE_W * 0.5f) / g_game.zoom;
    float half_h = (STAGE_H * 0.5f) / g_game.zoom;
    float min_x = half_w;
    float max_x = WORLD_W - half_w;
    if (g_game.cam_x < min_x) g_game.cam_x = min_x;
    if (g_game.cam_x > max_x) g_game.cam_x = max_x;
    float min_y = half_h;
    float max_y = WORLD_H - half_h + 60.0f / g_game.zoom;
    if (g_game.cam_y < min_y) g_game.cam_y = min_y;
    if (g_game.cam_y > max_y) g_game.cam_y = max_y;
}

void game_screen_to_world(float sx, float sy, float *wx, float *wy) {
    *wx = (sx - STAGE_W * 0.5f) / g_game.zoom + g_game.cam_x;
    *wy = (sy - STAGE_H * 0.5f) / g_game.zoom + g_game.cam_y;
}

void game_recompute_elevators(void) {
    // Group contiguous elevator segments of the same type & X into one shaft controlled by the lowest floor segment
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active || !g_building_defs[b->type].is_elevator) continue;
        b->is_elev_master = 1;
        b->elev_min_floor = b->floor;
        b->elev_max_floor = b->floor;
    }
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *a = &g_game.buildings[i];
        if (!a->active || !g_building_defs[a->type].is_elevator) continue;
        int minf = a->floor, maxf = a->floor;
        // Expand downward
        int found = 1;
        while (found) {
            found = 0;
            for (int j = 0; j < MAX_BUILDINGS; j++) {
                Building *b = &g_game.buildings[j];
                if (b->active && b->type == a->type && fabsf(b->x - a->x) < 1.0f && b->floor == minf - 1) {
                    minf--;
                    found = 1;
                    break;
                }
            }
        }
        // Expand upward
        found = 1;
        while (found) {
            found = 0;
            for (int j = 0; j < MAX_BUILDINGS; j++) {
                Building *b = &g_game.buildings[j];
                if (b->active && b->type == a->type && fabsf(b->x - a->x) < 1.0f && b->floor == maxf + 1) {
                    maxf++;
                    found = 1;
                    break;
                }
            }
        }
        a->elev_min_floor = minf;
        a->elev_max_floor = maxf;
        a->is_elev_master = (a->floor == minf);
        if (a->is_elev_master) {
            a->cabin_floor = clampf(a->cabin_floor, (float)minf, (float)maxf);
        }
    }
}

static int floor_has_support(float x, float w, int floor) {
    if (floor <= 0) return 1;
    // Require full or majority support on floor below
    float covered = 0.0f;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active || b->floor != floor - 1) continue;
        float lo = fmaxf(x, b->x);
        float hi = fminf(x + w, b->x + b->w);
        if (hi > lo) covered += (hi - lo);
    }
    return covered >= w - 1.0f;
}

int game_can_place(BuildingType type, float snap_x, int floor) {
    if (type < 0 || type >= BT_TYPE_COUNT) return 0;
    const BuildingDef *d = &g_building_defs[type];
    if (g_game.stars < d->star_req) return 0;
    if (g_game.money < d->build_cost) return 0;
    if (floor < 0 || floor > 40) return 0;

    float w = get_building_pixel_w(type);
    // Exact 1:1 BuildMode.as:402-422 border tolerance (+/- 5px)
    if (snap_x + 5.0f < game_left_border_x()) return 0;
    if (snap_x + w - 5.0f > game_right_border_x()) return 0;

    // Elevators can only be built on ground or on top of matching elevator, and no overlap
    if (d->is_elevator && floor > 0) {
        int has_below = 0;
        for (int i = 0; i < MAX_BUILDINGS; i++) {
            Building *b = &g_game.buildings[i];
            if (b->active && b->type == type && fabsf(b->x - snap_x) < 1.0f && b->floor == floor - 1) {
                has_below = 1;
                break;
            }
        }
        if (!has_below && !floor_has_support(snap_x, w, floor)) return 0;
    } else if (floor > 0 && !floor_has_support(snap_x, w, floor)) {
        return 0;
    }

    // Reception must be on ground floor
    if (type == BT_RECEPTION && floor != 0) return 0;

    // Check overlap
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active || b->floor != floor) continue;
        if (snap_x < b->x + b->w - 1.0f && snap_x + w > b->x + 1.0f) return 0;
    }
    return 1;
}

int game_place_building(BuildingType type, float snap_x, int floor) {
    if (!game_can_place(type, snap_x, floor)) {
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    const BuildingDef *d = &g_building_defs[type];
    float w = get_building_pixel_w(type);
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active) {
            memset(b, 0, sizeof(*b));
            b->active = 1;
            b->id = g_game.next_id++;
            b->type = type;
            b->floor = floor;
            b->x = snap_x;
            b->w = w;
            b->cleanness = 100.0f;
            b->occupied_by = -1;
            b->assigned_staff = -1;
            b->cabin_floor = (float)floor;
            b->target_floor = floor;
            g_game.money -= d->build_cost;
            g_game.cur_month_cost += d->build_cost;
            if (d->is_elevator) game_recompute_elevators();
            spawn_popup(snap_x + w * 0.5f, GROUND_Y - floor * FLOOR_H - 40.0f,
                        "-build", 0xFFCC44FFu);
            char buf[32];
            snprintf(buf, sizeof(buf), "-$%d", d->build_cost);
            // Replace last popup text cleanly
            for (int p = MAX_POPUPS - 1; p >= 0; p--) {
                if (g_game.popups[p].active && strcmp(g_game.popups[p].text, "-build") == 0) {
                    strncpy(g_game.popups[p].text, buf, 31);
                    break;
                }
            }
            app_play_sfx(SFX_BUILD);
            return b->id;
        }
    }
    return 0;
}

int game_find_building_at(float wx, float wy) {
    if (wy > GROUND_Y || wy < 0) return -1;
    int floor = (int)floorf((GROUND_Y - wy) / FLOOR_H);
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (b->active && b->floor == floor && wx >= b->x && wx <= b->x + b->w) {
            return b->id;
        }
    }
    return -1;
}

int game_destroy_by_id(int id) {
    Building *b = game_get_building_by_id(id);
    if (!b) return 0;
    return game_destroy_at(b->x + b->w * 0.5f, GROUND_Y - (float)b->floor * FLOOR_H - 20.0f);
}

int game_find_person_at(float wx, float wy) {
    // 1:1 SelectMode.SortByLayerDesc: pick visible person closest to cursor
    int best_id = -1;
    float best_d2 = 9999.0f;
    for (int i = 0; i < MAX_PEOPLE; i++) {
        Person *p = &g_game.people[i];
        if (!p->active || p->state == PS_IN_ROOM || p->state == PS_RIDE_ELEVATOR) continue;
        float py_foot = GROUND_Y - (float)p->floor * FLOOR_H + PERSON_FLOOR_DY;
        if (wx >= p->x - 16.0f && wx <= p->x + 16.0f && wy >= py_foot - 46.0f && wy <= py_foot + 4.0f) {
            float dx = wx - p->x;
            float dy = wy - (py_foot - 22.0f);
            float d2 = dx * dx + dy * dy;
            if (d2 < best_d2) { best_d2 = d2; best_id = p->id; }
        }
    }
    return best_id;
}

int game_fire_person_by_id(int id) {
    Person *p = game_get_person_by_id(id);
    if (!p || p->kind == PK_GUEST || p->fired) return 0;
    p->fired = 1;
    if (p->target_building > 0) {
        Building *b = game_get_building_by_id(p->target_building);
        if (b && b->assigned_staff == p->id) b->assigned_staff = -1;
        p->target_building = -1;
    }
    p->state = PS_LEAVE_HOTEL;
    char msg[64];
    snprintf(msg, sizeof(msg), "Fired %s.", g_staff_defs[(int)p->kind - 1].name);
    game_add_feedback(msg, 2);
    app_play_sfx(SFX_DESTROY);
    return 1;
}

int game_destroy_at(float wx, float wy) {
    int id = game_find_building_at(wx, wy);
    if (id < 0) return 0;
    Building *b = game_get_building_by_id(id);
    if (!b) return 0;
    const BuildingDef *d = &g_building_defs[b->type];
    // Prevent deleting if something is directly resting on top
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *o = &g_game.buildings[i];
        if (o->active && o->floor == b->floor + 1) {
            if (o->x < b->x + b->w - 1.0f && o->x + o->w > b->x + 1.0f) {
                app_play_sfx(SFX_WRONG);
                game_add_feedback("Remove upper floor rooms first!", 0);
                return 0;
            }
        }
    }
    // Release any guest staying in this room
    for (int i = 0; i < MAX_PEOPLE; i++) {
        Person *p = &g_game.people[i];
        if (!p->active) continue;
        if (p->room_id == id) p->room_id = -1;
        if (p->target_building == id) {
            p->target_building = -1;
            if (p->kind == PK_GUEST) p->state = PS_LEAVE_HOTEL;
            else p->state = PS_STAFF_IDLE;
        }
        if (p->elev_id == id) {
            p->elev_id = -1;
            if (p->state == PS_RIDE_ELEVATOR || p->state == PS_WAIT_ELEVATOR) {
                p->state = p->kind == PK_GUEST ? PS_LEAVE_HOTEL : PS_STAFF_IDLE;
            }
        }
    }
    int refund = d->build_cost / 2;
    game_add_money(refund, b->x + b->w * 0.5f, GROUND_Y - b->floor * FLOOR_H - 35.0f, 1);
    b->active = 0;
    if (g_game.selected_building == id) g_game.selected_building = -1;
    if (d->is_elevator) game_recompute_elevators();
    app_play_sfx(SFX_DESTROY);
    return 1;
}

static int spawn_person(PersonKind kind, float x, int floor) {
    for (int i = 0; i < MAX_PEOPLE; i++) {
        Person *p = &g_game.people[i];
        if (!p->active) {
            memset(p, 0, sizeof(*p));
            p->active = 1;
            p->id = g_game.next_id++;
            p->kind = kind;
            p->x = x;
            p->floor = floor;
            p->target_x = x;
            p->target_floor = floor;
            p->target_building = -1;
            p->room_id = -1;
            p->entering_room = -1;
            p->elev_id = -1;
            p->facing_right = 1;
            p->satisfaction = 75.0f;
            p->hired_year = g_game.year;
            p->hired_month = g_game.month;
            p->hired_dom = g_game.dom;
            // Exact 1:1 Application_Templates_xml.as: ALL staff & guests default to PersonWalk (NO vacuum!)
            p->anim = SPR_ANIM_WALK;
            p->preferred_tier = (g_game.stars >= 4 && (rand() % 3 == 0)) ? 2 : (g_game.stars >= 3 && (rand() % 2 == 0)) ? 1 : 0;
            randomize_appearance(kind, &p->hair, &p->torso, &p->head, &p->leg, &p->bag);
            p->has_bag = (kind == PK_GUEST) ? 1 : 0;

            if (kind == PK_GUEST) {
                p->state = PS_WALK_TO_RECEPTION;
                p->stay_timer = frand(140.0f, 200.0f);
                p->service_cooldown = frand(18.0f, 38.0f);
                p->r = frand(0.85f, 1.0f);
                p->g = frand(0.82f, 1.0f);
                p->b = frand(0.82f, 1.0f);
            } else {
                p->state = PS_STAFF_IDLE;
                if (kind == PK_RECEPTIONIST) { p->r = 0.78f; p->g = 0.90f; p->b = 1.0f; }
                else if (kind == PK_CLEANER) { p->r = 1.0f;  p->g = 1.0f;  p->b = 1.0f; }
                else if (kind == PK_WAITER)  { p->r = 1.0f;  p->g = 0.92f; p->b = 0.78f; }
                else                         { p->r = 0.85f; p->g = 1.0f;  p->b = 0.82f; }
            }
            return p->id;
        }
    }
    return 0;
}

void game_begin_hire_mode(StaffRole role) {
    if (role < 0 || role >= ROLE_COUNT) return;
    g_game.hire_role = role;
    g_game.hire_role_ready = 1;
    randomize_appearance((PersonKind)(PK_RECEPTIONIST + (int)role),
                         &g_game.hire_hair, &g_game.hire_torso,
                         &g_game.hire_head, &g_game.hire_leg, &g_game.hire_bag);
    g_game.mode = MODE_HIRE;
    g_game.open_win = WIN_NONE;
}

int game_can_place_staff(float wx, int floor) {
    if (floor < 0 || floor > 40) return 0;
    if (wx < game_left_border_x() || wx > game_right_border_x()) return 0;
    if (floor == 0) return 1; // ground floor is always walkable inside borders
    // Upper floors require a building underneath where the cursor is
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (b->active && b->floor == floor && wx >= b->x && wx <= b->x + b->w) return 1;
    }
    return 0;
}

int game_place_staff_at(StaffRole role, float wx, int floor) {
    if (!game_can_place_staff(wx, floor)) {
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    const StaffDef *sd = &g_staff_defs[role];
    int id = spawn_person((PersonKind)(PK_RECEPTIONIST + (int)role), wx, floor);
    if (!id) return 0;
    Person *p = game_get_person_by_id(id);
    if (p) {
        if (g_game.hire_role_ready && g_game.hire_role == role) {
            p->hair = g_game.hire_hair;
            p->torso = g_game.hire_torso;
            p->head = g_game.hire_head;
            p->leg = g_game.hire_leg;
            p->bag = g_game.hire_bag;
        }
        p->wander_x = wx;
        p->wander_pause = 0.2f;
    }
    // 1:1 HireMode.as: no upfront hire fee; salary is billed monthly at NewMonthBegin!
    app_play_sfx(SFX_BUY);
    char msg[64];
    snprintf(msg, sizeof(msg), "Hired a %s ($%d/mo salary).", sd->name, sd->wage);
    game_add_feedback(msg, 1);
    // Roll fresh appearance for consecutive hires (exact 1:1 HireMode.as!)
    g_game.hire_role = role;
    g_game.hire_role_ready = 1;
    randomize_appearance((PersonKind)(PK_RECEPTIONIST + (int)role),
                         &g_game.hire_hair, &g_game.hire_torso,
                         &g_game.hire_head, &g_game.hire_leg, &g_game.hire_bag);
    return id;
}

int game_hire_staff(StaffRole role) {
    if (role < 0 || role >= ROLE_COUNT) return 0;
    const StaffDef *sd = &g_staff_defs[role];
    float sx = game_left_border_x() + 20.0f + frand(0.0f, 80.0f);
    int id = spawn_person((PersonKind)(PK_RECEPTIONIST + (int)role), sx, 0);
    if (!id) return 0;
    app_play_sfx(SFX_BUY);
    char msg[64];
    snprintf(msg, sizeof(msg), "Hired a %s ($%d/mo salary).", sd->name, sd->wage);
    game_add_feedback(msg, 1);
    return id;
}

int game_fire_staff(StaffRole role) {
    PersonKind pk = (PersonKind)(PK_RECEPTIONIST + (int)role);
    for (int i = MAX_PEOPLE - 1; i >= 0; i--) {
        Person *p = &g_game.people[i];
        if (p->active && p->kind == pk) {
            if (p->target_building > 0) {
                Building *b = game_get_building_by_id(p->target_building);
                if (b && b->assigned_staff == p->id) b->assigned_staff = -1;
            }
            p->active = 0;
            return 1;
        }
    }
    return 0;
}

int game_take_loan(int amount) {
    int maxl = game_max_loan();
    if (g_game.loan_size + amount > maxl) amount = maxl - (int)g_game.loan_size;
    if (amount <= 0) {
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    g_game.loan_size += amount;
    g_game.borrowed_money += amount;
    g_game.money += amount;
    app_play_sfx(SFX_BUY);
    game_add_feedback("Took a bank loan (10% monthly interest).", 2);
    return 1;
}

int game_repay_loan(int amount) {
    if (g_game.loan_size <= 0) return 0;
    if (amount > (int)g_game.loan_size) amount = (int)g_game.loan_size;
    if (g_game.money < amount) amount = (int)g_game.money;
    if (amount <= 0) {
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    g_game.loan_size -= amount;
    g_game.money -= amount;
    app_play_sfx(SFX_BUY);
    return 1;
}

static Building *find_reception(void) {
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (b->active && b->type == BT_RECEPTION && !b->broken) return b;
    }
    return NULL;
}

static int reception_has_staff(Building *rec) {
    if (!rec) return 0;
    for (int i = 0; i < MAX_PEOPLE; i++) {
        Person *p = &g_game.people[i];
        if (p->active && p->kind == PK_RECEPTIONIST && p->floor == 0 &&
            fabsf(p->x - (rec->x + 200.0f)) < 50.0f) return 1;
    }
    return 0;
}

static Building *find_free_room(int preferred_tier) {
    Building *best = NULL;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active || !g_building_defs[b->type].is_guest_room) continue;
        if (b->occupied_by != -1 || b->broken) continue;
        if (!best) best = b;
        else if ((int)b->type == preferred_tier && (int)best->type != preferred_tier) best = b;
    }
    return best;
}

static Building *find_service(void) {
    Building *cands[64];
    int n = 0;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active || b->broken) continue;
        const BuildingDef *d = &g_building_defs[b->type];
        if (d->service_price <= 0 || b->users_count >= d->capacity) continue;
        if (d->needs_waiter && b->assigned_staff < 0) continue;
        if (n < 64) cands[n++] = b;
    }
    if (n == 0) return NULL;
    return cands[rand() % n];
}

static Building *find_elevator_master(int from_floor, int to_floor, int is_staff, float cur_x) {
    Building *best = NULL;
    float best_dist = 1e9f;
    // Pass 1: prefer matching staff elevator for staff
    for (int pass = 0; pass < 2; pass++) {
        for (int i = 0; i < MAX_BUILDINGS; i++) {
            Building *b = &g_game.buildings[i];
            if (!b->active || !g_building_defs[b->type].is_elevator || !b->is_elev_master) continue;
            const BuildingDef *d = &g_building_defs[b->type];
            if (!is_staff && d->elev_staff_only) continue;
            if (is_staff && pass == 0 && !d->elev_staff_only) continue;
            if (b->elev_min_floor <= from_floor && b->elev_max_floor >= from_floor &&
                b->elev_min_floor <= to_floor   && b->elev_max_floor >= to_floor) {
                float dist = fabsf((b->x + b->w * 0.5f) - cur_x);
                if (dist < best_dist) {
                    best_dist = dist;
                    best = b;
                }
            }
        }
        if (best) return best;
    }
    return NULL;
}

static void change_reputation(float delta) {
    g_game.reputation = clampf(g_game.reputation + delta, 0.0f, 1000.0f);
}

static float elevator_cabin_center_x(const Building *el) {
    /* Matches ui.c: cabin_ox=58 (w=62 -> center 89) for 10p, cabin_ox=79 (w=42 -> center 100) for 5p/staff */
    return el->x + ((el->type == BT_ELEVATOR10) ? 89.0f : 100.0f);
}

static int move_person_toward(Person *p, float tx, int tf, float speed, float dt, PersonState done_state) {
    // Same floor -> walk straight there
    if (p->floor == tf) {
        float dx = tx - p->x;
        if (fabsf(dx) <= speed * dt + 2.0f) {
            p->x = tx;
            p->state = done_state;
            return 1;
        }
        p->facing_right = dx >= 0.0f;
        p->x += (dx >= 0.0f ? 1.0f : -1.0f) * speed * dt;
        // Exact 1:1 WalkToPositionStrategy.as: EVERY person (including Maids!) walks with PersonWalk (NO vacuum!)
        p->anim = SPR_ANIM_WALK;
        return 0;
    }

    // Need an elevator
    Building *el = find_elevator_master(p->floor, tf, p->kind != PK_GUEST, p->x);
    if (!el) {
        // Fallback: no elevator connecting these floors
        if (p->kind == PK_GUEST) {
            change_reputation(-1.5f);
            game_add_feedback("Guests need an elevator to reach upper floors!", 0);
            p->state = PS_LEAVE_HOTEL;
        } else {
            p->state = PS_STAFF_IDLE;
        }
        return 0;
    }
    float ex = elevator_cabin_center_x(el);
    float dx = ex - p->x;
    if (fabsf(dx) <= speed * dt + 4.0f) {
        p->x = ex;
        p->elev_id = el->id;
        /* Resume walking on arrival floor — NEVER jump directly to done_state (causes teleport!) */
        p->after_elev_state = p->state;
        p->target_x = tx;
        p->target_floor = tf;
        p->state = PS_WAIT_ELEVATOR;
        p->anim = SPR_ANIM_IDLE;
    } else {
        p->facing_right = dx >= 0.0f;
        p->x += (dx >= 0.0f ? 1.0f : -1.0f) * speed * dt;
        p->anim = SPR_ANIM_WALK;
    }
    return 0;
}

static void update_elevators(float dt) {
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *el = &g_game.buildings[i];
        if (!el->active || !g_building_defs[el->type].is_elevator || !el->is_elev_master) continue;
        const BuildingDef *d = &g_building_defs[el->type];
        if (el->elev_max_floor <= el->elev_min_floor) continue;

        if (el->door_timer > 0.0f) {
            el->door_timer -= dt;
            continue;
        }

        // Find nearest requested floor (riding passengers first, then waiting)
        int best_floor = -1;
        float best_dist = 999.0f;
        for (int j = 0; j < MAX_PEOPLE; j++) {
            Person *p = &g_game.people[j];
            if (!p->active || p->elev_id != el->id) continue;
            if (p->state == PS_RIDE_ELEVATOR) {
                float df = fabsf((float)p->target_floor - el->cabin_floor);
                if (df < best_dist) { best_dist = df; best_floor = p->target_floor; }
            }
        }
        if (best_floor < 0) {
            for (int j = 0; j < MAX_PEOPLE; j++) {
                Person *p = &g_game.people[j];
                if (!p->active || p->elev_id != el->id) continue;
                if (p->state == PS_WAIT_ELEVATOR) {
                    float df = fabsf((float)p->floor - el->cabin_floor);
                    if (df < best_dist) { best_dist = df; best_floor = p->floor; }
                }
            }
        }

        if (best_floor >= 0) {
            float diff = (float)best_floor - el->cabin_floor;
            float spd = 2.6f; // floors per second
            if (fabsf(diff) <= spd * dt + 0.02f) {
                el->cabin_floor = (float)best_floor;
                el->door_timer = 0.45f;
                // Unload passengers arriving at best_floor
                for (int j = 0; j < MAX_PEOPLE; j++) {
                    Person *p = &g_game.people[j];
                    if (!p->active || p->elev_id != el->id) continue;
                    if (p->state == PS_RIDE_ELEVATOR && p->target_floor == best_floor) {
                        p->floor = best_floor;
                        p->x = elevator_cabin_center_x(el);
                        p->elev_id = -1;
                        el->passengers--;
                        if (el->passengers < 0) el->passengers = 0;
                        p->state = p->after_elev_state;
                    }
                }
                // Board waiting passengers
                for (int j = 0; j < MAX_PEOPLE; j++) {
                    Person *p = &g_game.people[j];
                    if (!p->active || p->elev_id != el->id) continue;
                    if (p->state == PS_WAIT_ELEVATOR && p->floor == best_floor && el->passengers < d->elev_capacity) {
                        p->state = PS_RIDE_ELEVATOR;
                        el->passengers++;
                        el->guests_served++;
                    }
                }
            } else {
                el->cabin_floor += (diff > 0 ? 1.0f : -1.0f) * spd * dt;
            }
            /* Keep riding passengers' X synced to the visible cabin center */
            float ecx = elevator_cabin_center_x(el);
            for (int j = 0; j < MAX_PEOPLE; j++) {
                Person *p = &g_game.people[j];
                if (p->active && p->elev_id == el->id && p->state == PS_RIDE_ELEVATOR) {
                    p->x = ecx;
                }
            }
        }
    }
}

static void get_walkable_span(int floor, float cur_x, float *out_lo, float *out_hi) {
    if (floor == 0) {
        *out_lo = game_left_border_x() + 18.0f;
        *out_hi = game_right_border_x() - 18.0f;
        return;
    }
    float lo = cur_x - 30.0f, hi = cur_x + 30.0f;
    // Expand across contiguous buildings on this floor
    for (int iter = 0; iter < 16; iter++) {
        int changed = 0;
        for (int i = 0; i < MAX_BUILDINGS; i++) {
            Building *b = &g_game.buildings[i];
            if (!b->active || b->floor != floor) continue;
            if (b->x <= hi + 4.0f && b->x + b->w >= lo - 4.0f) {
                if (b->x + 14.0f < lo) { lo = b->x + 14.0f; changed = 1; }
                if (b->x + b->w - 14.0f > hi) { hi = b->x + b->w - 14.0f; changed = 1; }
            }
        }
        if (!changed) break;
    }
    *out_lo = lo;
    *out_hi = hi;
}

static void wander_on_floor(Person *p, float speed, float dt, enum SpriteId idle_anim) {
    if (p->wander_pause > 0.0f) {
        p->wander_pause -= dt;
        p->anim = idle_anim;
        if (p->wander_pause <= 0.0f) {
            float lo, hi;
            get_walkable_span(p->floor, p->x, &lo, &hi);
            p->wander_x = (hi > lo + 10.0f) ? frand(lo, hi) : p->x;
        }
        return;
    }
    float dx = p->wander_x - p->x;
    if (fabsf(dx) <= speed * dt + 2.0f) {
        p->x = p->wander_x;
        p->wander_pause = frand(0.8f, 2.2f);
        p->anim = idle_anim;
    } else {
        p->facing_right = dx >= 0.0f;
        p->x += (dx >= 0.0f ? 1.0f : -1.0f) * speed * dt;
        // 1:1 WanderStrategy uses WalkToPositionStrategy -> PersonWalk (NO vacuum for idle Maids!)
        p->anim = SPR_ANIM_WALK;
    }
}

static void service_station_pos(const Building *svc, int person_id, float *out_x, int *out_flip) {
    /* Exact 1:1 guestPositions / guestFlips from Application_Templates_xml.as */
    static const float laundry_x[4]  = { 85.0f, 125.0f, 165.0f, 205.0f };
    static const int   laundry_f[4]  = { 0, 0, 0, 0 };
    static const float arcade_x[4]   = { 76.0f, 106.0f, 174.0f, 207.0f };
    static const int   arcade_f[4]   = { 1, 0, 1, 0 };
    static const float beauty_x[4]   = { 71.0f, 127.0f, 152.0f, 213.0f };
    static const int   beauty_f[4]   = { 0, 1, 0, 1 };
    static const float internet_x[4] = { 76.0f, 135.0f, 164.0f, 225.0f };
    static const int   internet_f[4] = { 0, 1, 0, 1 };
    int slot = (person_id < 0 ? -person_id : person_id) % 4;
    if (svc->type == BT_LAUNDRY)  { *out_x = svc->x + laundry_x[slot];  *out_flip = laundry_f[slot];  return; }
    if (svc->type == BT_ARCADE)   { *out_x = svc->x + arcade_x[slot];   *out_flip = arcade_f[slot];   return; }
    if (svc->type == BT_BEAUTY)   { *out_x = svc->x + beauty_x[slot];   *out_flip = beauty_f[slot];   return; }
    if (svc->type == BT_INTERNET) { *out_x = svc->x + internet_x[slot]; *out_flip = internet_f[slot]; return; }
    float pad = 40.0f;
    float usable = svc->w > pad * 2.0f ? svc->w - pad * 2.0f : svc->w * 0.5f;
    int cap = g_building_defs[svc->type].capacity;
    if (cap < 1) cap = 1;
    int s = (person_id < 0 ? -person_id : person_id) % cap;
    float frac = (cap > 1) ? ((float)s / (float)(cap - 1)) : 0.5f;
    *out_x = svc->x + pad + usable * frac;
    *out_flip = (s & 1);
}

static void update_guest(Person *p, float dt) {
    float walk_spd = 72.0f;
    switch (p->state) {
    case PS_WALK_TO_RECEPTION: {
        Building *rec = find_reception();
        if (!rec) {
            change_reputation(-0.5f);
            game_add_feedback("Build a Reception desk so guests can check in!", 0);
            p->timer = 0.0f;
            p->after_door_state = PS_LEAVE_HOTEL;
            p->state = PS_WANDER;
            return;
        }
        p->target_building = rec->id;
        // Exact 1:1 guestPosition="170" from Application_Templates_xml.as
        if (move_person_toward(p, rec->x + 170.0f, 0, walk_spd, dt, PS_WAIT_CHECKIN)) {
            p->facing_right = 1; // face the receptionist at x+200
        }
        break;
    }
    case PS_WAIT_CHECKIN: {
        Building *rec = game_get_building_by_id(p->target_building);
        p->timer += dt;
        if (rec && reception_has_staff(rec) && p->timer >= 1.2f) {
            Building *room = find_free_room(p->preferred_tier);
            if (!room) {
                change_reputation(-1.2f);
                p->state = PS_LEAVE_HOTEL;
                game_add_feedback("No free rooms available!", 0);
                return;
            }
            const BuildingDef *rd = &g_building_defs[room->type];
            room->occupied_by = p->id;
            room->guests_served++;
            rec->guests_served++;
            p->room_id = room->id;
            p->checked_in = 1;
            p->checkin_day = g_game.day;
            p->timer = 0.0f;
            // Exact 1:1 GuestBehaviour.as:1028-1039: pay roomPrice * (stayTime / secondsPerDay) at check-in!
            int stay_days = (int)roundf(p->stay_timer / SECONDS_PER_DAY);
            if (stay_days < 1) stay_days = 1;
            int total_payment = rd->room_price * stay_days;
            p->money_spent += total_payment;
            game_add_money(total_payment, rec->x + 170.0f, GROUND_Y - 42.0f, 1);
            change_reputation(0.8f);
            p->target_building = room->id;
            p->state = PS_WALK_TO_ROOM;
        } else if (!rec || !reception_has_staff(rec)) {
            // 1:1 GuestBehaviour.as:396 -> wander while waiting for a Receptionist!
            wander_on_floor(p, 58.0f, dt, SPR_ANIM_IDLE);
            if (p->timer > 22.0f) {
                change_reputation(-2.0f);
                game_add_feedback("Guest left: reception queue too slow (hire a Receptionist)!", 0);
                p->state = PS_LEAVE_HOTEL;
            }
        } else {
            p->anim = SPR_ANIM_IDLE;
            p->facing_right = 1;
        }
        break;
    }
    case PS_WALK_TO_ROOM: {
        Building *room = game_get_building_by_id(p->room_id);
        if (!room) { p->state = PS_LEAVE_HOTEL; return; }
        // Exact 1:1 EnterRoomStrategy.as:57 & ExitRoomStrategy.as:53 -> approach LEFT side (door_x - 35)!
        float entry_start = room->x + g_building_defs[room->type].door_x - 35.0f;
        if (move_person_toward(p, entry_start, room->floor, walk_spd, dt, PS_ENTER_ROOM)) {
            p->entering_room = room->id;
            p->facing_right = 1; // step RIGHT into doorway
        }
        break;
    }
    case PS_ENTER_ROOM: {
        Building *room = game_get_building_by_id(p->room_id);
        if (!room) { p->entering_room = -1; p->state = PS_LEAVE_HOTEL; return; }
        p->entering_room = room->id;
        float door_in = room->x + g_building_defs[room->type].door_x;
        float dx = door_in - p->x;
        if (fabsf(dx) <= 44.0f * dt + 1.5f) {
            p->x = door_in;
            p->entering_room = -1;
            p->state = PS_IN_ROOM;
        } else {
            p->facing_right = dx >= 0.0f;
            p->x += (dx >= 0.0f ? 1.0f : -1.0f) * 44.0f * dt;
            p->anim = SPR_ANIM_WALK;
        }
        break;
    }
    case PS_IN_ROOM: {
        Building *room = game_get_building_by_id(p->room_id);
        if (!room) { p->state = PS_LEAVE_HOTEL; return; }
        p->anim = SPR_ANIM_IDLE;
        p->has_bag = 0;
        p->stay_timer -= dt;
        p->service_cooldown -= dt;
        room->cleanness = clampf(room->cleanness - dt * 0.50f, 0.0f, 100.0f);
        // Cleanliness penalty from Config.as
        if (room->cleanness < 60.0f) p->satisfaction = clampf(p->satisfaction - dt * 0.8f, 0.0f, 100.0f);

        if (p->stay_timer <= 0.0f) {
            // Exact 1:1 ExitRoomStrategy.as:53 -> emerge from door_x walking LEFT to door_x - 35!
            p->has_bag = 1;
            Building *rec = find_reception();
            room->occupied_by = -1;
            p->entering_room = room->id;
            p->x = room->x + g_building_defs[room->type].door_x;
            p->facing_right = 0;
            if (p->satisfaction >= 65.0f) change_reputation(1.5f);
            else change_reputation(-1.2f);
            p->timer = 0.0f;
            if (rec) {
                p->target_building = rec->id;
                p->after_door_state = PS_WAIT_CHECKOUT;
            } else {
                p->after_door_state = PS_LEAVE_HOTEL;
            }
            p->state = PS_EXIT_ROOM;
            return;
        }
        if (p->service_cooldown <= 0.0f) {
            Building *svc = find_service();
            p->entering_room = room->id;
            p->x = room->x + g_building_defs[room->type].door_x;
            p->facing_right = 0;
            p->timer = 0.0f;
            if (svc) {
                svc->users_count++;
                p->target_building = svc->id;
                p->after_door_state = PS_WALK_TO_SERVICE;
            } else {
                // 1:1 GuestBehaviour.as: stroll around the hotel corridors even with no amenities built!
                p->after_door_state = PS_WANDER;
                p->wander_pause = 0.0f;
                p->wander_x = p->x;
            }
            p->state = PS_EXIT_ROOM;
            p->service_cooldown = frand(18.0f, 36.0f);
        }
        break;
    }
    case PS_WANDER: {
        // Stroll freely along the current floor, then return to room (or leave if no room)
        p->timer += dt;
        p->stay_timer -= dt;
        wander_on_floor(p, 58.0f, dt, SPR_ANIM_IDLE);
        if (p->timer >= 10.0f) {
            p->timer = 0.0f;
            if (p->room_id > 0 && p->stay_timer > 5.0f) {
                p->state = PS_WALK_TO_ROOM;
            } else {
                p->state = (p->after_door_state == PS_LEAVE_HOTEL) ? PS_LEAVE_HOTEL : PS_WALK_TO_ROOM;
            }
        }
        break;
    }
    case PS_EXIT_ROOM: {
        Building *room = game_get_building_by_id(p->entering_room);
        if (!room) { p->entering_room = -1; p->state = p->after_door_state; return; }
        float door_out = room->x + g_building_defs[room->type].door_x - 35.0f;
        float dx = door_out - p->x;
        if (fabsf(dx) <= 44.0f * dt + 1.5f) {
            p->x = door_out;
            p->entering_room = -1;
            if (p->after_door_state == PS_WAIT_CHECKOUT || p->after_door_state == PS_LEAVE_HOTEL) {
                p->room_id = -1;
            }
            p->state = p->after_door_state;
        } else {
            p->facing_right = dx >= 0.0f;
            p->x += (dx >= 0.0f ? 1.0f : -1.0f) * 44.0f * dt;
            p->anim = SPR_ANIM_WALK;
        }
        break;
    }
    case PS_WALK_TO_SERVICE: {
        Building *svc = game_get_building_by_id(p->target_building);
        if (!svc || svc->broken) {
            if (svc && svc->users_count > 0) svc->users_count--;
            p->target_building = -1;
            p->state = PS_WALK_TO_ROOM;
            return;
        }
        float tx = 0.0f;
        int flip = 0;
        service_station_pos(svc, p->id, &tx, &flip);
        if (move_person_toward(p, tx, svc->floor, walk_spd, dt, PS_IN_SERVICE)) {
            p->facing_right = !flip;
            p->timer = 0.0f;
        }
        break;
    }
    case PS_IN_SERVICE: {
        Building *svc = game_get_building_by_id(p->target_building);
        if (!svc || svc->broken) {
            if (svc && svc->users_count > 0) svc->users_count--;
            p->target_building = -1;
            p->state = PS_WALK_TO_ROOM;
            return;
        }
        const BuildingDef *sd = &g_building_defs[svc->type];
        float tx = 0.0f;
        int flip = 0;
        service_station_pos(svc, p->id, &tx, &flip);
        p->x = tx;
        p->facing_right = !flip;
        /* Pick matching guest animation — never SPR_ANIM_MANAGER (employee repair pose!) */
        switch (svc->type) {
        case BT_CAFE: case BT_ROOF_CAFE: case BT_RESTAURANT: p->anim = SPR_ANIM_EAT; break;
        case BT_GYM: p->anim = SPR_ANIM_GYM; break;
        case BT_BOWLING: p->anim = SPR_ANIM_BOWL; break;
        case BT_DISCO: p->anim = (p->id & 1) ? SPR_ANIM_DANCE_A : SPR_ANIM_DANCE_B; break;
        case BT_POOL: p->anim = SPR_ANIM_POOL; break;
        case BT_CINEMA: p->anim = SPR_ANIM_CINEMA; break;
        default: p->anim = SPR_ANIM_IDLE; break;
        }
        p->timer += dt;
        if (p->timer >= 7.0f) {
            svc->users_count--;
            if (svc->users_count < 0) svc->users_count = 0;
            svc->guests_served++;
            svc->cur_month_uses++;
            svc->cur_month_income += sd->service_price;
            svc->wear_timer += 1.0f;
            if (svc->wear_timer >= 12.0f) { svc->broken = 1; svc->wear_timer = 0.0f; }
            p->money_spent += sd->service_price;
            game_add_money(sd->service_price, svc->x + svc->w * 0.5f,
                           GROUND_Y - svc->floor * FLOOR_H - 42.0f, 1);
            p->satisfaction = clampf(p->satisfaction + 8.0f, 0.0f, 100.0f);
            change_reputation(0.6f);
            p->timer = 0.0f;
            p->state = PS_WALK_TO_ROOM;
        }
        break;
    }
    case PS_WAIT_CHECKOUT: {
        Building *rec = game_get_building_by_id(p->target_building);
        if (!rec) { p->state = PS_LEAVE_HOTEL; return; }
        if (move_person_toward(p, rec->x + rec->w * 0.5f, 0, walk_spd, dt, PS_LEAVE_HOTEL)) {
            p->target_building = -1;
        }
        break;
    }
    case PS_LEAVE_HOTEL: {
        float exit_x = fmaxf(game_left_border_x() - 280.0f, 40.0f);
        if (move_person_toward(p, exit_x, 0, walk_spd, dt, PS_LEAVE_HOTEL)) {
            p->active = 0;
        }
        break;
    }
    case PS_WAIT_ELEVATOR:
        p->anim = SPR_ANIM_IDLE;
        break;
    case PS_RIDE_ELEVATOR: {
        Building *el = game_get_building_by_id(p->elev_id);
        if (!el) { p->state = PS_LEAVE_HOTEL; return; }
        p->x = el->x + el->w * 0.5f;
        p->floor = (int)roundf(el->cabin_floor);
        p->anim = SPR_ANIM_IDLE;
        break;
    }
    default:
        break;
    }
}

static void update_staff(Person *p, float dt) {
    float walk_spd = 86.0f;
    if (p->fired) {
        if (p->state == PS_WAIT_ELEVATOR) { p->anim = SPR_ANIM_IDLE; return; }
        if (p->state == PS_RIDE_ELEVATOR) {
            Building *el = game_get_building_by_id(p->elev_id);
            if (!el) { p->active = 0; return; }
            p->x = el->x + el->w * 0.5f;
            p->floor = (int)roundf(el->cabin_floor);
            p->anim = SPR_ANIM_IDLE;
            return;
        }
        float exit_x = fmaxf(game_left_border_x() - 280.0f, 40.0f);
        if (move_person_toward(p, exit_x, 0, walk_spd, dt, PS_LEAVE_HOTEL)) {
            if (g_game.selected_person == p->id) g_game.selected_person = -1;
            p->active = 0;
        }
        return;
    }
    if (p->state == PS_WAIT_ELEVATOR) { p->anim = SPR_ANIM_IDLE; return; }
    if (p->state == PS_RIDE_ELEVATOR) {
        Building *el = game_get_building_by_id(p->elev_id);
        if (!el) { p->state = PS_STAFF_IDLE; return; }
        p->x = el->x + el->w * 0.5f;
        p->floor = (int)roundf(el->cabin_floor);
        p->anim = SPR_ANIM_IDLE;
        return;
    }

    if (p->kind == PK_RECEPTIONIST || p->kind == PK_WAITER) {
        Building *b = game_get_building_by_id(p->target_building);
        if (!b || b->broken) {
            if (b && b->assigned_staff == p->id) b->assigned_staff = -1;
            p->target_building = -1;
            // Find unstaffed Reception / Cafe / Restaurant
            for (int i = 0; i < MAX_BUILDINGS; i++) {
                Building *cand = &g_game.buildings[i];
                if (!cand->active || cand->broken) continue;
                const BuildingDef *cd = &g_building_defs[cand->type];
                int match = (p->kind == PK_RECEPTIONIST && cd->needs_receptionist) ||
                            (p->kind == PK_WAITER && cd->needs_waiter);
                if (match && cand->assigned_staff < 0) {
                    cand->assigned_staff = p->id;
                    p->target_building = cand->id;
                    p->state = PS_STAFF_WALK;
                    break;
                }
            }
            if (p->target_building < 0) {
                wander_on_floor(p, 52.0f, dt, SPR_ANIM_IDLE);
                return;
            }
        }
        b = game_get_building_by_id(p->target_building);
        if (b) {
            if (p->kind == PK_RECEPTIONIST) {
                // Exact 1:1 workerPosition="200" from Application_Templates_xml.as, facing left toward guest!
                if (move_person_toward(p, b->x + 200.0f, b->floor, walk_spd, dt, PS_STAFF_WORK)) {
                    p->anim = SPR_ANIM_IDLE;
                    p->facing_right = 0;
                } else if (p->state == PS_STAFF_WORK && fabsf(p->x - (b->x + 200.0f)) < 3.0f) {
                    p->anim = SPR_ANIM_IDLE;
                    p->facing_right = 0;
                }
            } else if (p->state == PS_STAFF_WORK && p->floor == b->floor &&
                       fabsf(p->x - (b->x + b->w * 0.5f)) < b->w * 0.45f) {
                // Waiters gently patrol their cafe/restaurant counter!
                if (p->wander_pause > 0.0f) {
                    p->wander_pause -= dt;
                    p->anim = SPR_ANIM_IDLE;
                    if (p->wander_pause <= 0.0f) {
                        p->wander_x = b->x + frand(36.0f, b->w - 36.0f);
                    }
                } else {
                    float dx = p->wander_x - p->x;
                    if (fabsf(dx) <= 32.0f * dt + 2.0f) {
                        p->wander_pause = frand(1.2f, 3.0f);
                        p->anim = SPR_ANIM_IDLE;
                    } else {
                        p->facing_right = dx >= 0.0f;
                        p->x += (dx >= 0.0f ? 1.0f : -1.0f) * 32.0f * dt;
                        p->anim = SPR_ANIM_WALK;
                    }
                }
            } else if (move_person_toward(p, b->x + b->w * 0.5f, b->floor, walk_spd, dt, PS_STAFF_WORK)) {
                p->anim = SPR_ANIM_IDLE;
                p->wander_pause = frand(0.5f, 1.5f);
            }
        }
    } else if (p->kind == PK_CLEANER) {
        if (p->state == PS_STAFF_IDLE) {
            Building *dirtiest = NULL;
            for (int i = 0; i < MAX_BUILDINGS; i++) {
                Building *b = &g_game.buildings[i];
                if (!b->active || !g_building_defs[b->type].is_guest_room) continue;
                if (b->cleanness < 80.0f && (!dirtiest || b->cleanness < dirtiest->cleanness)) {
                    dirtiest = b;
                }
            }
            if (dirtiest) {
                p->target_building = dirtiest->id;
                p->state = PS_STAFF_WALK;
            } else {
                // Patrol hotel corridors with vacuum while idle!
                wander_on_floor(p, 56.0f, dt, SPR_ANIM_IDLE);
            }
        } else if (p->state == PS_STAFF_WALK) {
            Building *b = game_get_building_by_id(p->target_building);
            if (!b) { p->state = PS_STAFF_IDLE; return; }
            if (move_person_toward(p, b->x + b->w * 0.5f, b->floor, walk_spd, dt, PS_STAFF_WORK)) {
                p->timer = 0.0f;
                p->wander_x = b->x + frand(20.0f, b->w - 20.0f);
            }
        } else if (p->state == PS_STAFF_WORK) {
            // Exact 1:1 DoCleanRoomStrategy.as: switch to PersonClean (with vacuum!) and vacuum back and forth!
            Building *b = game_get_building_by_id(p->target_building);
            if (!b) { p->state = PS_STAFF_IDLE; return; }
            p->anim = SPR_ANIM_MAID;
            float dx = p->wander_x - p->x;
            if (fabsf(dx) <= 45.0f * dt + 2.0f) {
                p->wander_x = b->x + frand(20.0f, b->w - 20.0f);
            } else {
                p->facing_right = dx >= 0.0f;
                p->x += (dx >= 0.0f ? 1.0f : -1.0f) * 45.0f * dt;
            }
            b->cleanness = clampf(b->cleanness + dt * 28.0f, 0.0f, 100.0f);
            if (b->cleanness >= 99.0f) {
                b->cleanness = 100.0f;
                p->target_building = -1;
                p->state = PS_STAFF_IDLE;
                p->anim = SPR_ANIM_WALK;
            }
        }
    } else if (p->kind == PK_MECHANIC) {
        if (p->state == PS_STAFF_IDLE) {
            for (int i = 0; i < MAX_BUILDINGS; i++) {
                Building *b = &g_game.buildings[i];
                if (b->active && b->broken) {
                    p->target_building = b->id;
                    p->state = PS_STAFF_WALK;
                    break;
                }
            }
            if (p->state == PS_STAFF_IDLE) wander_on_floor(p, 54.0f, dt, SPR_ANIM_IDLE);
        } else if (p->state == PS_STAFF_WALK) {
            Building *b = game_get_building_by_id(p->target_building);
            if (!b || !b->broken) { p->state = PS_STAFF_IDLE; return; }
            if (move_person_toward(p, b->x + b->w * 0.5f, b->floor, walk_spd, dt, PS_STAFF_WORK)) {
                p->timer = 0.0f;
            }
        } else if (p->state == PS_STAFF_WORK) {
            Building *b = game_get_building_by_id(p->target_building);
            if (!b) { p->state = PS_STAFF_IDLE; return; }
            /* Use consistent modular character rig (NOT glitchy 15-frame SPR_ANIM_MANAGER!) */
            p->anim = SPR_ANIM_IDLE;
            p->timer += dt;
            if (p->timer >= 3.5f) {
                b->broken = 0;
                b->wear_timer = 0.0f;
                p->target_building = -1;
                p->state = PS_STAFF_IDLE;
            }
        }
    }
}

static void on_new_month(void) {
    // Upkeep costs + staff wages + loan interest
    double upkeep = 0.0;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active) continue;
        const BuildingDef *d = &g_building_defs[b->type];
        upkeep += d->keep_cost;
        b->prev_month_income = b->cur_month_income;
        int cap = d->capacity > 0 ? d->capacity : 1;
        float load = (float)b->cur_month_uses / (float)(cap * 30);
        b->prev_month_load = clampf(load, 0.0f, 1.0f);
        b->cur_month_income = 0;
        b->cur_month_uses = 0;
    }
    for (int r = 0; r < ROLE_COUNT; r++) {
        upkeep += (double)game_staff_count((StaffRole)r) * g_staff_defs[r].wage;
    }
    double loan_int = g_game.loan_size * LOAN_PERCENT;
    double total = upkeep + loan_int;
    g_game.money -= total;
    g_game.cur_month_cost += total;

    g_game.prev_month_income = g_game.cur_month_income;
    g_game.prev_month_cost = g_game.cur_month_cost;
    g_game.cur_month_income = 0.0;
    g_game.cur_month_cost = 0.0;

    // 1:1 LowBudgetTutorialItem.as (Tip_07)
    if (g_game.tutorial_step == 0 && !g_game.low_budget_tip_shown &&
        g_game.prev_month_income < g_game.prev_month_cost) {
        g_game.tip_active = 1;
        g_game.low_budget_tip_shown = 1;
    }

    char msg[96];
    snprintf(msg, sizeof(msg), "Monthly bills: -$%.0f (upkeep $%.0f, loan int $%.0f)", total, upkeep, loan_int);
    game_add_feedback(msg, 2);
}

static void on_day_ended(void) {
    g_game.day++;
    g_game.dom++;
    if (g_game.dom > days_in_month(g_game.year, g_game.month)) {
        g_game.dom = 1;
        g_game.month++;
        if (g_game.month > 12) {
            g_game.month = 1;
            g_game.year++;
        }
        on_new_month();
    }

    // Star progression check (1:1 Config.as criteria)
    if (g_game.stars < 5) {
        const StarCriteria *sc = &g_star_criteria[g_game.stars];
        int rooms = game_total_guest_rooms();
        if (g_game.money >= sc->money && rooms >= sc->rooms && g_game.reputation >= sc->reputation) {
            g_game.time_star_criteria_met += 1.0f;
            if (g_game.time_star_criteria_met >= DAYS_TO_STARS) {
                g_game.stars++;
                g_game.time_star_criteria_met = 0.0f;
                g_game.time_since_stars = 0.0f;
                app_play_sfx(SFX_CERTIFY);
                char msg[96];
                snprintf(msg, sizeof(msg), "Congratulations! Your hotel earned %d Star%s!",
                         g_game.stars, g_game.stars == 1 ? "" : "s");
                game_add_feedback(msg, 1);
                if (g_game.stars == 5 && !g_game.won) {
                    g_game.won = 1;
                    g_game.open_win = WIN_WIN;
                }
            }
        } else {
            g_game.time_star_criteria_met = fmaxf(0.0f, g_game.time_star_criteria_met - 0.5f);
        }
    }

    // Chart snapshot every 5 days
    if (g_game.day % 5 == 0) {
        if (g_game.chart_count >= MAX_CHART_PTS) {
            memmove(&g_game.chart[0], &g_game.chart[1], sizeof(ChartPt) * (MAX_CHART_PTS - 1));
            g_game.chart_count = MAX_CHART_PTS - 1;
        }
        ChartPt *pt = &g_game.chart[g_game.chart_count++];
        pt->day = g_game.day;
        pt->money = (float)g_game.money;
        pt->guests = game_guest_count();
        pt->reputation = g_game.reputation;
    }
}

void game_update(float real_dt) {
    if (real_dt > 0.05f) real_dt = 0.05f;
    g_game.anim_clock += real_dt;
    if (g_game.toast_timer > 0.0f) g_game.toast_timer -= real_dt;
    if (g_game.autosave_flash > 0.0f) g_game.autosave_flash -= real_dt;

    if (g_game.screen == SCR_MAIN_MENU || g_game.screen == SCR_SOUND_PROMPT) {
        g_game.menu_spawn_timer -= real_dt;
        if (g_game.menu_spawn_timer <= 0.0f) {
            spawn_menu_guest(-999.0f, -1);
            g_game.menu_spawn_timer = frand(0.3f, 1.0f);
        }
        for (int i = 0; i < MAX_MENU_GUESTS; i++) {
            MenuGuest *mg = &g_game.menu_guests[i];
            if (!mg->active) continue;
            mg->anim_time += real_dt;
            mg->x += (mg->going_right ? 1.0f : -1.0f) * mg->speed * real_dt;
            mg->y = (mg->x < 560.0f) ? 470.0f : 465.0f;
            if (mg->x < -60.0f || mg->x > 760.0f) mg->active = 0;
        }
        return;
    }

    if (g_game.screen != SCR_GAME) return;
    update_cam_follow(real_dt);
    if (g_game.speed == 0) return;

    float dt = real_dt * (float)g_game.speed;

    // Day timer
    g_game.day_timer += dt;
    while (g_game.day_timer >= SECONDS_PER_DAY) {
        g_game.day_timer -= SECONDS_PER_DAY;
        on_day_ended();
    }

    // Autosave every 120 real seconds (slot 5 = Autosave, 1..4 = manual slots)
    g_game.autosave_timer -= real_dt;
    if (g_game.autosave_timer <= 0.0f) {
        g_game.autosave_timer = 120.0f;
        game_save_slot(5);
        g_game.autosave_flash = 2.5f;
    }

    // Guest spawn formula (exact 1:1 from Config.as!)
    int rooms = game_total_guest_rooms();
    if (rooms > 0 && find_reception()) {
        float r = clampf(g_game.reputation, 0.0f, 1000.0f);
        float target_guests = (float)rooms * (sinf(r * 3.1415926f / 1000.0f - 1.5707963f) * 0.45f + 0.55f);
        int cur_guests = game_guest_count();
        if (target_guests < 1.0f) target_guests = 1.0f;
        float ratio = (float)cur_guests / target_guests;
        float r4 = clampf(ratio * ratio * ratio * ratio, 0.5f, 2.0f);
        float interval = (230.0f / (target_guests + 1.0f)) * r4;
        if (interval < 1.5f) interval = 1.5f;
        if (interval > 20.0f) interval = 20.0f;

        g_game.spawn_timer -= dt;
        if (g_game.spawn_timer <= 0.0f && cur_guests < rooms + 4) {
            float appear_x = fmaxf(game_left_border_x() - 260.0f, 40.0f);
            spawn_person(PK_GUEST, appear_x, 0);
            g_game.spawn_timer = interval;
        }
    }

    // Update elevators, room doors, empty-room dirt (RoomBehaviour.as: 0.1/s), & people
    update_elevators(dt);
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *b = &g_game.buildings[i];
        if (!b->active) continue;
        if (b->door_open_timer > 0.0f) b->door_open_timer -= dt;
        if (g_building_defs[b->type].is_guest_room && b->occupied_by == -1) {
            b->cleanness = clampf(b->cleanness - dt * 0.10f, 0.0f, 100.0f);
        }
    }
    for (int i = 0; i < MAX_PEOPLE; i++) {
        Person *p = &g_game.people[i];
        if (!p->active) continue;
        p->anim_time += dt;
        if (p->kind == PK_GUEST) update_guest(p, dt);
        else update_staff(p, dt);
    }

    // Popups
    for (int i = 0; i < MAX_POPUPS; i++) {
        if (!g_game.popups[i].active) continue;
        g_game.popups[i].y -= 28.0f * real_dt;
        g_game.popups[i].life -= real_dt;
        if (g_game.popups[i].life <= 0.0f) g_game.popups[i].active = 0;
    }
}

// ---- Save / Load (simple binary format, endian-tagged per architecture) ----
#if defined(__BIG_ENDIAN__) || defined(__powerpc__) || defined(TH_MACOS9)
#define SAVE_MAGIC 0x48544D42u /* 'HTMB' big-endian PPC */
#else
#define SAVE_MAGIC 0x48544D32u /* 'HTM2' little-endian x86/x64 */
#endif

int game_save_slot(int slot) {
    if (slot < 1 || slot > MAX_SAVE_SLOTS) return 0;
    char path[MAX_PATH + 32];
    get_save_path(slot, path, sizeof(path), 1);
    FILE *f = fopen(path, "wb");
    if (!f) {
        snprintf(g_game.toast, sizeof(g_game.toast), "Failed to save Slot %d", slot);
        g_game.toast_timer = 2.5f;
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    unsigned int magic = SAVE_MAGIC;
    int ok = (fwrite(&magic, sizeof(magic), 1, f) == 1 &&
              fwrite(&g_game, sizeof(g_game), 1, f) == 1);
    fclose(f);
    if (!ok) {
        snprintf(g_game.toast, sizeof(g_game.toast), "Write error on Slot %d", slot);
        g_game.toast_timer = 2.5f;
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    if (slot != 5) {
        snprintf(g_game.toast, sizeof(g_game.toast), "Game saved to Slot %d", slot);
        g_game.toast_timer = 2.0f;
        app_play_sfx(SFX_BUY);
    }
    return 1;
}

int game_load_slot(int slot) {
    if (slot < 1 || slot > MAX_SAVE_SLOTS) return 0;
    char path[MAX_PATH + 32];
    get_save_path(slot, path, sizeof(path), 0);
    FILE *f = fopen(path, "rb");
    if (!f) {
        snprintf(g_game.toast, sizeof(g_game.toast), "Slot %d is empty", slot);
        g_game.toast_timer = 2.0f;
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    unsigned int magic = 0;
    if (fread(&magic, sizeof(magic), 1, f) != 1 || magic != SAVE_MAGIC) {
        fclose(f);
        snprintf(g_game.toast, sizeof(g_game.toast), "Incompatible save format (please re-save)");
        g_game.toast_timer = 3.0f;
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    static GameState tmp;
    if (fread(&tmp, sizeof(tmp), 1, f) != 1) {
        fclose(f);
        snprintf(g_game.toast, sizeof(g_game.toast), "Corrupted save file in Slot %d", slot);
        g_game.toast_timer = 3.0f;
        app_play_sfx(SFX_WRONG);
        return 0;
    }
    fclose(f);
    g_game = tmp;
    g_game.screen = SCR_GAME;
    g_game.open_win = WIN_NONE;
    g_game.mode = MODE_SELECT;
    g_game.selected_building = -1;
    g_game.selected_person = -1;
    g_game.hover_person = -1;
    g_cam_follow = 0;
    g_game.toast_timer = 0.0f;
    game_recompute_elevators();
    app_play_music(1);
    return 1;
}

SaveMeta game_peek_slot(int slot) {
    SaveMeta meta;
    memset(&meta, 0, sizeof(meta));
    if (slot < 1 || slot > MAX_SAVE_SLOTS) return meta;
    char path[MAX_PATH + 32];
    get_save_path(slot, path, sizeof(path), 0);
    FILE *f = fopen(path, "rb");
    if (!f) return meta;
    unsigned int magic = 0;
    if (fread(&magic, sizeof(magic), 1, f) != 1 || magic != SAVE_MAGIC) {
        fclose(f);
        return meta;
    }
    static GameState tmp;
    if (fread(&tmp, sizeof(tmp), 1, f) != 1) {
        fclose(f);
        return meta;
    }
    fclose(f);
    meta.exists = 1;
    strncpy(meta.hotel_name, tmp.hotel_name, sizeof(meta.hotel_name) - 1);
    meta.money = (int)tmp.money;
    meta.stars = tmp.stars;
    meta.day = tmp.day;
    meta.year = tmp.year;
    meta.month = tmp.month;
    meta.dom = tmp.dom;
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        if (tmp.buildings[i].active && g_building_defs[tmp.buildings[i].type].is_guest_room) meta.rooms++;
    }
    return meta;
}
