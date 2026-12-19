#!/usr/bin/env python3
"""
Generate c_port/generated/asset_defs.h and convert SFX MP3 -> WAV using ffmpeg.
Computes exact SWF registration-point origins (ox, oy) from theme-hotel-12688fdd9.swf
so every sprite and button aligns 1:1 with the original Flash game.
"""
import json
import os
import subprocess
from PIL import Image

OUT_H = os.path.join("c_port", "generated", "asset_defs.h")
AUDIO_DIR = os.path.join("c_port", "assets", "audio")
os.makedirs(AUDIO_DIR, exist_ok=True)
os.makedirs(os.path.dirname(OUT_H), exist_ok=True)

m = json.load(open(os.path.join("c_port", "generated", "swf_meta.json"), "r", encoding="utf-8"))
sp_dirs = {d.split("_")[1]: d for d in os.listdir("dcmp/sprites") if d.startswith("DefineSprite_")}
bt_dirs = {d.split("_")[1]: d for d in os.listdir("dcmp/buttons") if d.startswith("DefineButton2_")}

# Compute exact SWF bounds recursively
bounds_memo = {}


def transform_rect(r, mat):
    sx, r0, r1, sy, tx, ty = mat
    pts = [(r[0], r[1]), (r[2], r[1]), (r[0], r[3]), (r[2], r[3])]
    xs = [sx * x + r1 * y + tx for x, y in pts]
    ys = [r0 * x + sy * y + ty for x, y in pts]
    return [min(xs), min(ys), max(xs), max(ys)]


def get_bounds(cid):
    if cid in bounds_memo:
        return bounds_memo[cid]
    k = str(cid)
    res = None
    if k in m["shapes"]:
        res = m["shapes"][k]["bounds"]
    elif k in m["editTexts"]:
        res = m["editTexts"][k]["bounds"]
    elif k in m["sprites"]:
        sp = m["sprites"][k]
        placed = {}
        u = None
        for fr in sp["frames"]:
            for op in fr:
                if op["op"] == "remove":
                    placed.pop(op["depth"], None)
                else:
                    d = op["depth"]
                    prev = placed.get(d, {})
                    c = op.get("charId", prev.get("charId"))
                    mat = op.get("matrix", prev.get("matrix", [1, 0, 0, 1, 0, 0]))
                    if c is not None:
                        placed[d] = {"charId": c, "matrix": mat}
                        cb = get_bounds(c)
                        if cb:
                            tb = transform_rect(cb, mat)
                            u = tb if u is None else [min(u[0], tb[0]), min(u[1], tb[1]), max(u[2], tb[2]), max(u[3], tb[3])]
        res = u
    elif k in m["buttons"]:
        u = None
        for rec in m["buttons"][k]["records"]:
            if not rec["states"]["up"] and not rec["states"]["over"] and not rec["states"]["down"]:
                continue
            cb = get_bounds(rec["charId"])
            if cb:
                tb = transform_rect(cb, rec["matrix"])
                u = tb if u is None else [min(u[0], tb[0]), min(u[1], tb[1]), max(u[2], tb[2]), max(u[3], tb[3])]
        res = u
    bounds_memo[cid] = res
    return res


def get_png_size(path):
    with Image.open(path) as im:
        return im.width, im.height


# Convert SFX MP3s to WAV (22050Hz stereo PCM 16-bit) for instant zero-latency PlaySound
sfx_map = {
    "build": "512_Hotel.Sounds.Build_Hotel.Sounds.Build.mp3",
    "buy": "514_Hotel.Sounds.Buy_Hotel.Sounds.Buy.mp3",
    "certify": "511_Hotel.Sounds.Certify_Hotel.Sounds.Certify.mp3",
    "destroy": "513_Hotel.Sounds.Destroy_Hotel.Sounds.Destroy.mp3",
    "wrong": "515_Hotel.Sounds.Wrong_Hotel.Sounds.Wrong.mp3",
}
for name, fn in sfx_map.items():
    src = os.path.join("dcmp", "sounds", fn)
    dst = os.path.join(AUDIO_DIR, f"{name}.wav")
    if os.path.exists(src) and not os.path.exists(dst):
        subprocess.run(
            ["ffmpeg", "-y", "-loglevel", "error", "-i", src, "-ar", "22050", "-ac", "2", dst],
            check=True,
        )
        print(f"Converted {name}.wav ({os.path.getsize(dst)/1024:.1f} KB)")

