/* Theme Hotel: 1:1 native C99 port for PowerPC Mac OS 9.1-9.2.2 (Retro68).
 * Uses QuickDraw GWorld (700x500 k32ARGBPixelFormat) + Sound Manager PCM. */
#include <Multiverse.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "gfx.h"
#include "game.h"
#include "ui.h"
#include "../os9/version.h"

extern int gfx_sw_load_sfx(int sfx_id, unsigned char **out_pcm, unsigned int *out_len);

static const unsigned char kEmbeddedPak[] = {
#embed "../assets/themehotel.pak"
};

enum {
    kWinW = 700,
    kWinH = 500,
    kMenuApple = 128,
    kMenuFile  = 129,
    kFileQuit  = 1,
    kSfxCount  = 5
};

static int         g_running = 1;
static WindowPtr   g_win = NULL;
static GWorldPtr   g_gw = NULL;
static int         g_gw_depth = 32; /* matches screen depth (16 or 32) for fast CopyBits */
static int         g_sound_on = 1;
static int         g_music_on = 0;

static SndChannelPtr  g_snd_chan = NULL;
static unsigned char *g_sfx_pcm[kSfxCount];
static unsigned int   g_sfx_len[kSfxCount];
static SoundHeader    g_sfx_hdr[kSfxCount];

static int g_mouse_down = 0;
static float g_mouse_sx = 0.0f, g_mouse_sy = 0.0f;
static int g_pan_drag = 0;
static float g_pan_last_x = 0.0f, g_pan_last_y = 0.0f;

static void init_sound(void) {
    if (SndNewChannel(&g_snd_chan, sampledSynth, 0, NULL) != noErr) {
        g_snd_chan = NULL;
        return;
    }
    for (int i = 0; i < kSfxCount; i++) {
        if (gfx_sw_load_sfx(i, &g_sfx_pcm[i], &g_sfx_len[i])) {
            memset(&g_sfx_hdr[i], 0, sizeof(SoundHeader));
            g_sfx_hdr[i].samplePtr = (Ptr)g_sfx_pcm[i];
            g_sfx_hdr[i].length = g_sfx_len[i];
            g_sfx_hdr[i].sampleRate = (UnsignedFixed)0x56220000u; /* 22050 Hz */
            g_sfx_hdr[i].encode = stdSH;
            g_sfx_hdr[i].baseFrequency = 60; /* kMiddleC */
        }
    }
}

static void shutdown_sound(void) {
    if (g_snd_chan) {
        SndDisposeChannel(g_snd_chan, true);
        g_snd_chan = NULL;
    }
    for (int i = 0; i < kSfxCount; i++) {
        if (g_sfx_pcm[i]) { free(g_sfx_pcm[i]); g_sfx_pcm[i] = NULL; }
    }
}

void app_play_sfx(SfxId id) {
    if (!g_sound_on || !g_snd_chan || (int)id < 0 || (int)id >= kSfxCount) return;
    if (!g_sfx_pcm[id] || g_sfx_len[id] == 0) return;
    SndCommand cmd;
    cmd.cmd = quietCmd;
    cmd.param1 = 0;
    cmd.param2 = 0;
    SndDoImmediate(g_snd_chan, &cmd);
    cmd.cmd = bufferCmd;
    cmd.param1 = 0;
    cmd.param2 = (long)&g_sfx_hdr[id];
    SndDoImmediate(g_snd_chan, &cmd);
}

void app_play_music(int level_music) {
    (void)level_music;
}

void app_set_sound_enabled(int on) { g_sound_on = on ? 1 : 0; }
int  app_get_sound_enabled(void)   { return g_sound_on; }
void app_set_music_enabled(int on) { g_music_on = on ? 1 : 0; }
int  app_get_music_enabled(void)   { return g_music_on; }

static int mac_key_down(const unsigned char km[16], unsigned short keycode) {
    return (km[keycode >> 3] & (1u << (keycode & 7))) != 0;
}

static void present_gworld(void) {
    if (!g_win || !g_gw) return;
    PixMapHandle pm = GetGWorldPixMap(g_gw);
    if (!pm) return;
    GrafPtr old_port;
    GetPort(&old_port);
    SetPort(g_win);
    Rect r;
    SetRect(&r, 0, 0, kWinW, kWinH);
    CopyBits((BitMap *)*pm, &g_win->portBits, &r, &r, srcCopy, NULL);
    SetPort(old_port);
}

