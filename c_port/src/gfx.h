#pragma once

#if defined(_WIN32) && !defined(TH_SOFTWARE_GFX)
#include <windows.h>
#include <GL/gl.h>
#endif
#include "../generated/asset_defs.h"

#define STAGE_W 700.0f
#define STAGE_H 500.0f

#if defined(_WIN32) && !defined(TH_SOFTWARE_GFX)
typedef struct Texture {
    GLuint id;
    int w, h;
    int loaded;
} Texture;
#else
typedef struct Texture {
    unsigned int id; /* index + 1 in software texture cache */
    int w, h;
    int loaded;
} Texture;
#endif

typedef struct UiTexId {
    int dummy;
} UiTexId;

enum ExtraTex {
    TEX_LOGO = 0,
    TEX_GUI_BOTTOM,
    TEX_GUI_TOP,
    TEX_GUI_GUEST,
    TEX_GUI_REPFRAME,
    TEX_BW_PANEL,
    TEX_BW_HAMMER,
    TEX_MM_BTN_UP,
    TEX_MM_BTN_OVER,
    TEX_TUT_HELPER,
    TEX_TUT_BUBBLE,
    TEX_DOOR_GREEN_SINGLE,
    TEX_DOOR_GREEN_LUX,
    TEX_DOOR_GREEN_PRLUX,
    TEX_DOORWAY_SINGLE,
    TEX_DOOR_SINGLE,
    TEX_DOORWAY_LUX,
    TEX_DOOR_LUX,
    TEX_DOORWAY_PRLUX,
    TEX_DOOR_PRLUX,
    TEX_ICON_SAVE,
    TEX_ICON_LOAN,
    TEX_ICON_STAFF,
    TEX_ICON_COMMENT,
    TEX_ICON_STAT,
    TEX_ICON_LOCK,
    TEX_EXTRA_COUNT
};

// Lifecycle
#if defined(_WIN32) && !defined(TH_SOFTWARE_GFX)
int  gfx_init(HWND hwnd);
int  win_vfs_find(const char *path, const unsigned char **out_data, unsigned int *out_sz);
#else
int  gfx_init(const char *pak_path);
int  gfx_init_mem(const unsigned char *data, unsigned int size);
void gfx_sw_set_target(unsigned int *buf, int stride_px);
const unsigned int *gfx_sw_framebuffer(void);
void gfx_sw_save_png_test(const char *path);
#endif
void gfx_shutdown(void);
void gfx_resize(int win_w, int win_h);
void gfx_begin_frame(float r, float g, float b);
void gfx_end_frame(void);

// Coordinate mapping (window client pixels -> 700x500 logical stage)
void gfx_window_to_stage(int wx, int wy, float *sx, float *sy);
void gfx_get_viewport(int *vx, int *vy, int *vw, int *vh);

// Texture loaders (cached, lazy-loaded via GDI+)
Texture *gfx_get_sprite_tex(enum SpriteId id, int frame);
Texture *gfx_get_button_tex(enum ButtonId id, int state); // 0=up, 1=over, 2=down
Texture *gfx_get_extra_tex(enum ExtraTex id);
Texture *gfx_load_png_file(const char *path);

// Drawing primitives (stage coordinates: top-left 0,0 -> bottom-right 700,500)
void gfx_draw_tex(Texture *t, float x, float y, float w, float h, int flip_x,
                  float r, float g, float b, float a);
void gfx_draw_sprite(enum SpriteId id, int frame, float x, float y, float scale_x, float scale_y,
                     float r, float g, float b, float a);
void gfx_draw_sprite_world(enum SpriteId id, int frame, float wx, float wy,
                           float cam_x, float cam_y, float zoom, int flip_x,
                           float r, float g, float b, float a);
void gfx_draw_button(enum ButtonId id, int state, float x, float y, float scale_x, float scale_y, float a);
void gfx_draw_extra(enum ExtraTex id, float x, float y, float w, float h, float a);

void gfx_fill_rect(float x, float y, float w, float h, float r, float g, float b, float a);
void gfx_fill_gradient_v(float x, float y, float w, float h,
                         float r0, float g0, float b0, float a0,
                         float r1, float g1, float b1, float a1);
void gfx_fill_gradient_h(float x, float y, float w, float h,
                         float r0, float g0, float b0, float a0,
                         float r1, float g1, float b1, float a1);
void gfx_stroke_rect(float x, float y, float w, float h, float thickness, float r, float g, float b, float a);
void gfx_fill_round_rect(float x, float y, float w, float h, float radius, float r, float g, float b, float a);
void gfx_draw_line(float x1, float y1, float x2, float y2, float thickness, float r, float g, float b, float a);
void gfx_draw_line_grad(float x1, float y1, float x2, float y2, float thickness,
                        float r0, float g0, float b0, float a0,
                        float r1, float g1, float b1, float a1);
void gfx_fill_circle(float cx, float cy, float radius, float r, float g, float b, float a);

// Scissor clipping in stage coordinates
void gfx_push_clip(float x, float y, float w, float h);
void gfx_pop_clip(void);

// Text rendering (GDI+ TTF with small LRU texture cache)
// align: 0=left, 1=center, 2=right
void gfx_draw_text(const char *text, float x, float y, float size_px, const char *font_name,
                   int bold, unsigned int rgba, int align, unsigned int outline_rgba);
void gfx_draw_text_wrapped(const char *text, float x, float y, float max_w, float size_px,
                           const char *font_name, int bold, unsigned int rgba, int align);
void gfx_draw_text_world(const char *text, float wx, float wy, float cam_x, float cam_y, float zoom,
                         float size_px, unsigned int rgba, unsigned int outline_rgba);

// 1:1 SWF modular character rig (hair, torso, head, legs, arm, bag, hoover)
typedef struct CharLook {
    int hair;    // 0..34
    int torso;   // 0..25
    int head;    // 0..2
    int leg;     // 0..7
    int bag;     // 0..10
    int has_bag; // 0/1
} CharLook;

// rig_kind: 0=walk (20f), 1=maid walk with hoover (20f), 2=idle (1f)
void gfx_draw_char_rig(int rig_kind, int frame, const CharLook *look,
                       float x, float y, float scale, int flip_x, float alpha);
void gfx_draw_char_rig_tint(int rig_kind, int frame, const CharLook *look,
                            float x, float y, float scale, int flip_x,
                            float r, float g, float b, float alpha);

// Exact 1:1 RoomGraphic.as dirt_1..dirt_9 overlay (room_tier: 0=Single, 1=Lux, 2=PrLux)
void gfx_draw_room_dirt(int room_tier, int dirt_level, float wx, float wy,
                        float cam_x, float cam_y, float zoom);