# Resource logical name -> SWF symbol name
sprite_entries = [
    ("SPR_BACKGROUND", "Hotel.Objects.background"),
    ("SPR_GROUND", "Hotel.Objects.ground"),
    ("SPR_CORRIDOR", "Hotel.Objects.Corridor"),
    ("SPR_RECEPTION", "Hotel.Objects.Reception"),
    ("SPR_ROOM_SINGLE", "Hotel.Objects.Room_Single"),
    ("SPR_ROOM_LUX", "Hotel.Objects.Room_Lux"),
    ("SPR_ROOM_LUX_PR", "Hotel.Objects.Room_Lux_Pr"),
    ("SPR_LAUNDRY", "Hotel.Objects.Laundry"),
    ("SPR_CAFE", "Hotel.Objects.Resto"),
    ("SPR_ROOF_CAFE", "Hotel.Objects.Resto_roof"),
    ("SPR_RESTAURANT", "Hotel.Objects.Resto_lux"),
    ("SPR_ARCADE", "Hotel.Objects.autoplay"),
    ("SPR_GYM", "Hotel.Objects.sport_hole"),
    ("SPR_INTERNET", "Hotel.Objects.Internet_cafe"),
    ("SPR_BOWLING", "Hotel.Objects.Bouling"),
    ("SPR_BEAUTY", "Hotel.Objects.Beauty_saloon"),
    ("SPR_CINEMA", "Hotel.Objects.Kino"),
    ("SPR_POOL", "Hotel.Objects.Waterpool"),
    ("SPR_DISCO", "Hotel.Objects.bar"),
    ("SPR_ELEV_CABIN_5", "Hotel.Objects.Elevator_small"),
    ("SPR_ELEV_SHAFT_5", "Hotel.Objects.Elevator_shaft_small"),
    ("SPR_ELEV_CABIN_10", "Hotel.Objects.Elevator"),
    ("SPR_ELEV_SHAFT_10", "Hotel.Objects.Elevator_shaft"),
    ("SPR_ELEV_CABIN_STAFF", "Hotel.Objects.Elevator_for_personal"),
    ("SPR_ELEV_SHAFT_STAFF", "Hotel.Objects.Elevator_shaft_for_personal"),
    ("SPR_ELEV_CONSOLE", "Hotel.Objects.Elevator_Console"),
    ("SPR_ANIM_WALK", "Hotel.Objects.Anim_Walk"),
    ("SPR_ANIM_IDLE", "Hotel.Objects.Anim_Idle"),
    ("SPR_ANIM_EAT", "Hotel.Objects.Anim_Eat"),
    ("SPR_ANIM_DANCE_A", "Hotel.Objects.Anim_Dance_A"),
    ("SPR_ANIM_DANCE_B", "Hotel.Objects.Anim_Dance_B"),
    ("SPR_ANIM_GYM", "Hotel.Objects.Anim_Gym"),
    ("SPR_ANIM_BOWL", "Hotel.Objects.Anim_Bowling"),
    ("SPR_ANIM_MAID", "Hotel.Objects.Anim_Walk_Maid"),
    ("SPR_ANIM_MANAGER", "Hotel.Objects.Anim_Manager"),
    ("SPR_ANIM_POOL", "Hotel.Objects.Anim_Pool"),
    ("SPR_ANIM_CINEMA", "Hotel.Objects.Anim_Cinema"),
    ("SPR_ANIM_RUN", "Hotel.Objects.Anim_Run"),
    ("SPR_ANIM_MONEY", "Hotel.Objects.Anim_Money"),
    ("SPR_NO_MONEY", "Hotel.Objects.Not_Enough_Money"),
    ("SPR_CANT_BUILD", "Hotel.Objects.Cant_Build"),
    ("SPR_MAIN_MENU_BACK", "Hotel.Objects.Main_Menu_Back"),
    ("SPR_MAIN_MENU_FULL", "Hotel.Objects.Main_Menu"),
    ("SPR_MENU_BOX", "Hotel.Objects.Build_Window_inst_for_main_menu"),
    ("SPR_GUI_FULL", "Hotel.Objects.GUI"),
    ("SPR_BUILD_WIN", "Hotel.Objects.Build_Window"),
    ("SPR_STAFF_WIN", "Hotel.Objects.Staff_Window"),
    ("SPR_LOAN_WIN", "Hotel.Objects.Loan_Window"),
    ("SPR_STAT_WIN", "Hotel.Objects.Stat_Window"),
    ("SPR_STARS_WIN", "Hotel.Objects.Stars_Window"),
    ("SPR_COMMENTS_WIN", "Hotel.Objects.Comments"),
    ("SPR_SAVE_WIN", "Hotel.Objects.Save_Window"),
    ("SPR_LOAD_WIN", "Hotel.Objects.Save_Load_Window"),
    ("SPR_CREDITS_WIN", "Hotel.Objects.Credits_Window"),
    ("SPR_WIN_WIN", "Hotel.Objects.Win_Window"),
    ("SPR_YESNO_WIN", "Hotel.Objects.Yes_No_Window"),
    ("SPR_ENTERNAME_WIN", "Hotel.Objects.Enter_Name_Window"),
    ("SPR_DESTROY_ROOM", "Hotel.Objects.Destroy_Room"),
    ("SPR_ELEV_ADD", "Hotel.Objects.Elevator_Add"),
    ("SPR_NEW_ROOM", "Hotel.Objects.New_Room"),
]