static void render_and_blit_frame(void) {
    if (!g_win || !g_gw) return;
    PixMapHandle pm = GetGWorldPixMap(g_gw);
    if (!pm) return;
    if (!LockPixels(pm)) return;

    unsigned char *base = (unsigned char *)GetPixBaseAddr(pm);
    long row_bytes = (long)((*pm)->rowBytes & 0x3FFF);
    if (g_gw_depth == 32 && base) {
        /* Zero-copy: render straight into the locked 32-bit GWorld PixMap! */
        gfx_sw_set_target((unsigned int *)base, (int)(row_bytes >> 2));
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(g_mouse_sx, g_mouse_sy, g_mouse_down);
        gfx_end_frame();
        gfx_sw_set_target(NULL, 0);
    } else {
        /* 16-bit screen: render ARGB32 then convert to BE RGB555 so CopyBits is 16->16 raw DMA */
        gfx_sw_set_target(NULL, 0);
        gfx_begin_frame(0.32f, 0.67f, 0.96f);
        ui_render(g_mouse_sx, g_mouse_sy, g_mouse_down);
        gfx_end_frame();
        const unsigned int *fb = gfx_sw_framebuffer();
        if (base && fb) {
            for (int y = 0; y < kWinH; y++) {
                const unsigned int *src = fb + y * kWinW;
                unsigned short *dst = (unsigned short *)(base + (long)y * row_bytes);
                for (int x = 0; x < kWinW; x++) {
                    unsigned int p = src[x];
                    dst[x] = (unsigned short)(((p >> 9) & 0x7C00u) | ((p >> 6) & 0x03E0u) | ((p >> 3) & 0x001Fu));
                }
            }
        }
    }
    UnlockPixels(pm);
    present_gworld();
}

static void handle_menu(long menu_res) {
    short menu_id = (short)(((unsigned long)menu_res >> 16) & 0xFFFFu);
    short item = (short)((unsigned long)menu_res & 0xFFFFu);
    if (menu_id == kMenuApple) {
        if (item == 1) {
            Str255 ver;
            const char *vs = THEMEHOTEL_VERSION;
            size_t len = strlen(vs);
            if (len > 250) len = 250;
            ver[0] = (unsigned char)len;
            memcpy(ver + 1, vs, len);
            ParamText(ver, (ConstStringPtr)"\p", (ConstStringPtr)"\p", (ConstStringPtr)"\p");
            Alert(138, NULL);
        } else {
            Str255 name;
            GetMenuItemText(GetMenuHandle(kMenuApple), item, name);
            OpenDeskAcc(name);
        }
    } else if (menu_id == kMenuFile) {
        if (item == kFileQuit) g_running = 0;
    }
    HiliteMenu(0);
}

static void handle_key(const EventRecord *ev) {
    unsigned char ch = (unsigned char)(ev->message & charCodeMask);
    unsigned short kc = (unsigned short)((ev->message & keyCodeMask) >> 8);
    if (ev->modifiers & cmdKey) {
        long m = MenuKey((short)ch);
        if (((unsigned long)m >> 16) != 0) { handle_menu(m); return; }
    }
    if (g_game.open_win == WIN_ENTER_NAME) {
        if (ch == 8 || kc == 0x33) ui_on_char('\b');
        else if (ch == 13 || ch == 3) ui_on_char('\r');
        else if (ch >= 32 && ch < 127) ui_on_char((char)ch);
        return;
    }
    if (kc == 0x35) { ui_on_key_down(TH_KEY_ESCAPE); return; }
    if (ch == ' ')  { ui_on_key_down(TH_KEY_SPACE); return; }
    if (ch >= 'a' && ch <= 'z') ch = (unsigned char)(ch - 32);
    ui_on_key_down((int)ch);
}

static void update_mouse_pos(void) {
    GrafPtr old_port;
    GetPort(&old_port);
    SetPort(g_win);
    Point pt;
    GetMouse(&pt);
    SetPort(old_port);
    g_mouse_sx = (float)pt.h;
    g_mouse_sy = (float)pt.v;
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
}

static void show_error_alert(const char *msg) {
    Str255 pmsg;
    size_t len = strlen(msg);
    if (len > 250) len = 250;
    pmsg[0] = (unsigned char)len;
    memcpy(pmsg + 1, msg, len);
    ParamText(pmsg, (ConstStringPtr)"\p", (ConstStringPtr)"\p", (ConstStringPtr)"\p");
    StopAlert(132, NULL);
}

