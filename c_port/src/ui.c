#include "ui.h"
#include "gfx.h"
#include "game.h"
#include <stdio.h>
#include <string.h>
#include <math.h>

static float g_mx = 0.0f, g_my = 0.0f;
static int   g_mdown = 0;
static int   g_hover_build_item = -1;
static int   g_hover_staff_role = -1;
static int   g_stat_tab = 0;  // 0=Budget, 1=Rooms, 2=Staff, 3=Graph
static int   g_chart_tab = 0; // 0=money, 1=guests, 2=rep

static int hit_rect(float mx, float my, float x, float y, float w, float h) {
    return mx >= x && mx <= x + w && my >= y && my <= y + h;
}

static int hit_button(enum ButtonId id, float bx, float by, float mx, float my) {
    const ButtonDef *d = &g_button_defs[id];
    return hit_rect(mx, my, bx + d->ox, by + d->oy, (float)d->w, (float)d->h);
}

static int hit_sprite(enum SpriteId id, float sx, float sy, float mx, float my) {
    const SpriteDef *d = &g_sprite_defs[id];
    return hit_rect(mx, my, sx + d->ox, sy + d->oy, (float)d->w, (float)d->h);
}

static void draw_btn_state(enum ButtonId id, float bx, float by, int enabled) {
    int hover = enabled && hit_button(id, bx, by, g_mx, g_my);
    int st = !enabled ? 0 : (hover ? (g_mdown ? 2 : 1) : 0);
    gfx_draw_button(id, st, bx, by, 1.0f, 1.0f, enabled ? 1.0f : 0.55f);
}

// 4-frame toggle/tool sprites: frame 0=normal, 1=hover, 2=down/active, 3=selected
static void draw_tool_spr(enum SpriteId id, float sx, float sy, int active) {
    int hover = hit_sprite(id, sx, sy, g_mx, g_my);
    int frame = active ? 2 : (hover ? (g_mdown ? 2 : 1) : 0);
    gfx_draw_sprite(id, frame, sx, sy, 1.0f, 1.0f, 1, 1, 1, 1);
}

static int draw_ui_pill_button(const char *label, float x, float y, float w, float h, int enabled,
                               float cr, float cg, float cb) {
    int hover = enabled && hit_rect(g_mx, g_my, x, y, w, h);
    float mul = !enabled ? 0.55f : (hover ? (g_mdown ? 0.85f : 1.15f) : 1.0f);
    gfx_fill_round_rect(x, y, w, h, 7.0f, 0.08f, 0.14f, 0.25f, 0.9f);
    gfx_fill_round_rect(x + 2, y + 2, w - 4, h - 4, 5.0f,
                        fminf(cr * mul, 1.0f), fminf(cg * mul, 1.0f), fminf(cb * mul, 1.0f), 1.0f);
    gfx_fill_round_rect(x + 4, y + 3, w - 8, (h - 6) * 0.42f, 4.0f, 1.0f, 1.0f, 1.0f, 0.22f);
    gfx_draw_text(label, x + w * 0.5f, y + (h - 15.0f) * 0.5f - 1.0f, 12.5f, "Arial", 1,
                  enabled ? 0xFFFFFFFFu : 0xCCCCCCFFu, 1, 0x0A1A30CCu);
    return hover;
}

// Item list per Build Category (exact 1:1 SWF order)
static int get_cat_items(BuildCategory cat, BuildingType out[6]) {
    switch (cat) {
    case CAT_ROOMS:    out[0] = BT_ROOM; out[1] = BT_ROOM_LUX; out[2] = BT_ROOM_LUX_PR; return 3;
    case CAT_SERVICE:  out[0] = BT_RECEPTION; out[1] = BT_LAUNDRY; out[2] = BT_INTERNET; return 3;
    case CAT_FOOD:     out[0] = BT_CAFE; out[1] = BT_ROOF_CAFE; out[2] = BT_RESTAURANT; return 3;
    case CAT_ELEVATOR: out[0] = BT_ELEVATOR; out[1] = BT_SERVICE_ELEVATOR; out[2] = BT_ELEVATOR10; return 3;
    case CAT_HEALTH:   out[0] = BT_GYM; out[1] = BT_BEAUTY; out[2] = BT_POOL; return 3;
    case CAT_ENT:      out[0] = BT_ARCADE; out[1] = BT_BOWLING; out[2] = BT_CINEMA; out[3] = BT_DISCO; return 4;
    default: return 0;
    }
}

static const float g_item_btn_y[4] = { 163.0f, 196.0f, 229.0f, 262.0f };
static const float g_item_btn_x = 362.0f;

static const enum ButtonId g_tab_btns[CAT_COUNT] = {
    BTN_BW_ROOMS, BTN_BW_SERVICE, BTN_BW_FOOD, BTN_BW_ELEV, BTN_BW_HEALTH, BTN_BW_ENT
};
static const float g_tab_x[CAT_COUNT] = { 167.05f, 167.0f, 167.0f, 167.0f, 167.0f, 167.0f };
static const float g_tab_y[CAT_COUNT] = { 152.05f, 188.05f, 224.0f, 260.0f, 296.0f, 332.0f };