# Also direct sprite IDs for GUI controls (multi-frame 4-state buttons & bars)
id_sprites = [
    ("SPR_GUI_ZOOM05", 639),
    ("SPR_GUI_ZOOM1", 644),
    ("SPR_GUI_ZOOM2", 649),
    ("SPR_GUI_TIME1", 655),
    ("SPR_GUI_TIME2", 660),
    ("SPR_GUI_TIME4", 665),
    ("SPR_GUI_PAUSE", 670),
    ("SPR_GUI_REPBAR", 673),
    ("SPR_GUI_CURSOR", 701),
    ("SPR_GUI_BUILD", 708),
    ("SPR_GUI_STAFF", 715),
    ("SPR_GUI_STAT", 721),
    ("SPR_GUI_STATHOTEL", 733),
    ("SPR_GUI_DEL", 728),
    ("SPR_GUI_STARS", 574),
    ("SPR_GUI_SMALLBAR", 751),
    ("SPR_GUI_AUTOSAVE", 753),
    ("SPR_BW_TEXTBACK", 1131),
    ("SPR_BW_FRAME", 1139),
]

# DefineButton2 controls
buttons = [
    ("BTN_MM_NEW", 522),
    ("BTN_MM_LOAD", 527),
    ("BTN_MM_MORE", 532),
    ("BTN_MM_CREDITS", 537),
    ("BTN_SOUND_OFF", 543),
    ("BTN_MUSIC_OFF", 547),
    ("BTN_SOUND_ON", 551),
    ("BTN_MUSIC_ON", 555),
    ("BTN_GUI_MENU", 686),
    ("BTN_GUI_SAVE", 690),
    ("BTN_GUI_ADDMONEY", 694),
    ("BTN_CLOSE_X", 57),
    # Build window category tabs
    ("BTN_BW_ROOMS", 1141),
    ("BTN_BW_SERVICE", 1145),
    ("BTN_BW_FOOD", 1150),
    ("BTN_BW_ELEV", 1166),
    ("BTN_BW_HEALTH", 1159),
    ("BTN_BW_ENT", 1155),
    # Build window item buttons
    ("BTN_BW_STANDARD", 1120),
    ("BTN_BW_LUX", 1124),
    ("BTN_BW_PRLUX", 1128),
    ("BTN_BW_RECEPTION", 1105),
    ("BTN_BW_LAUNDRY", 1109),
    ("BTN_BW_INTERNET", 1114),
    ("BTN_BW_CAFE", 1090),
    ("BTN_BW_ROOFCAFE", 1099),
    ("BTN_BW_RESTAURANT", 1095),
    ("BTN_BW_ELEV5", 1074),
    ("BTN_BW_ELEVSTAFF", 1083),
    ("BTN_BW_ELEV10", 1078),
    ("BTN_BW_GYM", 1060),
    ("BTN_BW_BEAUTY", 1064),
    ("BTN_BW_POOL", 1068),
    ("BTN_BW_ARCADE", 1039),
    ("BTN_BW_BOWLING", 1049),
    ("BTN_BW_CINEMA", 1054),
    ("BTN_BW_BAR", 1044),
]