int main(void) {
    InitGraf(&qd.thePort);
    InitFonts();
    InitWindows();
    InitMenus();
    TEInit();
    InitDialogs(NULL);
    InitCursor();

    Handle mbar = GetNewMBar(128);
    if (mbar) {
        SetMenuBar(mbar);
        AppendResMenu(GetMenuHandle(kMenuApple), 'DRVR');
        DrawMenuBar();
    }

    if (!gfx_init_mem(kEmbeddedPak, (unsigned int)sizeof(kEmbeddedPak))) {
        show_error_alert("Failed to initialize embedded Theme Hotel assets.");
        return 1;
    }

    Rect bounds;
    SetRect(&bounds, 0, 0, kWinW, kWinH);
    g_gw_depth = 32;
    {
        GDHandle main_gd = GetMainDevice();
        if (main_gd && *main_gd && (*main_gd)->gdPMap && *(*main_gd)->gdPMap) {
            short scr_depth = (*(*main_gd)->gdPMap)->pixelSize;
            if (scr_depth == 16) g_gw_depth = 16;
        }
    }
    if (NewGWorld(&g_gw, (short)g_gw_depth, &bounds, NULL, NULL, 0) != noErr || !g_gw) {
        g_gw_depth = 32;
        if (NewGWorld(&g_gw, 32, &bounds, NULL, NULL, 0) != noErr || !g_gw) {
            show_error_alert("Failed to allocate 700x500 GWorld.");
            gfx_shutdown();
            return 1;
        }
    }

    short scr_w = qd.screenBits.bounds.right - qd.screenBits.bounds.left;
    short scr_h = qd.screenBits.bounds.bottom - qd.screenBits.bounds.top;
    short wx = (scr_w > kWinW) ? (short)((scr_w - kWinW) / 2) : 20;
    short wy = (scr_h > kWinH + 40) ? (short)((scr_h - kWinH) / 2 + 12) : 44;
    Rect wr;
    SetRect(&wr, wx, wy, (short)(wx + kWinW), (short)(wy + kWinH));
    g_win = NewCWindow(NULL, &wr, (ConstStringPtr)"\pTheme Hotel", true, noGrowDocProc,
                       (WindowPtr)-1, true, 0);
    if (!g_win) {
        DisposeGWorld(g_gw);
        gfx_shutdown();
        return 1;
    }

    init_sound();
    game_init();
    /* Skip Web Audio preloader prompt only if no SFX available */
    unsigned long last_tick = TickCount();

    while (g_running) {
        EventRecord ev;
        unsigned long elapsed = TickCount() - last_tick;
        /* Cap to 30 fps (2 ticks @ 60Hz) and yield cooperatively to OS 9 when ahead */
        unsigned long sleep_ticks = (elapsed < 2u) ? 1u : 0u;
        while (WaitNextEvent(everyEvent, &ev, sleep_ticks, NULL)) {
            sleep_ticks = 0u;
            switch (ev.what) {
            case mouseDown: {
                WindowPtr hit_win;
                short part = FindWindow(ev.where, &hit_win);
                if (part == inMenuBar) {
                    handle_menu(MenuSelect(ev.where));
                } else if (part == inSysWindow) {
                    SystemClick(&ev, hit_win);
                } else if (part == inDrag && hit_win == g_win) {
                    Rect limit = qd.screenBits.bounds;
                    InsetRect(&limit, 4, 4);
                    DragWindow(hit_win, ev.where, &limit);
                } else if (part == inGoAway && hit_win == g_win) {
                    if (TrackGoAway(hit_win, ev.where)) g_running = 0;
                } else if (part == inContent && hit_win == g_win) {
                    SelectWindow(g_win);
                    update_mouse_pos();
                    g_mouse_down = 1;
                    /* Option-drag or Control-drag pans camera on 1-button Mac mouse */
                    if ((ev.modifiers & (optionKey | ControlKey)) && g_game.screen == SCR_GAME) {
                        g_pan_drag = 1;
                        g_pan_last_x = g_mouse_sx;
                        g_pan_last_y = g_mouse_sy;
                    } else {
                        ui_on_mouse_down(g_mouse_sx, g_mouse_sy, 0);
                    }
                }
                break;
            }
            case mouseUp:
                g_mouse_down = 0;
                g_pan_drag = 0;
                update_mouse_pos();
                ui_on_mouse_up(g_mouse_sx, g_mouse_sy, 0);
                break;
            case keyDown:
            case autoKey:
                handle_key(&ev);
                break;
            case updateEvt:
                if ((WindowPtr)ev.message == g_win) {
                    BeginUpdate(g_win);
                    present_gworld();
                    EndUpdate(g_win);
                }
                break;
            default:
                break;
            }
        }

        unsigned long now = TickCount();
        if (now - last_tick < 2u) continue; /* hold 30 fps cap */
        float dt = (float)(now - last_tick) / 60.0f;
        last_tick = now;
        if (dt > 0.1f) dt = 0.1f;

        update_mouse_pos();

        /* Smooth held-key camera panning (WASD / Arrow keys) */
        if (g_game.screen == SCR_GAME && g_game.open_win == WIN_NONE) {
            unsigned char km[16];
            GetKeys(km);
            float pan_spd = 420.0f / g_game.zoom;
            int moved = 0;
            if (mac_key_down(km, 0x7B) || mac_key_down(km, 0x00)) { g_game.cam_x -= pan_spd * dt; moved = 1; } /* Left / A */
            if (mac_key_down(km, 0x7C) || mac_key_down(km, 0x02)) { g_game.cam_x += pan_spd * dt; moved = 1; } /* Right / D */
            if (mac_key_down(km, 0x7E) || mac_key_down(km, 0x0D)) { g_game.cam_y -= pan_spd * dt; moved = 1; } /* Up / W */
            if (mac_key_down(km, 0x7D) || mac_key_down(km, 0x01)) { g_game.cam_y += pan_spd * dt; moved = 1; } /* Down / S */
            if (moved) {
                game_set_cam_follow(0);
                game_clamp_camera();
            }
        }

        game_update(dt);
        render_and_blit_frame();
    }

    shutdown_sound();
    if (g_win) DisposeWindow(g_win);
    if (g_gw) DisposeGWorld(g_gw);
    gfx_shutdown();
    return 0;
}