// =========================================================================
// WORLD RENDERING
// =========================================================================
static void render_world(void) {
    // Crisp sky gradient (classic Flash sunny cyan -> light sky)
    gfx_fill_gradient_v(0.0f, 0.0f, STAGE_W, STAGE_H,
                        0.32f, 0.67f, 0.96f, 1.0f,
                        0.76f, 0.92f, 1.00f, 1.0f);

    // Parallax city/cloud/mountain background (matched 1:1 to Ruffle SWF step_24.png!)
    float bg_wy = 2663.0f;
    for (int i = 0; i < 3; i++) {
        float bx = 245.0f + i * 2000.0f;
        float wx = bx + (g_game.cam_x - 2580.0f) * 0.2f;
        gfx_draw_sprite_world(SPR_BACKGROUND, 0, wx, bg_wy, g_game.cam_x, g_game.cam_y,
                              g_game.zoom, 0, 1, 1, 1, 1);
    }

    // Ground grass/sidewalk (exact placement from LevelState_Level_xml.as)
    gfx_draw_sprite_world(SPR_GROUND, 0, 2499.0f, 2971.0f, g_game.cam_x, g_game.cam_y,
                          g_game.zoom, 0, 1, 1, 1, 1);

    // Subtle horizontal floor guide lines + right-side "floor 1..floor N" labels (1:1 step_24.png!)
    float lb = game_left_border_x();
    float rb = game_right_border_x();
    float sx_l = (lb - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
    float sx_r = (rb - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
    float sy_g = (GROUND_Y - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
    for (int fl = 1; fl <= 12; fl++) {
        float fy = (GROUND_Y - (float)fl * FLOOR_H - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
        if (fy < 36.0f || fy > 448.0f) continue;
        float lx = fminf(sx_r - 4.0f, STAGE_W - 6.0f);
        // Short soft right-edge fade line (matches user's OG screenshot!)
        gfx_draw_line_grad(lx - 130.0f, fy, lx, fy, 1.0f,
                           1.0f, 1.0f, 1.0f, 0.0f,
                           1.0f, 1.0f, 1.0f, 0.42f);
        char flbl[16];
        snprintf(flbl, sizeof(flbl), "floor %d", fl);
        gfx_draw_text(flbl, lx, fy + 2.0f, 10.0f, "Cooper Black", 0, 0xFFFFFFDDu, 2, 0x00000066u);
    }

    // White dashed vertical Borderline markers (1:1 step_24.png!)
    for (float dy = 38.0f; dy < sy_g - 6.0f; dy += 12.0f) {
        if (sx_l >= -4 && sx_l <= STAGE_W + 4)
            gfx_draw_line(sx_l, dy, sx_l, fminf(dy + 6.0f, sy_g), 2.5f, 1.0f, 1.0f, 1.0f, 0.85f);
        if (sx_r >= -4 && sx_r <= STAGE_W + 4)
            gfx_draw_line(sx_r, dy, sx_r, fminf(dy + 6.0f, sy_g), 2.5f, 1.0f, 1.0f, 1.0f, 0.85f);
    }
    if (sx_l >= 14 && sx_l <= STAGE_W - 14) {
        gfx_draw_text("Borderline", sx_l + 6.0f, sy_g - 24.0f, 10.0f, "Arial", 1, 0xFFFFFFCCu, 0, 0x00000066u);
    }

    // Expand lot buttons in world space on left/right of ground
    int exp_price = game_border_expand_price();
    char exp_lbl[32];
    snprintf(exp_lbl, sizeof(exp_lbl), "+Lot $%d", exp_price);
    if (lb > 240.0f) {
        draw_ui_pill_button(exp_lbl, sx_l - 88.0f, sy_g + 6.0f, 82.0f, 22.0f,
                            g_game.money >= exp_price, 0.18f, 0.62f, 0.25f);
    }
    if (rb < WORLD_W - 240.0f) {
        draw_ui_pill_button(exp_lbl, sx_r + 6.0f, sy_g + 6.0f, 82.0f, 22.0f,
                            g_game.money >= exp_price, 0.18f, 0.62f, 0.25f);
    }

    // Draw buildings (non-elevators first, then elevator shafts, then cabins)
    for (int pass = 0; pass < 2; pass++) {
        for (int i = 0; i < MAX_BUILDINGS; i++) {
            Building *b = &g_game.buildings[i];
            if (!b->active) continue;
            const BuildingDef *d = &g_building_defs[b->type];
            if ((pass == 0 && d->is_elevator) || (pass == 1 && !d->is_elevator)) continue;
            float wy = GROUND_Y - (float)b->floor * FLOOR_H;
            int anim_f = 0;
            enum SpriteId sid = d->is_elevator ? d->shaft_sprite : d->sprite;
            if (g_sprite_defs[sid].frames > 1) {
                anim_f = (int)(g_game.anim_clock * 12.0f) % g_sprite_defs[sid].frames;
            }
            gfx_draw_sprite_world(sid, anim_f, b->x, wy, g_game.cam_x, g_game.cam_y,
                                  g_game.zoom, 0, 1.0f, 1.0f, 1.0f, 1.0f);

            // Exact 1:1 LaundryGraphic.as:233: only spin drum k when a guest is actively using machine k!
            if (b->type == BT_LAUNDRY && !b->broken) {
                int busy[4] = { 0, 0, 0, 0 };
                for (int pi = 0; pi < MAX_PEOPLE; pi++) {
                    const Person *gp = &g_game.people[pi];
                    if (gp->active && gp->state == PS_IN_SERVICE && gp->target_building == b->id) {
                        int slot = (gp->id < 0 ? -gp->id : gp->id) % 4;
                        busy[slot] = 1;
                    }
                }
                for (int k = 0; k < 4; k++) {
                    if (!busy[k]) continue;
                    enum SpriteId bsid = (k & 1) ? SPR_BARABAN_2 : SPR_BARABAN_1;
                    int bf = ((int)(g_game.anim_clock * 30.0f) + b->id * 3 + k * 5) % 20;
                    gfx_draw_sprite_world(bsid, bf, b->x + 88.0f + (float)k * 40.0f, wy - 35.0f,
                                          g_game.cam_x, g_game.cam_y, g_game.zoom, 0, 1, 1, 1, 1);
                }
            }

            // Exact 1:1 RoomGraphic.as:81-85 progressive dirt_1..dirt_9 sprites!
            if (d->is_guest_room) {
                float pen = (80.0f - b->cleanness) * 3.0f;
                if (pen < 0.0f) pen = 0.0f;
                if (pen > 200.0f) pen = 200.0f;
                int dirt_lvl = (int)ceilf(pen * 9.0f / 200.0f);
                if (dirt_lvl > 0) {
                    int tier = (b->type == BT_ROOM_LUX_PR) ? 2 : (b->type == BT_ROOM_LUX) ? 1 : 0;
                    gfx_draw_room_dirt(tier, dirt_lvl, b->x, wy, g_game.cam_x, g_game.cam_y, g_game.zoom);
                }
            }

            // Destroy mode highlight
            if (g_game.mode == MODE_DESTROY && g_game.open_win == WIN_NONE &&
                g_game.hover_wx >= b->x && g_game.hover_wx <= b->x + b->w &&
                g_game.hover_floor == b->floor) {
                float rx = (b->x - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
                float ry = (wy - FLOOR_H - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
                gfx_fill_rect(rx, ry, b->w * g_game.zoom, FLOOR_H * g_game.zoom, 1.0f, 0.1f, 0.1f, 0.35f);
                gfx_stroke_rect(rx, ry, b->w * g_game.zoom, FLOOR_H * g_game.zoom, 2.0f, 1.0f, 0.2f, 0.2f, 0.95f);
            }

            // Green occupied door hanger badge (exact 1:1 SWF coordinates; hidden while door is open!)
            if (d->is_guest_room && b->occupied_by != -1) {
                int door_busy = 0;
                for (int pi = 0; pi < MAX_PEOPLE; pi++) {
                    if (g_game.people[pi].active && g_game.people[pi].entering_room == b->id) {
                        door_busy = 1;
                        break;
                    }
                }
                if (!door_busy) {
                    enum ExtraTex badge = (b->type == BT_ROOM_LUX_PR) ? TEX_DOOR_GREEN_PRLUX :
                                          (b->type == BT_ROOM_LUX)    ? TEX_DOOR_GREEN_LUX :
                                                                        TEX_DOOR_GREEN_SINGLE;
                    float bg_ox = (b->type == BT_ROOM_LUX_PR) ? 226.70f : (b->type == BT_ROOM_LUX) ? 104.50f : 31.20f;
                    float bg_oy = (b->type == BT_ROOM_LUX) ? -23.50f : -23.25f;
                    float bx = (b->x + bg_ox - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
                    float by = (wy + bg_oy - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
                    gfx_draw_extra(badge, bx, by, 8.0f * g_game.zoom, 11.0f * g_game.zoom, 1.0f);
                }
            }

            // Broken wrench badge
            if (b->broken) {
                gfx_draw_text_world("BROKEN!", b->x + b->w * 0.5f, wy - FLOOR_H + 8.0f,
                                    g_game.cam_x, g_game.cam_y, g_game.zoom, 11.0f,
                                    0xFF3333FFu, 0x000000DDu);
            }
        }
    }

    // Draw elevator cabins (aligned precisely inside the black shaft bay!) + visible riding passengers!
    for (int i = 0; i < MAX_BUILDINGS; i++) {
        Building *el = &g_game.buildings[i];
        if (!el->active || !g_building_defs[el->type].is_elevator || !el->is_elev_master) continue;
        const BuildingDef *d = &g_building_defs[el->type];
        float wy = GROUND_Y - el->cabin_floor * FLOOR_H;
        float cabin_ox = (el->type == BT_ELEVATOR10) ? 58.0f : 79.0f;
        float cabin_w  = (el->type == BT_ELEVATOR10) ? 62.0f : 42.0f;
        gfx_draw_sprite_world(d->sprite, 0, el->x + cabin_ox, wy, g_game.cam_x, g_game.cam_y,
                              g_game.zoom, 0, 1, 1, 1, 1);
        /* Draw passengers riding inside the elevator cabin */
        int rider_slot = 0;
        for (int j = 0; j < MAX_PEOPLE; j++) {
            Person *p = &g_game.people[j];
            if (!p->active || p->state != PS_RIDE_ELEVATOR || p->elev_id != el->id) continue;
            float inner = cabin_w - 20.0f;
            int cap = d->elev_capacity > 1 ? d->elev_capacity : 1;
            float off = (inner > 4.0f) ? (10.0f + inner * (float)(rider_slot % cap) / (float)cap) : cabin_w * 0.5f;
            float rx = el->x + cabin_ox + off;
            float ry = wy + PERSON_FLOOR_DY;
            float sx = (rx - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
            float sy = (ry - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
            CharLook look = { p->hair, p->torso, p->head, p->leg, p->bag, p->has_bag };
            gfx_draw_char_rig(2, 0, &look, sx, sy, g_game.zoom, !p->facing_right, 1.0f);
            if (g_game.selected_person == p->id && g_game.open_win == WIN_NONE) {
                float bw = 24.0f * g_game.zoom, bh = 42.0f * g_game.zoom;
                gfx_fill_rect(sx - bw * 0.5f, sy - bh + 2.0f, bw, bh, 0.15f, 0.90f, 0.20f, 0.30f);
                gfx_stroke_rect(sx - bw * 0.5f, sy - bh + 2.0f, bw, bh, 1.5f, 0.10f, 0.92f, 0.15f, 0.95f);
            }
            rider_slot++;
        }
    }

    // Draw people (guests + staff) using 1:1 modular SWF character rig!
    // Exact 1:1 PersonGraphic.as:614-683: when entering/exiting a room, draw:
    //   1. Doorway_* behind person
    //   2. Person walking through doorway
    //   3. Perspective open Door_* IN FRONT of person!
    for (int i = 0; i < MAX_PEOPLE; i++) {
        Person *p = &g_game.people[i];
        if (!p->active || p->state == PS_RIDE_ELEVATOR || p->state == PS_IN_ROOM) continue;
        float wy = GROUND_Y - (float)p->floor * FLOOR_H + PERSON_FLOOR_DY;
        float sx = (p->x - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
        float sy = (wy - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
        if (sx < -40 || sx > STAGE_W + 40 || sy < -60 || sy > STAGE_H + 40) continue;

        Building *er = (p->entering_room > 0) ? game_get_building_by_id(p->entering_room) : NULL;
        float rwy = er ? (GROUND_Y - (float)er->floor * FLOOR_H) : 0.0f;
        // Selection / hover box around person in MODE_SELECT (drawn after person)
        if (er) {
            enum ExtraTex dw_tex = (er->type == BT_ROOM_LUX_PR) ? TEX_DOORWAY_PRLUX :
                                   (er->type == BT_ROOM_LUX)    ? TEX_DOORWAY_LUX :
                                                                  TEX_DOORWAY_SINGLE;
            float dw_ox = (er->type == BT_ROOM_LUX_PR) ? 211.40f : (er->type == BT_ROOM_LUX) ? 99.50f : 26.25f;
            float dw_oy = (er->type == BT_ROOM_LUX_PR) ? -43.40f : (er->type == BT_ROOM_LUX) ? -46.85f : -46.60f;
            Texture *dwt = gfx_get_extra_tex(dw_tex);
            if (dwt) {
                float dx = (er->x + dw_ox - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
                float dy = (rwy + dw_oy - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
                gfx_draw_tex(dwt, dx, dy, (float)dwt->w * g_game.zoom, (float)dwt->h * g_game.zoom, 0, 1, 1, 1, 1);
            }
        }

        if (p->anim == SPR_ANIM_WALK || p->anim == SPR_ANIM_MAID || p->anim == SPR_ANIM_IDLE) {
            CharLook look = { p->hair, p->torso, p->head, p->leg, p->bag, p->has_bag };
            int rig = (p->anim == SPR_ANIM_MAID) ? 1 : (p->anim == SPR_ANIM_IDLE ? 2 : 0);
            int rf = (int)(p->anim_time * 18.0f);
            gfx_draw_char_rig(rig, rf, &look, sx, sy, g_game.zoom, !p->facing_right, 1.0f);
        } else {
            int fcnt = g_sprite_defs[p->anim].frames;
            int frame = fcnt > 1 ? ((int)(p->anim_time * 14.0f) % fcnt) : 0;
            gfx_draw_sprite_world(p->anim, frame, p->x, wy, g_game.cam_x, g_game.cam_y,
                                  g_game.zoom, !p->facing_right, p->r, p->g, p->b, 1.0f);
        }

        // Green translucent selection highlight ONLY when selected (no hover highlight without clicking!)
        if (g_game.selected_person == p->id && g_game.open_win == WIN_NONE) {
            float bw = 26.0f * g_game.zoom, bh = 44.0f * g_game.zoom;
            gfx_fill_rect(sx - bw * 0.5f, sy - bh + 2.0f, bw, bh, 0.15f, 0.90f, 0.20f, 0.32f);
            gfx_stroke_rect(sx - bw * 0.5f, sy - bh + 2.0f, bw, bh, 1.5f, 0.10f, 0.92f, 0.15f, 0.95f);
        }

        // Red "FIRED" badge above fired employees walking out (1:1 PersonGraphic.as:644)
        if (p->fired) {
            gfx_draw_text_world("FIRED", p->x, wy - 44.0f, g_game.cam_x, g_game.cam_y,
                                g_game.zoom, 9.5f, 0xFF3333FFu, 0x000000DDu);
        }

        if (er) {
            enum ExtraTex dr_tex = (er->type == BT_ROOM_LUX_PR) ? TEX_DOOR_PRLUX :
                                   (er->type == BT_ROOM_LUX)    ? TEX_DOOR_LUX :
                                                                  TEX_DOOR_SINGLE;
            float dr_ox = (er->type == BT_ROOM_LUX_PR) ? 233.65f : (er->type == BT_ROOM_LUX) ? 106.75f : 34.40f;
            float dr_oy = (er->type == BT_ROOM_LUX_PR) ? -45.85f : (er->type == BT_ROOM_LUX) ? -45.65f : -45.35f;
            Texture *drt = gfx_get_extra_tex(dr_tex);
            if (drt) {
                float dx = (er->x + dr_ox - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
                float dy = (rwy + dr_oy - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
                gfx_draw_tex(drt, dx, dy, (float)drt->w * g_game.zoom, (float)drt->h * g_game.zoom, 0, 1, 1, 1, 1);
            }
        }
    }

    // Selected building green highlight drawn ON TOP of room & guests (1:1 OG screenshot!)
    if (g_game.selected_building > 0 && g_game.open_win == WIN_NONE && g_game.mode == MODE_SELECT) {
        Building *sb = game_get_building_by_id(g_game.selected_building);
        if (sb && sb->active) {
            float wy = GROUND_Y - (float)sb->floor * FLOOR_H;
            float rx = (sb->x - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
            float ry = (wy - FLOOR_H - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
            gfx_fill_rect(rx, ry, sb->w * g_game.zoom, FLOOR_H * g_game.zoom, 0.12f, 0.90f, 0.12f, 0.28f);
            gfx_stroke_rect(rx, ry, sb->w * g_game.zoom, FLOOR_H * g_game.zoom, 2.5f, 0.08f, 0.96f, 0.05f, 1.0f);
        }
    }

    // 1:1 HireMode.as staff placement ghost (upright PersonWalk for ALL roles, NO vacuum!)
    if (g_game.mode == MODE_HIRE && g_game.open_win == WIN_NONE &&
        g_my > 36.0f && g_my < 448.0f && g_game.hover_floor >= 0) {
        int ok = game_can_place_staff(g_game.hover_wx, g_game.hover_floor);
        float wy = GROUND_Y - (float)g_game.hover_floor * FLOOR_H + PERSON_FLOOR_DY;
        float sx = (g_game.hover_wx - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
        float sy = (wy - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
        CharLook look = { g_game.hire_hair, g_game.hire_torso, g_game.hire_head, g_game.hire_leg, g_game.hire_bag, 0 };
        gfx_draw_char_rig_tint(2, 0, &look, sx, sy, g_game.zoom, 0,
                               1.0f, ok ? 1.0f : 0.30f, ok ? 1.0f : 0.30f, 0.55f);
        char hmsg[80];
        snprintf(hmsg, sizeof(hmsg), "Click a floor to place %s ($%d/mo)  •  Esc to cancel",
                 g_staff_defs[g_game.hire_role].name, g_staff_defs[g_game.hire_role].wage);
        gfx_draw_text(hmsg, 350.0f, 424.0f, 11.5f, "Arial", 1, 0xFFEE66FFu, 1, 0x000000CCu);
    }

    // Ghost placement preview in MODE_BUILD (exact 1:1 BuildMode.as ColorTransform!)
    // Valid:   (1, 1, 1, 0.5)       Invalid: (1, 0.549, 0, 0.5)
    if (g_game.mode == MODE_BUILD && g_game.has_build_type && g_game.open_win == WIN_NONE &&
        g_my > 36.0f && g_my < 448.0f && g_game.hover_floor >= 0) {
        const BuildingDef *d = &g_building_defs[g_game.build_type];
        enum SpriteId sid = d->is_elevator ? d->shaft_sprite : d->sprite;
        float wy = GROUND_Y - (float)g_game.hover_floor * FLOOR_H;
        int ok = game_can_place(g_game.build_type, g_game.hover_snap_x, g_game.hover_floor);
        gfx_draw_sprite_world(sid, 0, g_game.hover_snap_x, wy, g_game.cam_x, g_game.cam_y,
                              g_game.zoom, 0, 1.0f, ok ? 1.0f : 0.549f, ok ? 1.0f : 0.0f, 0.5f);
    }

    // Floating money popups
    for (int i = 0; i < MAX_POPUPS; i++) {
        FloatPopup *fp = &g_game.popups[i];
        if (!fp->active) continue;
        unsigned int a = (unsigned int)fminf(fp->life * 255.0f, 255.0f);
        unsigned int col = (fp->color & 0xFFFFFF00u) | a;
        gfx_draw_text_world(fp->text, fp->x, fp->y, g_game.cam_x, g_game.cam_y,
                            g_game.zoom, 13.0f, col, 0x00000000u | a);
    }
}

// =========================================================================
// MAIN MENU (1:1 SWF coordinates!)
// =========================================================================
static void render_sound_prompt(void) {
    // 1:1 Preloader screen from Ruffle step_4.png!
    gfx_fill_gradient_v(0.0f, 0.0f, STAGE_W, STAGE_H,
                        0.32f, 0.72f, 0.99f, 1.0f,
                        0.24f, 0.51f, 0.70f, 1.0f);
    gfx_draw_extra(TEX_LOGO, 110.9f, 52.0f, 480.0f, 108.0f, 1.0f);
    gfx_draw_extra(TEX_BW_PANEL, 204.0f, 226.0f, 292.0f, 142.0f, 1.0f);
    gfx_draw_text("Play Game !", 350.0f, 236.0f, 20.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

    // Left: With Sound square button
    int h_on = hit_rect(g_mx, g_my, 244.0f, 274.0f, 72.0f, 68.0f);
    gfx_fill_round_rect(244.0f, 274.0f, 72.0f, 68.0f, 9.0f, 0.08f, 0.22f, 0.40f, 0.95f);
    gfx_fill_round_rect(246.0f, 276.0f, 68.0f, 64.0f, 7.0f, h_on ? 0.35f : 0.22f, h_on ? 0.70f : 0.55f, h_on ? 0.92f : 0.76f, 1.0f);
    gfx_fill_round_rect(248.0f, 278.0f, 64.0f, 24.0f, 5.0f, 1.0f, 1.0f, 1.0f, 0.25f);
    gfx_draw_button(BTN_SOUND_ON, 0, 266.0f, 286.0f, 1.15f, 1.15f, 1.0f);
    gfx_draw_text("With Sound", 280.0f, 322.0f, 9.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);

    // Right: Muted square button
    int h_off = hit_rect(g_mx, g_my, 384.0f, 274.0f, 72.0f, 68.0f);
    gfx_fill_round_rect(384.0f, 274.0f, 72.0f, 68.0f, 9.0f, 0.08f, 0.22f, 0.40f, 0.95f);
    gfx_fill_round_rect(386.0f, 276.0f, 68.0f, 64.0f, 7.0f, h_off ? 0.35f : 0.22f, h_off ? 0.70f : 0.55f, h_off ? 0.92f : 0.76f, 1.0f);
    gfx_fill_round_rect(388.0f, 278.0f, 64.0f, 24.0f, 5.0f, 1.0f, 1.0f, 1.0f, 0.25f);
    gfx_draw_button(BTN_SOUND_OFF, 0, 406.0f, 286.0f, 1.15f, 1.15f, 1.0f);
    gfx_draw_text("Muted", 420.0f, 322.0f, 9.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
}

static void render_main_menu(void) {
    gfx_draw_sprite(SPR_MAIN_MENU_BACK, 0, 0.0f, 0.0f, 1.0f, 1.0f, 1, 1, 1, 1);

    // 1:1 MainMenuState.as + MainMenuGuestBehaviour.as animated guest parade (scale 1.6, depth-sorted!)
    int order[MAX_MENU_GUESTS];
    int cnt = 0;
    for (int i = 0; i < MAX_MENU_GUESTS; i++) {
        if (g_game.menu_guests[i].active) order[cnt++] = i;
    }
    for (int i = 1; i < cnt; i++) {
        int key = order[i], j = i - 1;
        while (j >= 0 && g_game.menu_guests[order[j]].layer > g_game.menu_guests[key].layer) {
            order[j + 1] = order[j];
            j--;
        }
        order[j + 1] = key;
    }
    for (int k = 0; k < cnt; k++) {
        const MenuGuest *mg = &g_game.menu_guests[order[k]];
        CharLook look = { mg->hair, mg->torso, mg->head, mg->leg, mg->bag, 1 };
        int frame = (int)(mg->anim_time * 18.0f);
        gfx_draw_char_rig(0, frame, &look, mg->x, mg->y, 1.6f, !mg->going_right, 1.0f);
    }

    // Original Theme Hotel logo + 5 stars (rasterized from shape 7.svg)
    gfx_draw_extra(TEX_LOGO, 110.9f, 23.0f, 480.0f, 108.0f, 1.0f);
    // Glossy blue/yellow panel behind buttons (DefineSprite_517)
    gfx_draw_sprite(SPR_MENU_BOX, 0, 0.0f, 15.0f, 1.0f, 1.0f, 1, 1, 1, 1);
    // Blank original button pills + crisp centered Cooper Black text (zero overflow!)
    const struct { const char *label; float y; } mm_btns[4] = {
        { "Play",       197.0f },
        { "Load Game",  242.0f },
        { "More Games", 287.0f },
        { "Credits",    332.0f },
    };
    for (int i = 0; i < 4; i++) {
        float bx = 262.0f - 11.0f, by = mm_btns[i].y - 26.0f;
        int hov = hit_rect(g_mx, g_my, bx, by, 195.0f, 39.0f);
        gfx_draw_extra(hov ? TEX_MM_BTN_OVER : TEX_MM_BTN_UP, bx, by, 195.0f, 39.0f, 1.0f);
        gfx_draw_text(mm_btns[i].label, bx + 97.5f, by + 6.0f, 18.0f, "Cooper Black", 0,
                      hov ? 0x2A3644FFu : 0xFFFFFFFFu, 1, hov ? 0x00000000u : 0x0A244488u);
    }
    // Original copyright inside bottom of blue box
    gfx_draw_text("\xC2\xA9 2011 Toffee Games. All rights reserved.", 350.0f, 360.0f, 9.5f, "Arial", 1,
                  0xFFFFFFFFu, 1, 0x0B2B66AAu);
    // Audio toggles
    draw_btn_state(app_get_sound_enabled() ? BTN_SOUND_ON : BTN_SOUND_OFF, 3.0f, 3.0f, 1);
    draw_btn_state(app_get_music_enabled() ? BTN_MUSIC_ON : BTN_MUSIC_OFF, 30.0f, 3.0f, 1);
}

// =========================================================================
// IN-GAME HUD (1:1 SWF coordinates!)
// =========================================================================
static void render_hud(void) {
    // Clean unbaked rasterized SWF vector chrome
    gfx_draw_extra(TEX_GUI_BOTTOM, -1.5f, 448.5f, 703.0f, 53.0f, 1.0f);
    gfx_draw_extra(TEX_GUI_TOP, 3.9f, -1.7f, 573.0f, 499.0f, 1.0f);
    gfx_draw_extra(TEX_GUI_GUEST, 145.0f, 456.0f, 16.0f, 16.0f, 1.0f);

    // Reputation progress bar (1:1 orange->yellow->green gradient from Ruffle step_24.png!)
    float rep_frac = g_game.reputation / 1000.0f;
    if (rep_frac < 0.0f) rep_frac = 0.0f;
    if (rep_frac > 1.0f) rep_frac = 1.0f;
    gfx_fill_rect(26.0f, 480.0f, 90.0f, 14.0f, 0.14f, 0.24f, 0.38f, 0.92f);
    if (rep_frac > 0.01f) {
        float bw = 90.0f * rep_frac;
        gfx_push_clip(26.0f, 480.0f, bw, 14.0f);
        gfx_fill_gradient_h(26.0f, 480.0f, 90.0f, 14.0f,
                            0.95f, 0.55f, 0.10f, 1.0f,
                            0.27f, 0.76f, 0.14f, 1.0f);
        gfx_pop_clip();
    }
    gfx_draw_extra(TEX_GUI_REPFRAME, 25.5f, 479.5f, 91.0f, 15.0f, 1.0f);

    // Hotel name + stars + next-star progress bar
    gfx_draw_text(g_game.hotel_name, 305.0f, 8.0f, 17.0f, "Cooper Black", 0,
                  0xFFD822FFu, 1, 0x0B2B66FFu);
    gfx_draw_sprite(SPR_GUI_STARS, g_game.stars, 446.0f, 15.0f, 1.0f, 1.0f, 1, 1, 1, 1);
    if (g_game.stars < 5) {
        float sp = g_game.time_star_criteria_met / (float)DAYS_TO_STARS;
        gfx_fill_rect(443.0f, 27.0f, 66.0f * fminf(sp, 1.0f), 4.0f, 1.0f, 0.85f, 0.1f, 1.0f);
    }

    // Dynamic numbers
    char buf[64];
    snprintf(buf, sizeof(buf), "$%.0f", g_game.money);
    gfx_draw_text(buf, 68.0f, 456.0f, 12.5f, "Arial", 1,
                  g_game.money >= 0 ? 0xFFFFFFFFu : 0xFF6666FFu, 1, 0x00000088u);

    snprintf(buf, sizeof(buf), "%.0f", g_game.reputation);
    gfx_draw_text(buf, 71.0f, 480.5f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x000000AAu);

    snprintf(buf, sizeof(buf), "%d/%d", game_guest_count(), game_total_guest_rooms());
    gfx_draw_text(buf, 208.0f, 456.0f, 12.0f, "Arial", 1, 0xFFFFFFFFu, 1, 0x00000088u);

    game_format_date(buf, sizeof(buf));
    gfx_draw_text(buf, 208.0f, 480.0f, 11.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x00000088u);

    // Top-left buttons
    draw_btn_state(BTN_GUI_MENU, 3.0f, 3.0f, 1);
    draw_btn_state(BTN_GUI_SAVE, 30.0f, 3.0f, 1);
    draw_btn_state(app_get_sound_enabled() ? BTN_SOUND_ON : BTN_SOUND_OFF, 57.0f, 3.0f, 1);
    draw_btn_state(app_get_music_enabled() ? BTN_MUSIC_ON : BTN_MUSIC_OFF, 84.0f, 3.0f, 1);
    draw_btn_state(BTN_GUI_ADDMONEY, 112.0f, 453.0f, 1);

    // Center toolbar buttons
    draw_tool_spr(SPR_GUI_CURSOR,    265.0f, 455.0f, g_game.mode == MODE_SELECT && g_game.open_win == WIN_NONE);
    draw_tool_spr(SPR_GUI_BUILD,     313.0f, 455.0f, g_game.open_win == WIN_BUILD || g_game.mode == MODE_BUILD);
    draw_tool_spr(SPR_GUI_STAFF,     361.0f, 455.0f, g_game.open_win == WIN_STAFF);
    draw_tool_spr(SPR_GUI_STAT,      409.0f, 455.0f, g_game.open_win == WIN_COMMENTS);
    draw_tool_spr(SPR_GUI_STATHOTEL, 457.0f, 455.0f, g_game.open_win == WIN_STAT);
    draw_tool_spr(SPR_GUI_DEL,       505.0f, 455.0f, g_game.mode == MODE_DESTROY);

    // Zoom & speed buttons
    draw_tool_spr(SPR_GUI_ZOOM05, 573.0f, 473.0f, fabsf(g_game.zoom - 0.5f) < 0.05f);
    draw_tool_spr(SPR_GUI_ZOOM1,  613.0f, 473.0f, fabsf(g_game.zoom - 1.0f) < 0.05f);
    draw_tool_spr(SPR_GUI_ZOOM2,  653.0f, 473.0f, fabsf(g_game.zoom - 1.5f) < 0.05f);

    draw_tool_spr(SPR_GUI_PAUSE, 569.0f, 497.0f, g_game.speed == 0);
    draw_tool_spr(SPR_GUI_TIME1, 599.0f, 497.0f, g_game.speed == 1);
    draw_tool_spr(SPR_GUI_TIME2, 629.0f, 497.0f, g_game.speed == 2);
    draw_tool_spr(SPR_GUI_TIME4, 659.0f, 497.0f, g_game.speed == 4);

    if (g_game.autosave_flash > 0.0f) {
        gfx_draw_sprite(SPR_GUI_AUTOSAVE, 0, -1.0f, 28.9f, 1, 1, 1, 1, 1,
                        fminf(g_game.autosave_flash, 1.0f));
    }
    if (g_game.toast_timer > 0.0f) {
        gfx_draw_text(g_game.toast, 350.0f, 424.0f, 13.0f, "Arial", 1,
                      0xFFEE55FFu, 1, 0x000000CCu);
    }

    // 1:1 cream hover tooltip above toolbar / top / loan buttons (matched to Ruffle!)
    const char *tip = NULL;
    float tx = g_mx, ty = 442.0f;
    if (hit_button(BTN_GUI_MENU, 3.0f, 3.0f, g_mx, g_my)) { tip = "Back to main menu"; tx = 70.0f; ty = 62.0f; }
    else if (hit_button(BTN_GUI_SAVE, 30.0f, 3.0f, g_mx, g_my)) { tip = "Save game"; tx = 60.0f; ty = 62.0f; }
    else if (hit_button(BTN_GUI_ADDMONEY, 112.0f, 453.0f, g_mx, g_my)) { tip = "Loan - Click to borrow"; tx = 132.0f; }
    else if (hit_sprite(SPR_GUI_CURSOR, 265.0f, 455.0f, g_mx, g_my)) { tip = "Select objects"; tx = 285.0f; }
    else if (hit_sprite(SPR_GUI_BUILD, 313.0f, 455.0f, g_mx, g_my)) { tip = "Build new rooms, services or elevators"; tx = 335.0f; }
    else if (hit_sprite(SPR_GUI_STAFF, 361.0f, 455.0f, g_mx, g_my)) { tip = "Hire staff"; tx = 383.0f; }
    else if (hit_sprite(SPR_GUI_STAT, 409.0f, 455.0f, g_mx, g_my)) { tip = "Guest reviews"; tx = 431.0f; }
    else if (hit_sprite(SPR_GUI_STATHOTEL, 457.0f, 455.0f, g_mx, g_my)) { tip = "Hotel statistic"; tx = 479.0f; }
    else if (hit_sprite(SPR_GUI_DEL, 505.0f, 455.0f, g_mx, g_my)) { tip = "Destroy rooms"; tx = 527.0f; }
    else if (hit_sprite(SPR_GUI_ZOOM05, 573.0f, 473.0f, g_mx, g_my)) { tip = "Zoom 50%"; tx = 593.0f; }
    else if (hit_sprite(SPR_GUI_ZOOM1, 613.0f, 473.0f, g_mx, g_my)) { tip = "Zoom 100%"; tx = 633.0f; }
    else if (hit_sprite(SPR_GUI_ZOOM2, 653.0f, 473.0f, g_mx, g_my)) { tip = "Zoom 150%"; tx = 665.0f; }
    else if (hit_sprite(SPR_GUI_PAUSE, 569.0f, 497.0f, g_mx, g_my)) { tip = "Pause game"; tx = 582.0f; }
    else if (hit_sprite(SPR_GUI_TIME1, 599.0f, 497.0f, g_mx, g_my)) { tip = "Normal speed (1x)"; tx = 612.0f; }
    else if (hit_sprite(SPR_GUI_TIME2, 629.0f, 497.0f, g_mx, g_my)) { tip = "Fast speed (2x)"; tx = 642.0f; }
    else if (hit_sprite(SPR_GUI_TIME4, 659.0f, 497.0f, g_mx, g_my)) { tip = "Very fast speed (4x)"; tx = 656.0f; }
    if (tip && g_game.open_win == WIN_NONE) {
        float tw = fmaxf(88.0f, (float)strlen(tip) * 5.8f + 16.0f);
        if (tx - tw * 0.5f < 4.0f) tx = tw * 0.5f + 4.0f;
        if (tx + tw * 0.5f > STAGE_W - 4.0f) tx = STAGE_W - tw * 0.5f - 4.0f;
        gfx_fill_round_rect(tx - tw * 0.5f - 1, ty - 25, tw + 2, 24, 6.0f, 0.1f, 0.1f, 0.1f, 0.9f);
        gfx_fill_round_rect(tx - tw * 0.5f, ty - 24, tw, 22, 5.0f, 0.99f, 0.96f, 0.78f, 1.0f);
        gfx_draw_text(tip, tx, ty - 19, 10.0f, "Arial", 1, 0x111111FFu, 1, 0);
    }
}

// =========================================================================
// MODAL WINDOWS
// =========================================================================
static void draw_modal_frame(const char *title, float x, float y, float w, float h) {
    gfx_fill_rect(0, 0, STAGE_W, STAGE_H, 0.0f, 0.0f, 0.0f, 0.35f);
    gfx_fill_round_rect(x - 3, y - 3, w + 6, h + 6, 14.0f, 0.05f, 0.14f, 0.28f, 0.96f);
    gfx_draw_extra(TEX_BW_PANEL, x, y, w, h, 1.0f);
    gfx_draw_text(title, x + w * 0.5f, y + 10.0f, 21.0f, "Cooper Black", 0,
                  0xFFFFFFFFu, 1, 0x0B2B55CCu);
    draw_btn_state(BTN_CLOSE_X, x + w - 22.0f, y + 31.0f, 1);
}

static void render_build_window(void) {
    gfx_fill_rect(0, 0, STAGE_W, STAGE_H, 0.0f, 0.0f, 0.0f, 0.32f);
    gfx_draw_extra(TEX_BW_PANEL, 145.0f, 78.0f, 410.0f, 324.0f, 1.0f);
    gfx_draw_extra(TEX_BW_HAMMER, 157.0f, 87.0f, 32.0f, 32.0f, 1.0f);
    gfx_draw_text("Build", 350.0f, 86.0f, 24.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

    // Category tabs
    for (int c = 0; c < CAT_COUNT; c++) {
        int st = (g_game.build_cat_selected && (int)g_game.build_cat == c) ? 2 :
                 (hit_button(g_tab_btns[c], g_tab_x[c], g_tab_y[c], g_mx, g_my) ? 1 : 0);
        gfx_draw_button(g_tab_btns[c], st, g_tab_x[c], g_tab_y[c], 1, 1, 1);
    }

    // 1:1 initial state from Ruffle final_step_26.png: show prompt until a category is clicked!
    if (!g_game.build_cat_selected) {
        gfx_draw_text("Choose build category", 404.0f, 224.0f, 16.5f, "Cooper Black", 0,
                      0xFFFFFFFFu, 1, 0x0A2444CCu);
        draw_btn_state(BTN_CLOSE_X, 533.0f, 109.0f, 1);
        return;
    }

    // Dark navy inner well (clean rounded corners, subtle border)
    gfx_fill_round_rect(267.0f, 127.0f, 276.0f, 262.0f, 11.0f, 0.85f, 0.92f, 1.0f, 0.85f);
    gfx_fill_round_rect(268.5f, 128.5f, 273.0f, 259.0f, 10.0f, 0.07f, 0.12f, 0.20f, 1.0f);

    // Yellow description card (clean rounded border)
    gfx_fill_round_rect(275.0f, 285.0f, 260.0f, 96.0f, 9.0f, 0.15f, 0.18f, 0.25f, 0.85f);
    gfx_fill_round_rect(276.5f, 286.5f, 257.0f, 93.0f, 8.0f, 0.99f, 0.98f, 0.78f, 1.0f);

    // Category items (1:1 step_54.png: unlocked blue/yellow pill, locked pale-blue + orange padlock!)
    BuildingType items[6];
    int n = get_cat_items(g_game.build_cat, items);
    g_hover_build_item = -1;
    for (int i = 0; i < n; i++) {
        const BuildingDef *d = &g_building_defs[items[i]];
        int unlocked = g_game.stars >= d->star_req;
        float bx = g_item_btn_x, by = g_item_btn_y[i];
        if (!unlocked) {
            gfx_draw_extra(TEX_ICON_LOCK, bx - 31.0f, by - 25.0f, 150.0f, 31.0f, 1.0f);
            if (hit_rect(g_mx, g_my, bx - 31.0f, by - 25.0f, 150.0f, 31.0f)) {
                g_hover_build_item = (int)items[i];
            }
        } else {
            int hov = hit_button(d->bw_btn, bx, by, g_mx, g_my);
            if (hov) g_hover_build_item = (int)items[i];
            gfx_draw_button(d->bw_btn, hov ? (g_mdown ? 2 : 1) : 0, bx, by, 1, 1, 1.0f);
        }
    }

    // Yellow description card: prompt when nothing hovered, exact Build Cost / Keep expense card when hovering!
    if (g_hover_build_item < 0) {
        gfx_draw_text("Choose a room to build", 406.0f, 326.0f, 12.5f, "Arial", 1, 0x112233FFu, 1, 0);
    } else {
        BuildingType show_t = (BuildingType)g_hover_build_item;
        const BuildingDef *sd = &g_building_defs[show_t];
        if (g_game.stars < sd->star_req) {
            char lmsg[64];
            snprintf(lmsg, sizeof(lmsg), "Requires %d Star%s to unlock", sd->star_req, sd->star_req == 1 ? "" : "s");
            gfx_draw_text(lmsg, 406.0f, 326.0f, 12.0f, "Arial", 1, 0xB84400FFu, 1, 0);
        } else {
            enum SpriteId psid = sd->is_elevator ? sd->shaft_sprite : sd->sprite;
            Texture *ptex = gfx_get_sprite_tex(psid, 0);
            if (ptex) {
                gfx_fill_rect(282.0f, 294.0f, 120.0f, 52.0f, 0.14f, 0.18f, 0.25f, 1.0f);
                gfx_stroke_rect(282.0f, 294.0f, 120.0f, 52.0f, 1.5f, 0.15f, 0.25f, 0.40f, 1.0f);
                float sc = fminf(114.0f / (float)ptex->w, 46.0f / (float)ptex->h);
                float pw = (float)ptex->w * sc, ph = (float)ptex->h * sc;
                gfx_draw_tex(ptex, 282.0f + (120.0f - pw) * 0.5f, 294.0f + (52.0f - ph) * 0.5f, pw, ph, 0, 1, 1, 1, 1);
            }
            char buf[48];
            snprintf(buf, sizeof(buf), "Build Cost: $%d", sd->build_cost);
            gfx_draw_text(buf, 410.0f, 298.0f, 11.5f, "Arial", 1, 0xB80000FFu, 0, 0);
            snprintf(buf, sizeof(buf), "Keep expense: $%d", sd->keep_cost);
            gfx_draw_text(buf, 408.0f, 322.0f, 10.5f, "Arial", 1, 0xB80000FFu, 0, 0);
            gfx_draw_text("(per month)", 444.0f, 336.0f, 9.0f, "Arial", 0, 0x666666FFu, 1, 0);
            gfx_draw_text_wrapped(sd->desc, 282.0f, 350.0f, 246.0f, 9.5f, "Arial", 1, 0x112233FFu, 1);
        }
    }
    draw_btn_state(BTN_CLOSE_X, 533.0f, 109.0f, 1);
}

static void render_staff_window(void) {
    // 1:1 matched to Ruffle step_56.png!
    draw_modal_frame("Staff", 188.0f, 144.0f, 324.0f, 194.0f);
    gfx_draw_extra(TEX_ICON_STAFF, 197.0f, 153.0f, 32.0f, 32.0f, 1.0f);

    // Cream card on right
    gfx_fill_round_rect(314.0f, 190.0f, 189.0f, 139.0f, 10.0f, 0.12f, 0.18f, 0.25f, 0.9f);
    gfx_fill_round_rect(316.0f, 192.0f, 185.0f, 135.0f, 9.0f, 0.99f, 0.98f, 0.78f, 1.0f);

    g_hover_staff_role = -1;
    for (int r = 0; r < ROLE_COUNT; r++) {
        const StaffDef *sd = &g_staff_defs[r];
        float ry = 194.0f + (float)r * 34.0f;
        int hov = hit_rect(g_mx, g_my, 200.0f, ry, 106.0f, 28.0f);
        if (hov) g_hover_staff_role = r;
        draw_ui_pill_button(sd->name, 200.0f, ry, 106.0f, 28.0f, 1,
                            hov ? 0.98f : 0.22f, hov ? 0.80f : 0.52f, hov ? 0.12f : 0.76f);
    }

    if (g_hover_staff_role < 0) {
        gfx_draw_text("Choose a position to hire", 408.0f, 252.0f, 11.0f, "Arial", 1, 0x112233FFu, 1, 0);
    } else {
        const StaffDef *sd = &g_staff_defs[g_hover_staff_role];
        CharLook preview = {
            g_hover_staff_role == 0 ? 11 : g_hover_staff_role == 1 ? 1 : g_hover_staff_role == 2 ? 7 : 15,
            g_hover_staff_role == 0 ? 6  : g_hover_staff_role == 1 ? 0 : g_hover_staff_role == 2 ? 3 : 8,
            0,
            g_hover_staff_role == 0 ? 4  : g_hover_staff_role == 1 ? 0 : g_hover_staff_role == 2 ? 3 : 5,
            0, 0
        };
        // Exact 1:1 HireWindow.as:264-279 -> upright PersonWalk at scale 1.6 (NO vacuum for Maid!)
        gfx_draw_char_rig(2, 0, &preview, 344.0f, 260.0f, 1.6f, 0, 1.0f);
        char sal[48];
        snprintf(sal, sizeof(sal), "Salary: $%d", sd->wage);
        gfx_draw_text(sal, 428.0f, 212.0f, 11.5f, "Arial", 1, 0xB80000FFu, 1, 0);
        gfx_draw_text("(per month)", 428.0f, 228.0f, 9.0f, "Arial", 0, 0x666666FFu, 1, 0);
        snprintf(sal, sizeof(sal), "Hired: %d", game_staff_count((StaffRole)g_hover_staff_role));
        gfx_draw_text(sal, 428.0f, 242.0f, 9.5f, "Arial", 1, 0x225522FFu, 1, 0);
        gfx_draw_text_wrapped(sd->desc, 326.0f, 266.0f, 166.0f, 9.5f, "Arial", 0, 0x222222FFu, 0);
    }
}

static void render_loan_window(void) {
    // 1:1 matched to Ruffle step_45.png!
    draw_modal_frame("Loan", 208.0f, 127.0f, 284.0f, 227.0f);
    gfx_draw_extra(TEX_ICON_LOAN, 218.0f, 135.0f, 32.0f, 32.0f, 1.0f);

    int maxl = game_max_loan();
    char val[32];
    const char *labels[3] = { "Your Limit:", "Rate:", "Borrowed:" };
    float ys[3] = { 181.0f, 221.0f, 261.0f };
    for (int i = 0; i < 3; i++) {
        gfx_fill_round_rect(229.0f, ys[i] - 1, 242.0f, 30.0f, 14.0f, 0.12f, 0.18f, 0.25f, 0.9f);
        gfx_fill_round_rect(231.0f, ys[i] + 1, 238.0f, 26.0f, 12.0f, 0.99f, 0.98f, 0.78f, 1.0f);
        gfx_draw_text(labels[i], 244.0f, ys[i] + 6.0f, 12.0f, "Arial", 1, 0x111111FFu, 0, 0);
        if (i == 0) snprintf(val, sizeof(val), "$%d", maxl);
        else if (i == 1) snprintf(val, sizeof(val), "10%%");
        else snprintf(val, sizeof(val), "$%.0f", g_game.loan_size);
        gfx_draw_text(val, 456.0f, ys[i] + 6.0f, 12.0f, "Arial", 1, 0x111111FFu, 2, 0);
    }

    int can_borrow = (g_game.loan_size + 10000 <= maxl);
    if (g_game.loan_size > 0 && !can_borrow) {
        draw_ui_pill_button("Repay $10 000", 276.0f, 305.0f, 148.0f, 30.0f, g_game.money >= 10000 || g_game.money >= g_game.loan_size, 0.22f, 0.56f, 0.78f);
    } else if (g_game.loan_size > 0) {
        draw_ui_pill_button("Borrow $10 000", 226.0f, 305.0f, 118.0f, 30.0f, can_borrow, 0.22f, 0.56f, 0.78f);
        draw_ui_pill_button("Repay $10 000",  356.0f, 305.0f, 118.0f, 30.0f, g_game.money > 0, 0.22f, 0.56f, 0.78f);
    } else {
        draw_ui_pill_button("Borrow $10 000", 280.0f, 305.0f, 140.0f, 30.0f, can_borrow, 0.22f, 0.56f, 0.78f);
    }
}

static void render_stat_window(void) {
    // 1:1 matched to Ruffle step_60.png!
    static const char *mnames[12] = {
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    };
    draw_modal_frame("Hotel Statistic", 8.0f, 37.0f, 684.0f, 404.0f);
    gfx_draw_extra(TEX_ICON_STAT, 18.0f, 47.0f, 32.0f, 32.0f, 1.0f);

    const char *tabs[4] = { "Budget  >", "Rooms  >", "Staff  >", "Graph  >" };
    for (int t = 0; t < 4; t++) {
        int active = (g_stat_tab == t);
        draw_ui_pill_button(tabs[t], 18.0f, 92.0f + (float)t * 36.0f, 102.0f, 30.0f, 1,
                            active ? 0.98f : 0.22f, active ? 0.80f : 0.52f, active ? 0.12f : 0.76f);
    }

    // Large right inset panel with crisp white rim
    gfx_fill_round_rect(128.0f, 84.0f, 552.0f, 344.0f, 12.0f, 0.95f, 0.97f, 1.0f, 0.85f);
    gfx_fill_round_rect(130.0f, 86.0f, 548.0f, 340.0f, 10.0f, 0.12f, 0.42f, 0.76f, 0.96f);

    if (g_stat_tab == 0) {
        char hdr[96];
        int mi = (g_game.month >= 1 && g_game.month <= 12) ? g_game.month - 1 : 0;
        snprintf(hdr, sizeof(hdr), "Budget for %s %d (in progress ...)", mnames[mi], g_game.year);
        gfx_draw_text(hdr, 404.0f, 98.0f, 13.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

        double salary = 0, keep = 0;
        for (int r = 0; r < ROLE_COUNT; r++) salary += (double)game_staff_count((StaffRole)r) * g_staff_defs[r].wage;
        for (int i = 0; i < MAX_BUILDINGS; i++) if (g_game.buildings[i].active) keep += g_building_defs[g_game.buildings[i].type].keep_cost;
        double loan_pay = g_game.loan_size * LOAN_PERCENT;
        double income = g_game.cur_month_income;
        double profit = income - (salary + keep + loan_pay);

        const char *rows[5] = { "Total Staff Salary", "Total Rooms Keeping", "Loan Payments", "Total Rooms Income", "Total Service Income" };
        char vals[5][32];
        if (salary > 0) snprintf(vals[0], 32, "-$%.0f", salary); else strcpy(vals[0], "n/a");
        if (keep > 0) snprintf(vals[1], 32, "-$%.0f", keep); else strcpy(vals[1], "n/a");
        if (loan_pay > 0) snprintf(vals[2], 32, "-$%.0f", loan_pay); else strcpy(vals[2], "n/a");
        if (income > 0) snprintf(vals[3], 32, "+$%.0f", income); else strcpy(vals[3], "n/a");
        strcpy(vals[4], "n/a");

        for (int i = 0; i < 5; i++) {
            float ry = 132.0f + (float)i * 46.0f;
            gfx_fill_round_rect(144.0f, ry - 1, 520.0f, 36.0f, 12.0f, 0.10f, 0.16f, 0.25f, 0.9f);
            gfx_fill_round_rect(146.0f, ry + 1, 516.0f, 32.0f, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text(rows[i], 160.0f, ry + 8.0f, 13.0f, "Arial", 1, 0x111111FFu, 0, 0);
            gfx_draw_text(vals[i], 646.0f, ry + 8.0f, 13.0f, "Arial", 1, 0x111111FFu, 2, 0);
        }
        // Bottom right-aligned Total Profit pill
        gfx_fill_round_rect(378.0f, 368.0f, 286.0f, 40.0f, 12.0f, 0.10f, 0.16f, 0.25f, 0.9f);
        gfx_fill_round_rect(380.0f, 370.0f, 282.0f, 36.0f, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
        gfx_draw_text("Total Profit", 396.0f, 379.0f, 14.0f, "Arial", 1, 0x111111FFu, 0, 0);
        char pbuf[32];
        if (income == 0 && salary == 0 && keep == 0 && loan_pay == 0) strcpy(pbuf, "n/a");
        else snprintf(pbuf, 32, "%s$%.0f", profit >= 0 ? "+" : "-", fabs(profit));
        gfx_draw_text(pbuf, 646.0f, 379.0f, 14.0f, "Arial", 1, profit >= 0 ? 0x1E8B1EFFu : 0xB80000FFu, 2, 0);
    } else if (g_stat_tab == 1) {
        gfx_draw_text("Rooms Overview", 404.0f, 98.0f, 14.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);
        float y = 132.0f;
        for (int t = 0; t < BT_TYPE_COUNT && y < 400.0f; t++) {
            int cnt = 0;
            for (int i = 0; i < MAX_BUILDINGS; i++) if (g_game.buildings[i].active && (int)g_game.buildings[i].type == t) cnt++;
            if (cnt == 0) continue;
            const BuildingDef *d = &g_building_defs[t];
            char line[96];
            snprintf(line, sizeof(line), "%s   x%d     Keep: $%d/mo     %s: $%d",
                     d->name, cnt, d->keep_cost * cnt, d->is_guest_room ? "Rate" : "Fee",
                     d->is_guest_room ? d->room_price : d->service_price);
            gfx_fill_round_rect(146.0f, y, 516.0f, 26.0f, 8.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text(line, 160.0f, y + 5.0f, 11.0f, "Arial", 1, 0x112233FFu, 0, 0);
            y += 30.0f;
        }
    } else if (g_stat_tab == 2) {
        gfx_draw_text("Staff Salaries", 404.0f, 98.0f, 14.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);
        for (int r = 0; r < ROLE_COUNT; r++) {
            float ry = 136.0f + (float)r * 52.0f;
            int cnt = game_staff_count((StaffRole)r);
            gfx_fill_round_rect(146.0f, ry, 516.0f, 40.0f, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            char line[96];
            snprintf(line, sizeof(line), "%s   (Hired: %d)", g_staff_defs[r].name, cnt);
            gfx_draw_text(line, 162.0f, ry + 11.0f, 13.0f, "Arial", 1, 0x112233FFu, 0, 0);
            snprintf(line, sizeof(line), "$%d/mo", cnt * g_staff_defs[r].wage);
            gfx_draw_text(line, 646.0f, ry + 11.0f, 13.0f, "Arial", 1, 0xB80000FFu, 2, 0);
        }
    } else {
        draw_ui_pill_button("Money",      146.0f, 98.0f, 96.0f, 24.0f, 1, g_chart_tab == 0 ? 0.98f : 0.22f, g_chart_tab == 0 ? 0.80f : 0.45f, g_chart_tab == 0 ? 0.12f : 0.76f);
        draw_ui_pill_button("Guests",     252.0f, 98.0f, 96.0f, 24.0f, 1, g_chart_tab == 1 ? 0.98f : 0.22f, g_chart_tab == 1 ? 0.80f : 0.45f, g_chart_tab == 1 ? 0.12f : 0.76f);
        draw_ui_pill_button("Reputation", 358.0f, 98.0f, 96.0f, 24.0f, 1, g_chart_tab == 2 ? 0.98f : 0.22f, g_chart_tab == 2 ? 0.80f : 0.45f, g_chart_tab == 2 ? 0.12f : 0.76f);
        float gx = 146.0f, gy = 132.0f, gw = 516.0f, gh = 270.0f;
        gfx_fill_round_rect(gx, gy, gw, gh, 8.0f, 0.06f, 0.10f, 0.16f, 0.96f);
        for (int l = 1; l < 4; l++) gfx_draw_line(gx, gy + gh * l / 4.0f, gx + gw, gy + gh * l / 4.0f, 1.0f, 1, 1, 1, 0.12f);
        if (g_game.chart_count >= 2) {
            float vmin = 1e9f, vmax = -1e9f;
            for (int i = 0; i < g_game.chart_count; i++) {
                float v = g_chart_tab == 0 ? g_game.chart[i].money : g_chart_tab == 1 ? (float)g_game.chart[i].guests : g_game.chart[i].reputation;
                if (v < vmin) vmin = v;
                if (v > vmax) vmax = v;
            }
            if (vmax - vmin < 1.0f) vmax = vmin + 10.0f;
            float lr = g_chart_tab == 0 ? 0.3f : g_chart_tab == 1 ? 1.0f : 0.9f;
            float lg = g_chart_tab == 0 ? 0.95f : g_chart_tab == 1 ? 0.75f : 0.35f;
            float lb = g_chart_tab == 0 ? 0.4f : g_chart_tab == 1 ? 0.2f : 0.95f;
            for (int i = 1; i < g_game.chart_count; i++) {
                float v0 = g_chart_tab == 0 ? g_game.chart[i - 1].money : g_chart_tab == 1 ? (float)g_game.chart[i - 1].guests : g_game.chart[i - 1].reputation;
                float v1 = g_chart_tab == 0 ? g_game.chart[i].money : g_chart_tab == 1 ? (float)g_game.chart[i].guests : g_game.chart[i].reputation;
                float x0 = gx + 14 + (gw - 28) * (float)(i - 1) / (float)(g_game.chart_count - 1);
                float x1 = gx + 14 + (gw - 28) * (float)i / (float)(g_game.chart_count - 1);
                float y0 = gy + gh - 16 - (gh - 32) * (v0 - vmin) / (vmax - vmin);
                float y1 = gy + gh - 16 - (gh - 32) * (v1 - vmin) / (vmax - vmin);
                gfx_draw_line(x0, y0, x1, y1, 2.5f, lr, lg, lb, 1.0f);
            }
        }
    }
}

static void render_comments_window(void) {
    // 1:1 matched to Ruffle step_58.png!
    draw_modal_frame("Guests Reviews", 98.0f, 49.0f, 504.0f, 384.0f);
    gfx_draw_extra(TEX_ICON_COMMENT, 111.0f, 60.0f, 32.0f, 32.0f, 1.0f);
    if (g_game.feedback_count == 0) {
        gfx_draw_text("No comments so far", 350.0f, 232.0f, 18.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A244488u);
        return;
    }
    int start = g_game.feedback_count > 6 ? g_game.feedback_count - 6 : 0;
    float y = 112.0f;
    for (int i = g_game.feedback_count - 1; i >= start; i--) {
        FeedbackMsg *f = &g_game.feedbacks[i];
        float ox = ((g_game.feedback_count - 1 - i) & 1) ? 14.0f : 0.0f;
        gfx_fill_round_rect(128.0f + ox, y - 1, 444.0f, 42.0f, 10.0f, 0.12f, 0.18f, 0.25f, 0.85f);
        gfx_fill_round_rect(130.0f + ox, y + 1, 440.0f, 38.0f, 9.0f, 0.99f, 0.98f, 0.82f, 1.0f);
        unsigned int col = f->good == 1 ? 0x1A6B1AFFu : f->good == 0 ? 0xB80000FFu : 0x223344FFu;
        char line[128];
        snprintf(line, sizeof(line), "%s", f->text);
        gfx_draw_text(line, 144.0f + ox, y + 12.0f, 11.0f, "Arial", 1, col, 0, 0);
        y += 51.0f;
    }
}

static void render_saveload_window(int saving) {
    // 1:1 matched to Ruffle step_34_shot_1.png (Load: 4 + Autosave) and step_47.png (Save: 4)!
    static const char *mnames[12] = { "Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec" };
    draw_modal_frame(saving ? "Save Game" : "Load Game", 145.0f, 50.0f, 410.0f, 384.0f);
    gfx_draw_extra(TEX_ICON_SAVE, 176.0f, 60.0f, 32.0f, 32.0f, 1.0f);

    int max_slots = saving ? 4 : 5;
    for (int s = 1; s <= max_slots; s++) {
        SaveMeta sm = game_peek_slot(s);
        float ry = saving ? (108.0f + (float)(s - 1) * 76.0f)
                          : (s <= 4 ? (100.0f + (float)(s - 1) * 60.0f) : 362.0f);
        float bh = saving ? 64.0f : 52.0f;
        if (!saving && s == 5) {
            gfx_draw_line(168.0f, 348.0f, 316.0f, 348.0f, 1.5f, 1, 1, 1, 0.85f);
            gfx_draw_text("Autosave", 350.0f, 340.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A244488u);
            gfx_draw_line(384.0f, 348.0f, 532.0f, 348.0f, 1.5f, 1, 1, 1, 0.85f);
        }
        int hov = hit_rect(g_mx, g_my, 162.0f, ry, 376.0f, bh);
        int en = saving ? 1 : sm.exists;
        gfx_fill_round_rect(162.0f, ry, 376.0f, bh, 10.0f, 0.08f, 0.16f, 0.28f, 0.92f);
        float cr = hov && en ? 0.30f : 0.20f, cg = hov && en ? 0.65f : 0.50f, cb = hov && en ? 0.88f : 0.72f;
        gfx_fill_round_rect(164.0f, ry + 2, 372.0f, bh - 4, 8.0f, cr, cg, cb, 1.0f);
        gfx_fill_round_rect(166.0f, ry + 4, 368.0f, (bh - 8) * 0.42f, 6.0f, 1.0f, 1.0f, 1.0f, 0.24f);
        if (!sm.exists) {
            gfx_draw_text("Empty", 350.0f, ry + (bh - 14.0f) * 0.5f, 12.0f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A244488u);
        } else {
            gfx_draw_text(sm.hotel_name, 350.0f, ry + 6.0f, 12.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A244488u);
            char mb[32], db[32];
            snprintf(mb, sizeof(mb), "$%d", sm.money);
            int mi = (sm.month >= 1 && sm.month <= 12) ? sm.month - 1 : 0;
            snprintf(db, sizeof(db), "%d %s %d", sm.dom > 0 ? sm.dom : 1, mnames[mi], sm.year > 0 ? sm.year : 2001);
            gfx_draw_text(mb, 180.0f, ry + bh - 20.0f, 11.0f, "Arial", 1, 0xFFFFFFFFu, 0, 0x0A244488u);
            gfx_draw_sprite(SPR_GUI_STARS, sm.stars, 350.0f, ry + bh - 12.0f, 0.9f, 0.9f, 1, 1, 1, 1);
            gfx_draw_text(db, 520.0f, ry + bh - 20.0f, 11.0f, "Arial", 1, 0xFFFFFFFFu, 2, 0x0A244488u);
        }
    }
    if (g_game.toast_timer > 0.0f && g_game.screen == SCR_MAIN_MENU) {
        gfx_draw_text(g_game.toast, 350.0f, 444.0f, 12.0f, "Arial", 1, 0xFFEE66FFu, 1, 0x000000DDu);
    }
}

static void render_enter_name_window(void) {
    // 1:1 styling from Ruffle step_12.png!
    gfx_fill_round_rect(175.0f, 166.0f, 350.0f, 152.0f, 12.0f, 0.08f, 0.18f, 0.36f, 0.95f);
    gfx_draw_extra(TEX_BW_PANEL, 178.0f, 169.0f, 344.0f, 146.0f, 1.0f);
    gfx_draw_text("Enter a name for your hotel:", 350.0f, 184.0f, 15.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);
    gfx_fill_round_rect(206.0f, 220.0f, 288.0f, 32.0f, 7.0f, 0.12f, 0.20f, 0.32f, 0.9f);
    gfx_fill_round_rect(208.0f, 222.0f, 284.0f, 28.0f, 6.0f, 1.0f, 0.98f, 0.80f, 1.0f);
    char disp[56];
    int blink = ((int)(g_game.anim_clock * 2.5f)) & 1;
    snprintf(disp, sizeof(disp), "%s%s", g_game.name_input, blink ? "|" : "");
    gfx_draw_text(disp, 350.0f, 226.5f, 13.5f, "Arial", 1, 0x112233FFu, 1, 0);
    draw_ui_pill_button("Ok",     232.0f, 268.0f, 102.0f, 28.0f, 1, 0.22f, 0.56f, 0.78f);
    draw_ui_pill_button("Cancel", 366.0f, 268.0f, 102.0f, 28.0f, 1, 0.22f, 0.56f, 0.78f);
}

static void render_tutorial_overlay(void) {
    if (g_game.open_win != WIN_NONE) return;
    if (g_game.tutorial_step <= 0) {
        if (g_game.tip_active) {
            // 1:1 Tip_07 (LowBudgetTutorialItem.as)
            gfx_draw_extra(TEX_TUT_HELPER, 22.0f, 146.0f, 108.0f, 118.0f, 1.0f);
            gfx_draw_extra(TEX_TUT_BUBBLE, 74.0f, 82.0f, 294.0f, 76.0f, 1.0f);
            gfx_draw_text("Your money is going down.", 221.0f, 94.0f, 10.5f, "Arial", 1, 0x111111FFu, 1, 0);
            gfx_draw_text("You can check your budget with statistics tool.", 221.0f, 110.0f, 10.0f, "Arial", 1, 0x111111FFu, 1, 0);
            draw_ui_pill_button("Close Tip", 32.0f, 254.0f, 84.0f, 22.0f, 1, 0.22f, 0.56f, 0.78f);
        }
        return;
    }
    if (g_game.tutorial_step == 5) {
        gfx_fill_round_rect(175.0f, 175.0f, 350.0f, 128.0f, 12.0f, 0.08f, 0.18f, 0.36f, 0.95f);
        gfx_draw_extra(TEX_BW_PANEL, 178.0f, 178.0f, 344.0f, 122.0f, 1.0f);
        gfx_draw_text("Skip tutorial and continue building", 350.0f, 198.0f, 13.0f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444CCu);
        gfx_draw_text("on your own?", 350.0f, 216.0f, 13.0f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444CCu);
        draw_ui_pill_button("Yes", 238.0f, 248.0f, 96.0f, 30.0f, 1, 0.22f, 0.56f, 0.78f);
        draw_ui_pill_button("No",  366.0f, 248.0f, 96.0f, 30.0f, 1, 0.22f, 0.56f, 0.78f);
        return;
    }
    // 1:1 original helper portrait (DefineSprite_1240) + speech bubble with tail (shape 1275.svg)!
    gfx_draw_extra(TEX_TUT_HELPER, 19.95f, 147.45f, 96.0f, 105.0f, 1.0f);
    gfx_draw_extra(TEX_TUT_BUBBLE, 86.05f, 48.0f, 271.0f, 110.0f, 1.0f);

    if (g_game.tutorial_step == 1) {
        gfx_draw_text("Hello!", 218.0f, 58.0f, 12.5f, "Arial", 1, 0x111111FFu, 1, 0);
        gfx_draw_text("I will help you to start building", 112.0f, 76.0f, 12.0f, "Arial", 1, 0x111111FFu, 0, 0);
        gfx_draw_text("your hotel", 112.0f, 93.0f, 12.0f, "Arial", 1, 0x111111FFu, 0, 0);
    } else if (g_game.tutorial_step == 2) {
        gfx_draw_text_wrapped("First, click Build -> Service -> Reception and place it on the ground floor.", 112.0f, 62.0f, 224.0f, 11.0f, "Arial", 1, 0x111111FFu, 0);
    } else if (g_game.tutorial_step == 3) {
        gfx_draw_text_wrapped("Next, open Staff and hire a Receptionist to check guests in.", 112.0f, 62.0f, 224.0f, 11.0f, "Arial", 1, 0x111111FFu, 0);
    } else {
        gfx_draw_text_wrapped("Now build Rooms and an Elevator so guests can stay and explore!", 112.0f, 62.0f, 224.0f, 11.0f, "Arial", 1, 0x111111FFu, 0);
    }
    draw_ui_pill_button(g_game.tutorial_step == 4 ? "Finish" : "Ok", 204.0f, 108.0f, 56.0f, 22.0f, 1, 0.22f, 0.56f, 0.78f);
    draw_ui_pill_button("Skip tutorial", 264.0f, 108.0f, 82.0f, 22.0f, 1, 0.22f, 0.56f, 0.78f);
}

static void render_credits_window(void) {
    // 1:1 matched to Ruffle step_38.png!
    draw_modal_frame("Credits", 145.0f, 52.0f, 410.0f, 378.0f);
    gfx_draw_text("Concept and development:", 350.0f, 100.0f, 13.0f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444CCu);
    gfx_draw_text("Toffee Games",             350.0f, 120.0f, 15.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);
    gfx_draw_text("Inspired by:",             350.0f, 156.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("\"SimTower\" by Maxis",    350.0f, 172.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("\"Theme Hospital\" by Bullfrog", 350.0f, 188.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("\"Corporation Inc\" by Armor Games", 350.0f, 204.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Music by",                 350.0f, 232.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Julio Kladniew    Jack Francis", 350.0f, 248.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Dmitriy Lukyanov",         350.0f, 264.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Sound by",                 350.0f, 290.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Big Room Sound    Frank Serafine", 350.0f, 306.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Shriek Productions",       350.0f, 322.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Special thanks to Hyptod", 350.0f, 352.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
    gfx_draw_text("Icons by FatCow",          350.0f, 380.0f, 10.5f, "Arial", 1, 0xFFFFFFFFu, 1, 0x0A2444AAu);
}

static void render_win_window(void) {
    draw_modal_frame("5 Stars!", 175.0f, 128.0f, 350.0f, 224.0f);
    gfx_draw_text("You built a 5-Star Resort!", 350.0f, 188.0f, 17.0f, "Cooper Black", 0, 0xFFD944FFu, 1, 0x000000AAu);
    gfx_draw_text("Keep playing or start a new hotel anytime.", 350.0f, 228.0f, 12.0f, "Arial", 0, 0xFFFFFFFFu, 1, 0);
    draw_ui_pill_button("Keep Playing", 275.0f, 278.0f, 150.0f, 34.0f, 1, 0.18f, 0.65f, 0.28f);
}

static void render_yesno_window(void) {
    // 1:1 matched to Ruffle final_step_62.png!
    gfx_fill_rect(0, 0, STAGE_W, STAGE_H, 0.0f, 0.0f, 0.0f, 0.35f);
    gfx_fill_round_rect(182.0f, 174.0f, 336.0f, 152.0f, 13.0f, 0.05f, 0.14f, 0.28f, 0.96f);
    gfx_draw_extra(TEX_BW_PANEL, 185.0f, 177.0f, 330.0f, 146.0f, 1.0f);
    draw_btn_state(BTN_CLOSE_X, 493.0f, 208.0f, 1);
    gfx_draw_text("Quit to main menu?", 350.0f, 224.0f, 14.5f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);
    draw_ui_pill_button("Yes", 218.0f, 272.0f, 116.0f, 32.0f, 1, 0.22f, 0.56f, 0.78f);
    draw_ui_pill_button("No",  366.0f, 272.0f, 116.0f, 32.0f, 1, 0.22f, 0.56f, 0.78f);
}

static void draw_prop_pill(const char *text, float x, float y, float w, float h) {
    gfx_fill_round_rect(x - 1, y - 1, w + 2, h + 2, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
    gfx_fill_round_rect(x + 1, y + 1, w - 2, h - 2, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
    gfx_draw_text(text, x + w * 0.5f, y + (h - 15.0f) * 0.5f, 11.5f, "Arial", 1, 0x111111FFu, 1, 0);
}

static void draw_prop_pill_sub(const char *text, const char *sub, float x, float y, float w, float h) {
    gfx_fill_round_rect(x - 1, y - 1, w + 2, h + 2, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
    gfx_fill_round_rect(x + 1, y + 1, w - 2, h - 2, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
    gfx_draw_text(text, x + w * 0.5f, y + 3.0f, 11.5f, "Arial", 1, 0x111111FFu, 1, 0);
    gfx_draw_text(sub,  x + w * 0.5f, y + 17.0f, 8.5f, "Arial", 0, 0x555555FFu, 1, 0);
}

static void render_properties_panel(void) {
    static const char *mnames[12] = { "Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec" };
    if (g_game.open_win != WIN_NONE || g_game.mode != MODE_SELECT) return;
    if (g_game.selected_person > 0) {
        Person *p = game_get_person_by_id(g_game.selected_person);
        if (!p) { g_game.selected_person = -1; return; }
        if (p->kind != PK_GUEST) {
            // 1:1 Properties_Staff_Window (matched pixel-for-pixel to user's OG screenshot!)
            int r = (int)p->kind - 1;
            const StaffDef *sd = &g_staff_defs[r];
            gfx_fill_round_rect(466, 70, 225, 263, 12, 0.05f, 0.14f, 0.28f, 0.96f);
            gfx_draw_extra(TEX_BW_PANEL, 468, 72, 221, 259, 1.0f);
            draw_btn_state(BTN_CLOSE_X, 668, 103, 1);
            gfx_draw_text(sd->name, 568, 84, 17, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

            // Card 1: tall cream description box
            gfx_fill_round_rect(478, 119, 200, 74, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
            gfx_fill_round_rect(480, 121, 196, 70, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text_wrapped(sd->desc, 506, 128, 142, 11.0f, "Arial", 1, 0x111111FFu, 1);

            // Card 2: Salary: $ XXX
            char buf[64];
            snprintf(buf, sizeof(buf), "Salary: $ %d", sd->wage);
            draw_prop_pill(buf, 479, 200, 198, 32);

            // Card 3: Hired: DD Mon YYYY
            int mi = (p->hired_month >= 1 && p->hired_month <= 12) ? p->hired_month - 1 : 0;
            snprintf(buf, sizeof(buf), "Hired: %d %s %d", p->hired_dom > 0 ? p->hired_dom : 1, mnames[mi], p->hired_year > 0 ? p->hired_year : 2001);
            draw_prop_pill(buf, 479, 238, 198, 32);

            // Glossy BLUE Fire pill button (exact match to OG!)
            if (!p->fired) {
                draw_ui_pill_button("Fire", 518, 282, 120, 32, 1, 0.22f, 0.56f, 0.78f);
            } else {
                gfx_draw_text("FIRED (leaving)", 578, 290, 11.0f, "Arial", 1, 0xFF3333FFu, 1, 0x00000088u);
            }
        } else {
            // 1:1 Properties_Guest_Window (separate cream pills!)
            gfx_fill_round_rect(466, 130, 225, 218, 12, 0.05f, 0.14f, 0.28f, 0.96f);
            gfx_draw_extra(TEX_BW_PANEL, 468, 132, 221, 214, 1.0f);
            draw_btn_state(BTN_CLOSE_X, 667, 163, 1);
            gfx_draw_text("Guest", 568, 142, 17, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);
            char buf[64];
            snprintf(buf, sizeof(buf), "Money Spent: $ %d", p->money_spent);
            draw_prop_pill(buf, 479, 182, 198, 32);
            int mi = (p->hired_month >= 1 && p->hired_month <= 12) ? p->hired_month - 1 : 0;
            snprintf(buf, sizeof(buf), "Arrived: %d %s %d", p->hired_dom > 0 ? p->hired_dom : 1, mnames[mi], p->hired_year > 0 ? p->hired_year : 2001);
            draw_prop_pill(buf, 479, 220, 198, 32);
            snprintf(buf, sizeof(buf), "Satisfaction: %.0f%%", p->satisfaction);
            draw_prop_pill(buf, 479, 258, 198, 32);
            const char *st = p->state == PS_WANDER ? "Wandering" : p->state == PS_WAIT_CHECKIN ? "Checking in" :
                             p->state == PS_LEAVE_HOTEL ? "Leaving" : p->state == PS_IN_SERVICE ? "Using service" : "Walking";
            snprintf(buf, sizeof(buf), "State: %s", st);
            draw_prop_pill(buf, 479, 296, 198, 32);
        }
        return;
    }
    if (g_game.selected_building > 0) {
        Building *b = game_get_building_by_id(g_game.selected_building);
        if (!b) { g_game.selected_building = -1; return; }
        const BuildingDef *d = &g_building_defs[b->type];
        char buf[64];

        if (d->is_guest_room) {
            // 1:1 Properties_Room_Window (matched to user's OG screenshot!)
            gfx_fill_round_rect(448, 105, 224, 272, 12, 0.05f, 0.14f, 0.28f, 0.96f);
            gfx_draw_extra(TEX_BW_PANEL, 450, 107, 220, 268, 1.0f);
            draw_btn_state(BTN_CLOSE_X, 650, 138, 1);
            gfx_draw_text(d->name, 550, 116, 17.5f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

            gfx_fill_round_rect(459, 148, 202, 70, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
            gfx_fill_round_rect(461, 150, 198, 66, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text_wrapped(d->desc, 474, 154, 172, 10.5f, "Arial", 1, 0x111111FFu, 1);

            snprintf(buf, sizeof(buf), "Guests stayed: %d", b->guests_served);
            draw_prop_pill(buf, 460, 224, 200, 30);
            snprintf(buf, sizeof(buf), "Stay price: $ %d", d->room_price);
            draw_prop_pill_sub(buf, "(per night)", 460, 259, 200, 31);
            snprintf(buf, sizeof(buf), "Keep expense: $ %d", d->keep_cost);
            draw_prop_pill_sub(buf, "(per month)", 460, 295, 200, 31);
            draw_ui_pill_button("Destroy", 506, 336, 108, 30, 1, 0.22f, 0.56f, 0.78f);
        } else if (b->type == BT_RECEPTION) {
            // 1:1 Properties_Reception_Window
            gfx_fill_round_rect(448, 115, 224, 236, 12, 0.05f, 0.14f, 0.28f, 0.96f);
            gfx_draw_extra(TEX_BW_PANEL, 450, 117, 220, 232, 1.0f);
            draw_btn_state(BTN_CLOSE_X, 650, 148, 1);
            gfx_draw_text(d->name, 550, 126, 16.5f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

            gfx_fill_round_rect(459, 158, 202, 70, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
            gfx_fill_round_rect(461, 160, 198, 66, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text_wrapped(d->desc, 470, 165, 180, 10.0f, "Arial", 1, 0x111111FFu, 1);

            snprintf(buf, sizeof(buf), "Guests served: %d", b->guests_served);
            draw_prop_pill(buf, 460, 234, 200, 30);
            snprintf(buf, sizeof(buf), "Keep expense: $ %d", d->keep_cost);
            draw_prop_pill_sub(buf, "(per month)", 460, 269, 200, 31);
            draw_ui_pill_button("Destroy", 506, 310, 108, 30, 1, 0.22f, 0.56f, 0.78f);
        } else if (d->is_elevator) {
            // 1:1 Properties_Elevator_Window
            gfx_fill_round_rect(448, 97, 224, 272, 12, 0.05f, 0.14f, 0.28f, 0.96f);
            gfx_draw_extra(TEX_BW_PANEL, 450, 99, 220, 268, 1.0f);
            draw_btn_state(BTN_CLOSE_X, 650, 130, 1);
            gfx_draw_text(d->name, 550, 108, 16.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

            gfx_fill_round_rect(459, 140, 202, 66, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
            gfx_fill_round_rect(461, 142, 198, 62, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text_wrapped(d->desc, 470, 147, 180, 10.0f, "Arial", 1, 0x111111FFu, 1);

            snprintf(buf, sizeof(buf), "Persons served: %d", b->guests_served);
            draw_prop_pill(buf, 460, 212, 200, 29);
            snprintf(buf, sizeof(buf), "Max load: %d", d->elev_capacity);
            draw_prop_pill(buf, 460, 246, 200, 29);
            snprintf(buf, sizeof(buf), "Keep expense: $ %d", d->keep_cost);
            draw_prop_pill_sub(buf, "(per month)", 460, 280, 200, 31);
            draw_ui_pill_button("Expand",  464, 322, 92, 30, 1, 0.22f, 0.56f, 0.78f);
            draw_ui_pill_button("Destroy", 564, 322, 92, 30, 1, 0.22f, 0.56f, 0.78f);
        } else {
            // 1:1 Properties_Service_Window
            gfx_fill_round_rect(448, 72, 224, 336, 12, 0.05f, 0.14f, 0.28f, 0.96f);
            gfx_draw_extra(TEX_BW_PANEL, 450, 74, 220, 332, 1.0f);
            draw_btn_state(BTN_CLOSE_X, 650, 105, 1);
            gfx_draw_text(d->name, 550, 83, 16.0f, "Cooper Black", 0, 0xFFFFFFFFu, 1, 0x0A2444CCu);

            gfx_fill_round_rect(459, 114, 202, 62, 11.0f, 0.08f, 0.14f, 0.22f, 0.95f);
            gfx_fill_round_rect(461, 116, 198, 58, 10.0f, 0.99f, 0.98f, 0.78f, 1.0f);
            gfx_draw_text_wrapped(d->desc, 470, 120, 180, 9.8f, "Arial", 1, 0x111111FFu, 1);

            snprintf(buf, sizeof(buf), "Guests served: %d", b->guests_served);
            draw_prop_pill(buf, 460, 182, 200, 28);
            snprintf(buf, sizeof(buf), "Service price: $ %d", d->service_price);
            draw_prop_pill(buf, 460, 214, 200, 28);
            snprintf(buf, sizeof(buf), "Prev month income: $ %d", b->prev_month_income);
            draw_prop_pill(buf, 460, 246, 200, 28);
            snprintf(buf, sizeof(buf), "Prev month load: %d%%", (int)(100.0f * b->prev_month_load));
            draw_prop_pill(buf, 460, 278, 200, 28);
            snprintf(buf, sizeof(buf), "Keep expense: $ %d", d->keep_cost);
            draw_prop_pill_sub(buf, "(per month)", 460, 310, 200, 31);
            draw_ui_pill_button("Destroy", 506, 358, 108, 30, 1, 0.22f, 0.56f, 0.78f);
        }
    }
}

void ui_render(float mouse_sx, float mouse_sy, int mouse_down) {
    g_mx = mouse_sx;
    g_my = mouse_sy;
    g_mdown = mouse_down;

    if (g_game.screen == SCR_SOUND_PROMPT) {
        render_sound_prompt();
        return;
    }

    if (g_game.screen == SCR_MAIN_MENU) {
        render_main_menu();
        if (g_game.open_win == WIN_ENTER_NAME) render_enter_name_window();
        else if (g_game.open_win == WIN_LOAD) render_saveload_window(0);
        else if (g_game.open_win == WIN_CREDITS) render_credits_window();
        return;
    }

    render_world();
    render_hud();
    render_properties_panel();
    render_tutorial_overlay();

    switch (g_game.open_win) {
    case WIN_BUILD:      render_build_window(); break;
    case WIN_STAFF:      render_staff_window(); break;
    case WIN_LOAN:       render_loan_window(); break;
    case WIN_STAT:       render_stat_window(); break;
    case WIN_COMMENTS:   render_comments_window(); break;
    case WIN_SAVE:       render_saveload_window(1); break;
    case WIN_LOAD:       render_saveload_window(0); break;
    case WIN_CREDITS:    render_credits_window(); break;
    case WIN_WIN:        render_win_window(); break;
    case WIN_YESNO_MENU: render_yesno_window(); break;
    default: break;
    }
}

void ui_on_mouse_move(float sx, float sy) {
    g_mx = sx;
    g_my = sy;
    if (g_game.screen == SCR_GAME) {
        game_screen_to_world(sx, sy, &g_game.hover_wx, &g_game.hover_wy);
        if (g_game.hover_wy <= GROUND_Y) {
            g_game.hover_floor = (int)floorf((GROUND_Y - g_game.hover_wy) / FLOOR_H);
            // Exact 1:1 BuildMode.as:566 -> snap X to 2 tiles (120px = floorHeight * 2)!
            float snap_w = TILE_W * 2.0f;
            g_game.hover_snap_x = floorf(g_game.hover_wx / snap_w) * snap_w;
            g_game.hover_person = game_find_person_at(g_game.hover_wx, g_game.hover_wy);
        } else {
            g_game.hover_floor = -1;
            g_game.hover_person = -1;
        }
    }
}

int ui_on_mouse_down(float sx, float sy, int button) {
    g_mx = sx; g_my = sy;
    if (button != 0) return 0; // left click only for UI

    // ---- Startup Sound Prompt ----
    if (g_game.screen == SCR_SOUND_PROMPT) {
        if (hit_rect(sx, sy, 244.0f, 274.0f, 72.0f, 68.0f)) {
            app_set_sound_enabled(1);
            app_set_music_enabled(1);
            g_game.screen = SCR_MAIN_MENU;
            app_play_music(0);
            return 1;
        }
        if (hit_rect(sx, sy, 384.0f, 274.0f, 72.0f, 68.0f)) {
            app_set_sound_enabled(0);
            app_set_music_enabled(0);
            g_game.screen = SCR_MAIN_MENU;
            return 1;
        }
        return 1;
    }

    // ---- Modal windows ----
    if (g_game.open_win != WIN_NONE) {
        // Close X buttons
        if (g_game.open_win == WIN_BUILD) {
            if (hit_button(BTN_CLOSE_X, 533.0f, 109.0f, sx, sy)) { g_game.open_win = WIN_NONE; return 1; }
            for (int c = 0; c < CAT_COUNT; c++) {
                if (hit_button(g_tab_btns[c], g_tab_x[c], g_tab_y[c], sx, sy)) {
                    g_game.build_cat = (BuildCategory)c;
                    g_game.build_cat_selected = 1;
                    return 1;
                }
            }
            if (!g_game.build_cat_selected) return 1;
            BuildingType items[6];
            int n = get_cat_items(g_game.build_cat, items);
            for (int i = 0; i < n; i++) {
                const BuildingDef *d = &g_building_defs[items[i]];
                if (hit_button(d->bw_btn, g_item_btn_x, g_item_btn_y[i], sx, sy)) {
                    if (g_game.stars < d->star_req) {
                        app_play_sfx(SFX_WRONG);
                    } else {
                        g_game.build_type = items[i];
                        g_game.has_build_type = 1;
                        g_game.mode = MODE_BUILD;
                        g_game.open_win = WIN_NONE;
                    }
                    return 1;
                }
            }
            return 1;
        }
        if (g_game.open_win == WIN_STAFF) {
            if (hit_button(BTN_CLOSE_X, 490.0f, 175.0f, sx, sy)) { g_game.open_win = WIN_NONE; return 1; }
            for (int r = 0; r < ROLE_COUNT; r++) {
                float ry = 194.0f + (float)r * 34.0f;
                if (hit_rect(sx, sy, 200.0f, ry, 106.0f, 28.0f)) {
                    game_begin_hire_mode((StaffRole)r);
                    return 1;
                }
            }
            return 1;
        }
        if (g_game.open_win == WIN_LOAN) {
            if (hit_button(BTN_CLOSE_X, 470.0f, 158.0f, sx, sy)) { g_game.open_win = WIN_NONE; return 1; }
            int maxl = game_max_loan();
            int can_borrow = (g_game.loan_size + 10000 <= maxl);
            if (g_game.loan_size > 0 && !can_borrow) {
                if (hit_rect(sx, sy, 276, 305, 148, 30)) { game_repay_loan(10000); return 1; }
            } else if (g_game.loan_size > 0) {
                if (hit_rect(sx, sy, 226, 305, 118, 30)) { game_take_loan(10000); return 1; }
                if (hit_rect(sx, sy, 356, 305, 118, 30)) { game_repay_loan(10000); return 1; }
            } else {
                if (hit_rect(sx, sy, 280, 305, 140, 30)) { game_take_loan(10000); return 1; }
            }
            return 1;
        }
        if (g_game.open_win == WIN_STAT) {
            if (hit_button(BTN_CLOSE_X, 670.0f, 68.0f, sx, sy)) { g_game.open_win = WIN_NONE; return 1; }
            for (int t = 0; t < 4; t++) {
                if (hit_rect(sx, sy, 18.0f, 92.0f + (float)t * 36.0f, 102.0f, 30.0f)) { g_stat_tab = t; return 1; }
            }
            if (g_stat_tab == 3) {
                if (hit_rect(sx, sy, 146, 98, 96, 24)) { g_chart_tab = 0; return 1; }
                if (hit_rect(sx, sy, 252, 98, 96, 24)) { g_chart_tab = 1; return 1; }
                if (hit_rect(sx, sy, 358, 98, 96, 24)) { g_chart_tab = 2; return 1; }
            }
            return 1;
        }
        if (g_game.open_win == WIN_COMMENTS) {
            if (hit_button(BTN_CLOSE_X, 580.0f, 80.0f, sx, sy)) { g_game.open_win = WIN_NONE; return 1; }
            return 1;
        }
        if (g_game.open_win == WIN_SAVE || g_game.open_win == WIN_LOAD) {
            int saving = (g_game.open_win == WIN_SAVE);
            if (hit_button(BTN_CLOSE_X, 533.0f, 81.0f, sx, sy)) { g_game.open_win = WIN_NONE; return 1; }
            int max_slots = saving ? 4 : 5;
            for (int s = 1; s <= max_slots; s++) {
                float ry = saving ? (108.0f + (float)(s - 1) * 76.0f)
                                  : (s <= 4 ? (100.0f + (float)(s - 1) * 60.0f) : 362.0f);
                float bh = saving ? 64.0f : 52.0f;
                if (hit_rect(sx, sy, 162.0f, ry, 376.0f, bh)) {
                    if (saving) { game_save_slot(s); g_game.open_win = WIN_NONE; }
                    else { if (game_load_slot(s)) g_game.open_win = WIN_NONE; }
                    return 1;
                }
            }
            return 1;
        }
        if (g_game.open_win == WIN_ENTER_NAME) {
            if (hit_rect(sx, sy, 366.0f, 268.0f, 102.0f, 28.0f)) { g_game.open_win = WIN_NONE; return 1; }
            if (hit_rect(sx, sy, 232.0f, 268.0f, 102.0f, 28.0f)) {
                game_new_hotel(g_game.name_input[0] ? g_game.name_input : "My hotel");
                return 1;
            }
            return 1;
        }
        if (g_game.open_win == WIN_CREDITS) {
            if (hit_button(BTN_CLOSE_X, 533.0f, 83.0f, sx, sy)) {
                g_game.open_win = WIN_NONE;
            }
            return 1;
        }
        if (g_game.open_win == WIN_WIN) {
            if (hit_button(BTN_CLOSE_X, 503.0f, 159.0f, sx, sy) || hit_rect(sx, sy, 275, 278, 150, 34)) {
                g_game.open_win = WIN_NONE;
            }
            return 1;
        }
        if (g_game.open_win == WIN_YESNO_MENU) {
            if (hit_rect(sx, sy, 218, 272, 116, 32)) {
                g_game.screen = SCR_MAIN_MENU;
                g_game.open_win = WIN_NONE;
                app_play_music(0);
            } else if (hit_rect(sx, sy, 366, 272, 116, 32) || hit_button(BTN_CLOSE_X, 493.0f, 208.0f, sx, sy)) {
                g_game.open_win = WIN_NONE;
            }
            return 1;
        }
        return 1;
    }

    // ---- Main Menu ----
    if (g_game.screen == SCR_MAIN_MENU) {
        if (hit_rect(sx, sy, 251.0f, 171.0f, 195.0f, 39.0f)) {
            g_game.open_win = WIN_ENTER_NAME;
            return 1;
        }
        if (hit_rect(sx, sy, 251.0f, 216.0f, 195.0f, 39.0f)) {
            g_game.open_win = WIN_LOAD;
            return 1;
        }
        if (hit_rect(sx, sy, 251.0f, 306.0f, 195.0f, 39.0f)) {
            g_game.open_win = WIN_CREDITS;
            return 1;
        }
        if (hit_button(BTN_SOUND_ON, 3.0f, 3.0f, sx, sy)) { app_set_sound_enabled(!app_get_sound_enabled()); return 1; }
        if (hit_button(BTN_MUSIC_ON, 30.0f, 3.0f, sx, sy)) { app_set_music_enabled(!app_get_music_enabled()); return 1; }
        return 1;
    }

    // ---- In-Game HUD ----
    if (hit_button(BTN_GUI_MENU, 3.0f, 3.0f, sx, sy)) { g_game.open_win = WIN_YESNO_MENU; return 1; }
    if (hit_button(BTN_GUI_SAVE, 30.0f, 3.0f, sx, sy)) { g_game.open_win = WIN_SAVE; return 1; }
    if (hit_button(BTN_SOUND_ON, 57.0f, 3.0f, sx, sy)) { app_set_sound_enabled(!app_get_sound_enabled()); return 1; }
    if (hit_button(BTN_MUSIC_ON, 84.0f, 3.0f, sx, sy)) { app_set_music_enabled(!app_get_music_enabled()); return 1; }
    if (hit_button(BTN_GUI_ADDMONEY, 112.0f, 453.0f, sx, sy)) { g_game.open_win = WIN_LOAN; return 1; }

    if (hit_sprite(SPR_GUI_CURSOR, 265.0f, 455.0f, sx, sy)) { g_game.mode = MODE_SELECT; return 1; }
    if (hit_sprite(SPR_GUI_BUILD, 313.0f, 455.0f, sx, sy)) { g_game.open_win = WIN_BUILD; g_game.build_cat_selected = 0; return 1; }

    // Tutorial & tip overlay clicks
    if (g_game.tutorial_step <= 0 && g_game.tip_active && g_game.open_win == WIN_NONE) {
        if (hit_rect(sx, sy, 32.0f, 254.0f, 84.0f, 22.0f)) {
            g_game.tip_active = 0;
            return 1;
        }
    }
    if (g_game.tutorial_step > 0) {
        if (g_game.tutorial_step == 5) {
            if (hit_rect(sx, sy, 238.0f, 248.0f, 96.0f, 30.0f)) { g_game.tutorial_step = 0; return 1; }
            if (hit_rect(sx, sy, 366.0f, 248.0f, 96.0f, 30.0f)) { g_game.tutorial_step = 1; return 1; }
            return 1;
        } else {
            if (hit_rect(sx, sy, 204.0f, 108.0f, 56.0f, 22.0f)) {
                g_game.tutorial_step = (g_game.tutorial_step >= 4) ? 0 : g_game.tutorial_step + 1;
                return 1;
            }
            if (hit_rect(sx, sy, 264.0f, 108.0f, 82.0f, 22.0f)) {
                g_game.tutorial_step = 5;
                return 1;
            }
            if (hit_rect(sx, sy, 86.0f, 48.0f, 271.0f, 92.0f)) return 1;
        }
    }
    if (hit_sprite(SPR_GUI_STAFF, 361.0f, 455.0f, sx, sy)) { g_game.open_win = WIN_STAFF; return 1; }
    if (hit_sprite(SPR_GUI_STAT, 409.0f, 455.0f, sx, sy)) { g_game.open_win = WIN_COMMENTS; return 1; }
    if (hit_sprite(SPR_GUI_STATHOTEL, 457.0f, 455.0f, sx, sy)) { g_game.open_win = WIN_STAT; return 1; }
    if (hit_sprite(SPR_GUI_DEL, 505.0f, 455.0f, sx, sy)) { g_game.mode = MODE_DESTROY; return 1; }

    if (hit_sprite(SPR_GUI_ZOOM05, 573.0f, 473.0f, sx, sy)) { game_set_zoom(0.5f); return 1; }
    if (hit_sprite(SPR_GUI_ZOOM1,  613.0f, 473.0f, sx, sy)) { game_set_zoom(1.0f); return 1; }
    if (hit_sprite(SPR_GUI_ZOOM2,  653.0f, 473.0f, sx, sy)) { game_set_zoom(1.5f); return 1; }

    if (hit_sprite(SPR_GUI_PAUSE, 569.0f, 497.0f, sx, sy)) { g_game.speed = 0; return 1; }
    if (hit_sprite(SPR_GUI_TIME1, 599.0f, 497.0f, sx, sy)) { g_game.speed = 1; return 1; }
    if (hit_sprite(SPR_GUI_TIME2, 629.0f, 497.0f, sx, sy)) { g_game.speed = 2; return 1; }
    if (hit_sprite(SPR_GUI_TIME4, 659.0f, 497.0f, sx, sy)) { g_game.speed = 4; return 1; }

    // Block clicks on bottom bar area
    if (sy >= 448.0f || (sy <= 34.0f && sx <= 525.0f)) return 1;

    // World expand-lot buttons
    float lb = game_left_border_x(), rb = game_right_border_x();
    float sx_l = (lb - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
    float sx_r = (rb - g_game.cam_x) * g_game.zoom + STAGE_W * 0.5f;
    float sy_g = (GROUND_Y - g_game.cam_y) * g_game.zoom + STAGE_H * 0.5f;
    if (lb > 240.0f && hit_rect(sx, sy, sx_l - 88.0f, sy_g + 6.0f, 82.0f, 22.0f)) { game_expand_border(1); return 1; }
    if (rb < WORLD_W - 240.0f && hit_rect(sx, sy, sx_r + 6.0f, sy_g + 6.0f, 82.0f, 22.0f)) { game_expand_border(0); return 1; }

    // Right-side Properties Inspector clicks (SelectMode)
    if (g_game.mode == MODE_SELECT && g_game.open_win == WIN_NONE) {
        if (g_game.selected_person > 0) {
            Person *p = game_get_person_by_id(g_game.selected_person);
            if (p && p->kind != PK_GUEST && hit_rect(sx, sy, 466, 70, 225, 263)) {
                if (hit_button(BTN_CLOSE_X, 668, 103, sx, sy)) { g_game.selected_person = -1; game_set_cam_follow(0); return 1; }
                if (!p->fired && hit_rect(sx, sy, 518, 282, 120, 32)) {
                    game_fire_person_by_id(p->id);
                    return 1;
                }
                return 1;
            }
            if (p && p->kind == PK_GUEST && hit_rect(sx, sy, 466, 130, 225, 218)) {
                if (hit_button(BTN_CLOSE_X, 667, 163, sx, sy)) { g_game.selected_person = -1; game_set_cam_follow(0); return 1; }
                return 1;
            }
        } else if (g_game.selected_building > 0) {
            Building *b = game_get_building_by_id(g_game.selected_building);
            if (b) {
                const BuildingDef *d = &g_building_defs[b->type];
                if (d->is_guest_room && hit_rect(sx, sy, 448, 105, 224, 272)) {
                    if (hit_button(BTN_CLOSE_X, 650, 138, sx, sy)) { g_game.selected_building = -1; game_set_cam_follow(0); }
                    else if (hit_rect(sx, sy, 506, 336, 108, 30)) game_destroy_by_id(b->id);
                    return 1;
                }
                if (b->type == BT_RECEPTION && hit_rect(sx, sy, 448, 115, 224, 236)) {
                    if (hit_button(BTN_CLOSE_X, 650, 148, sx, sy)) { g_game.selected_building = -1; game_set_cam_follow(0); }
                    else if (hit_rect(sx, sy, 506, 310, 108, 30)) game_destroy_by_id(b->id);
                    return 1;
                }
                if (d->is_elevator && hit_rect(sx, sy, 448, 97, 224, 272)) {
                    if (hit_button(BTN_CLOSE_X, 650, 130, sx, sy)) { g_game.selected_building = -1; game_set_cam_follow(0); }
                    else if (hit_rect(sx, sy, 464, 322, 92, 30)) {
                        g_game.build_type = b->type;
                        g_game.has_build_type = 1;
                        g_game.mode = MODE_BUILD;
                        game_set_cam_follow(0);
                    } else if (hit_rect(sx, sy, 564, 322, 92, 30)) game_destroy_by_id(b->id);
                    return 1;
                }
                if (!d->is_guest_room && b->type != BT_RECEPTION && !d->is_elevator && hit_rect(sx, sy, 448, 72, 224, 336)) {
                    if (hit_button(BTN_CLOSE_X, 650, 105, sx, sy)) { g_game.selected_building = -1; game_set_cam_follow(0); }
                    else if (hit_rect(sx, sy, 506, 358, 108, 30)) game_destroy_by_id(b->id);
                    return 1;
                }
            }
        }
    }

    // World placement / destroy / select (1:1 SelectMode.as: people checked BEFORE buildings!)
    float wx, wy;
    game_screen_to_world(sx, sy, &wx, &wy);
    if (g_game.mode == MODE_BUILD && g_game.has_build_type) {
        int fl = (wy <= GROUND_Y) ? (int)floorf((GROUND_Y - wy) / FLOOR_H) : -1;
        float snap_w = TILE_W * 2.0f;
        float snap_x = floorf(wx / snap_w) * snap_w;
        game_place_building(g_game.build_type, snap_x, fl);
        return 1;
    }
    if (g_game.mode == MODE_HIRE) {
        int fl = (wy <= GROUND_Y) ? (int)floorf((GROUND_Y - wy) / FLOOR_H) : -1;
        game_place_staff_at(g_game.hire_role, wx, fl);
        return 1;
    }
    if (g_game.mode == MODE_DESTROY) {
        game_destroy_at(wx, wy);
        return 1;
    }
    int pid = game_find_person_at(wx, wy);
    if (pid > 0) {
        g_game.selected_person = pid;
        g_game.selected_building = -1;
        game_set_cam_follow(1);
        return 1;
    }
    g_game.selected_person = -1;
    g_game.selected_building = game_find_building_at(wx, wy);
    game_set_cam_follow(g_game.selected_building > 0 ? 1 : 0);
    return 0;
}

void ui_on_mouse_up(float sx, float sy, int button) {
    (void)sx; (void)sy; (void)button;
}

void ui_on_char(char ch) {
    if (g_game.open_win != WIN_ENTER_NAME) return;
    size_t len = strlen(g_game.name_input);
    if (ch == '\b') {
        if (len > 0) g_game.name_input[len - 1] = '\0';
    } else if (ch == '\r' || ch == '\n') {
        if (len > 0) game_new_hotel(g_game.name_input);
    } else if (ch >= 32 && ch < 127 && len < 26) {
        g_game.name_input[len] = ch;
        g_game.name_input[len + 1] = '\0';
    }
}

void ui_on_key_down(int vk) {
    if (g_game.open_win == WIN_ENTER_NAME) return;
    if (vk == TH_KEY_ESCAPE) {
        if (g_game.open_win != WIN_NONE) g_game.open_win = WIN_NONE;
        else if (g_game.mode != MODE_SELECT) g_game.mode = MODE_SELECT;
        return;
    }
    if (g_game.screen != SCR_GAME) return;
    if (vk == TH_KEY_SPACE) g_game.speed = (g_game.speed == 0) ? 1 : 0;
    else if (vk == '1') g_game.speed = 1;
    else if (vk == '2') g_game.speed = 2;
    else if (vk == '3') g_game.speed = 4;
    else if (vk == 'B') {
        if (g_game.open_win == WIN_BUILD) g_game.open_win = WIN_NONE;
        else { g_game.open_win = WIN_BUILD; g_game.build_cat_selected = 0; }
    }
    else if (vk == 'H') g_game.open_win = (g_game.open_win == WIN_STAFF) ? WIN_NONE : WIN_STAFF;
    else if (vk == 'L') g_game.open_win = (g_game.open_win == WIN_LOAN)  ? WIN_NONE : WIN_LOAN;
    else if (vk == 'X') g_game.mode = (g_game.mode == MODE_DESTROY) ? MODE_SELECT : MODE_DESTROY;
    else if (vk == 'Q') game_set_zoom(g_game.zoom - 0.5f);
    else if (vk == 'E') game_set_zoom(g_game.zoom + 0.5f);
}