lines = []
lines.append("#pragma once")
lines.append("// Auto-generated by tools/gen_assets.py from theme-hotel-12688fdd9.swf + dcmp/")
lines.append("")
lines.append("typedef struct SpriteDef {")
lines.append("    const char *dir;")
lines.append("    int char_id;")
lines.append("    int frames;")
lines.append("    int w, h;")
lines.append("    float ox, oy; // SWF bounds min (offset of PNG top-left from symbol registration point 0,0)")
lines.append("} SpriteDef;")
lines.append("")
lines.append("typedef struct ButtonDef {")
lines.append("    const char *dir;")
lines.append("    int char_id;")
lines.append("    int w, h;")
lines.append("    float ox, oy;")
lines.append("} ButtonDef;")
lines.append("")

all_sprites = [(en, m["symbols"][sym]) for en, sym in sprite_entries] + id_sprites

lines.append("enum SpriteId {")
for en, _ in all_sprites:
    lines.append(f"    {en},")
lines.append("    SPR_COUNT")
lines.append("};")
lines.append("")

lines.append("static const SpriteDef g_sprite_defs[SPR_COUNT] = {")
for en, cid in all_sprites:
    d = sp_dirs[str(cid)]
    full_dir = os.path.join("dcmp", "sprites", d)
    pngs = [f for f in os.listdir(full_dir) if f.endswith(".png")]
    fcnt = len(pngs)
    w, h = get_png_size(os.path.join(full_dir, "1.png"))
    b = get_bounds(cid) or [0, 0, w, h]
    # Center adjustment: if FFDec padded slightly (e.g. strokes/filters), keep top-left aligned relative to SWF bbox
    bw = b[2] - b[0]
    bh = b[3] - b[1]
    ox = b[0] - (w - bw) * 0.5
    oy = b[1] - (h - bh) * 0.5
    rel = f"../dcmp/sprites/{d}"
    lines.append(f'    [{en}] = {{ "{rel}", {cid}, {fcnt}, {w}, {h}, {ox:.2f}f, {oy:.2f}f }},')
lines.append("};")
lines.append("")

lines.append("enum ButtonId {")
for en, _ in buttons:
    lines.append(f"    {en},")
lines.append("    BTN_COUNT")
lines.append("};")
lines.append("")

lines.append("static const ButtonDef g_button_defs[BTN_COUNT] = {")
for en, cid in buttons:
    d = bt_dirs[str(cid)]
    full_dir = os.path.join("dcmp", "buttons", d)
    w, h = get_png_size(os.path.join(full_dir, "1_up.png"))
    b = get_bounds(cid) or [0, 0, w, h]
    bw = b[2] - b[0]
    bh = b[3] - b[1]
    ox = b[0] - (w - bw) * 0.5
    oy = b[1] - (h - bh) * 0.5
    rel = f"../dcmp/buttons/{d}"
    lines.append(f'    [{en}] = {{ "{rel}", {cid}, {w}, {h}, {ox:.2f}f, {oy:.2f}f }},')
lines.append("};")
lines.append("")

# Check dirt/smoke or any extra? We'll draw clean dynamic dirt overlays & particles or load later.
with open(OUT_H, "w", encoding="utf-8") as f:
    f.write("\n".join(lines) + "\n")

print(f"Wrote {OUT_H}: {len(all_sprites)} sprites, {len(buttons)} buttons")
