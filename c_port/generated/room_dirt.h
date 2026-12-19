#pragma once
// Auto-generated exact SWF dirt_1..dirt_9 layers for Room/Room_Lux/Room_Lux_Pr

#define DIRT_TEX_COUNT 17
typedef struct DirtTexDef { const char *path; int w, h; float ox, oy; } DirtTexDef;
static const DirtTexDef g_dirt_tex_defs[DIRT_TEX_COUNT] = {
    { "assets/dirt/d_208.png", 24, 11, -0.85f, -0.65f },
    { "assets/dirt/d_210.png", 29, 12, -0.97f, -0.58f },
    { "assets/dirt/d_212.png", 20, 21, -0.68f, -0.57f },
    { "assets/dirt/d_214.png", 4, 3, 24.20f, 1.90f },
    { "assets/dirt/d_216.png", 10, 5, 85.50f, -0.27f },
    { "assets/dirt/d_218.png", 8, 5, -0.62f, 0.18f },
    { "assets/dirt/d_220.png", 14, 5, 48.15f, 0.67f },
    { "assets/dirt/d_222.png", 114, 58, 0.00f, -0.80f },
    { "assets/dirt/d_284.png", 44, 15, 51.48f, -9.62f },
    { "assets/dirt/d_286.png", 134, 4, 34.03f, 1.92f },
    { "assets/dirt/d_288.png", 165, 15, 5.75f, -8.70f },
    { "assets/dirt/d_290.png", 236, 58, -0.30f, -1.05f },
    { "assets/dirt/d_254.png", 96, 14, 315.90f, -7.75f },
    { "assets/dirt/d_256.png", 430, 24, 5.90f, -17.68f },
    { "assets/dirt/d_258.png", 226, 16, 48.25f, -9.62f },
    { "assets/dirt/d_260.png", 17, 15, 153.70f, -8.70f },
    { "assets/dirt/d_262.png", 477, 58, -0.07f, -1.05f },
};

typedef struct RoomDirtSlot { int tex_idx; float tx, ty; } RoomDirtSlot;
static const RoomDirtSlot g_room_dirt_single[9] = {
    [0] = { 6, 13.35f, -11.55f },
    [1] = { 5, 13.50f, -11.05f },
    [2] = { 4, 13.50f, -11.45f },
    [3] = { 3, 13.40f, -11.65f },
    [4] = { 2, 6.35f, -27.25f },
    [5] = { 2, 84.00f, -26.85f },
    [6] = { 0, 55.90f, -17.30f },
    [7] = { 1, 55.90f, -25.35f },
    [8] = { 7, 2.00f, -57.85f },
};
static const RoomDirtSlot g_room_dirt_lux[9] = {
    [0] = { 4, 6.50f, -11.45f },
    [1] = { 10, 6.35f, -11.55f },
    [2] = { 9, 6.50f, -11.50f },
    [3] = { 8, 120.50f, -11.45f },
    [4] = { 2, 69.95f, -26.35f },
    [5] = { 2, 148.10f, -26.35f },
    [6] = { 0, 124.60f, -16.70f },
    [7] = { 1, 122.20f, -25.65f },
    [8] = { 11, 1.05f, -57.90f },
};
static const RoomDirtSlot g_room_dirt_prlux[9] = {
    [0] = { 15, 12.30f, -12.20f },
    [1] = { 14, 12.15f, -12.10f },
    [2] = { 13, 12.45f, -12.35f },
    [3] = { 12, 12.30f, -12.20f },
    [4] = { 2, 160.10f, -26.25f },
    [5] = { 2, 284.75f, -25.85f },
    [6] = { 0, 250.35f, -15.60f },
    [7] = { 1, 250.35f, -23.65f },
    [8] = { 16, 1.65f, -58.25f },
};

