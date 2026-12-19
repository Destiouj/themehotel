#!/usr/bin/env python3
"""
Pack Theme Hotel assets into a single big-endian themehotel.pak archive
for the C99 software renderer and Classic Mac OS 9 (avoids HFS+ 31-char
FSSpec limits, PNG/TTF/WAV decoders, and slow multi-file opens).

Format (all multi-byte integers big-endian):
  Header (16 bytes):
    magic:   "THPK" (4B)
    version: uint32 = 1
    count:   uint32 (number of index entries)
    idx_off: uint32 (byte offset of index table)
  Index entry (20 bytes each, sorted by (kind, id, frame)):
    kind:   uint16  (0=sprite, 1=button, 2=extra, 3=rig_part, 4=dirt, 5=font, 6=sfx)
    id:     uint16
    frame:  uint16
    enc:    uint16  (1=ARGB32 RLE, 2=font atlas, 3=pcm8 mono 22050Hz)
    offset: uint32
    size:   uint32
    w:      uint16  (for images: width; for font: ascent)
    h:      uint16  (for images: height; for font: line_height)

Texture encoding (enc=1, ARGB32 PackBits RLE):
  Stream of packets until w*h pixels decoded:
    ctrl = uint8
    if ctrl < 128: repeat next 4-byte ARGB pixel (ctrl + 1) times
    else:          copy next (ctrl - 127) raw 4-byte ARGB pixels

Font encoding (enc=2, ASCII 32..126 = 95 glyphs):
  95 glyph records:
    w: uint8, h: uint8, advance: uint8, xoff: int8, yoff: int8
    alpha[w * h]: uint8

SFX encoding (enc=3):
  Raw 22050 Hz mono unsigned 8-bit PCM bytes (Mac OS 9 Sound Manager stdSH).
"""
import os
import re
import struct
import sys
import wave
from PIL import Image, ImageFont

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
CPORT = os.path.join(ROOT, "c_port")

CLEAN_OVERRIDES = {
    "SPR_ROOM_SINGLE":    "assets/ui/room_single_clean.png",
    "SPR_ROOM_LUX":       "assets/ui/room_lux_clean.png",
    "SPR_ROOM_LUX_PR":    "assets/ui/room_lux_pr_clean.png",
    "SPR_MAIN_MENU_BACK": "assets/ui/menu_back_clean.png",
    "SPR_BACKGROUND":     "assets/ui/bg_clean.png",
}

SFX_FILES = [
    "assets/audio/build.wav",
    "assets/audio/buy.wav",
    "assets/audio/certify.wav",
    "assets/audio/destroy.wav",
    "assets/audio/wrong.wav",
]

FONT_SIZES = [9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20]


def parse_enum(text, name):
    m = re.search(r"enum\s+" + name + r"\s*\{([^}]*)\}", text, re.S)
    if not m:
        raise RuntimeError("enum not found: " + name)
    vals = {}
    idx = 0
    for line in m.group(1).splitlines():
        line = re.sub(r"//.*", "", line).strip().rstrip(",")
        if not line:
            continue
        if "=" in line:
            k, v = line.split("=", 1)
            k = k.strip()
            idx = int(v.strip(), 0)
        else:
            k = line
        vals[k] = idx
        idx += 1
    return vals


def encode_argb_rle(img):
    """Encode a PIL RGBA image into ARGB32 PackBits RLE bytes."""
    rgba = img.convert("RGBA")
    w, h = rgba.size
    raw = rgba.tobytes()
    # Convert RGBA -> ARGB uint32 tuples quickly using bytes slicing
    n = w * h
    pixels = [None] * n
    for i in range(n):
        j = i * 4
        r, g, b, a = raw[j], raw[j + 1], raw[j + 2], raw[j + 3]
        if a == 0:
            pixels[i] = b"\x00\x00\x00\x00"
        else:
            pixels[i] = bytes((a, r, g, b))

    out = bytearray()
    i = 0
    while i < n:
        # Check for run
        p = pixels[i]
        run = 1
        while i + run < n and run < 128 and pixels[i + run] == p:
            run += 1
        if run >= 2:
            out.append(run - 1)
            out.extend(p)
            i += run
        else:
            start = i
            i += 1
            while i < n and (i - start) < 128:
                if i + 1 < n and pixels[i] == pixels[i + 1]:
                    break
                i += 1
            cnt = i - start
            out.append(127 + cnt)
            for k in range(start, i):
                out.extend(pixels[k])
    return w, h, bytes(out)


def encode_wav_u8_mono(path):
    """Convert PCM WAV (8/16-bit mono/stereo) to 22050Hz mono unsigned 8-bit PCM."""
    w = wave.open(path, "rb")
    ch = w.getnchannels()
    sw = w.getsampwidth()
    sr = w.getframerate()
    frames = w.getnframes()
    data = w.readframes(frames)
    w.close()

    if sw == 2:
        fmt = "<" + str(frames * ch) + "h"
        samples = struct.unpack(fmt, data)
        mono = []
        for i in range(0, len(samples), ch):
            s = sum(samples[i:i + ch]) / float(ch)
            mono.append(s / 32768.0)
    elif sw == 1:
        mono = []
        for i in range(0, len(data), ch):
            s = sum(data[i:i + ch]) / float(ch)
            mono.append((s - 128.0) / 128.0)
    else:
        raise RuntimeError("Unsupported WAV width: " + str(sw))

    # Nearest/linear resample to 22050 if needed
    target_sr = 22050
    if sr != target_sr and len(mono) > 1:
        out_len = max(1, int(round(len(mono) * target_sr / float(sr))))
        rs = []
        for i in range(out_len):
            pos = i * (len(mono) - 1) / float(max(1, out_len - 1))
            i0 = int(pos)
            frac = pos - i0
            i1 = min(i0 + 1, len(mono) - 1)
            rs.append(mono[i0] * (1.0 - frac) + mono[i1] * frac)
        mono = rs

    out = bytearray(len(mono))
    for i, s in enumerate(mono):
        v = int(round(128.0 + s * 127.0))
        if v < 0:
            v = 0
        elif v > 255:
            v = 255
        out[i] = v
    return bytes(out)


def find_font_file(candidates):
    for p in candidates:
        if os.path.isfile(p):
            return p
    return None


def bake_font(font_path, size_px, fake_bold=False):
    font = ImageFont.truetype(font_path, size_px)
    try:
        ascent, descent = font.getmetrics()
    except Exception:
        ascent, descent = size_px, max(2, size_px // 4)
    line_h = max(size_px + 2, ascent + descent)

    out = bytearray()
    for ch_code in range(32, 127):
        ch = chr(ch_code)
        try:
            bbox = font.getbbox(ch)
            adv = int(round(font.getlength(ch)))
        except Exception:
            bbox = (0, 0, size_px // 2, size_px)
            adv = size_px // 2
        if bbox is None:
            bbox = (0, 0, 0, 0)
        x0, y0, x1, y1 = bbox
        gw = max(0, x1 - x0)
        gh = max(0, y1 - y0)
        if fake_bold and gw > 0:
            gw += 1
            adv += 1
        if gw > 255 or gh > 255:
            gw = min(gw, 255)
            gh = min(gh, 255)
        xoff = max(-128, min(127, int(x0)))
        yoff = max(-128, min(127, int(y0)))
        adv_b = max(0, min(255, adv))
        out.extend(struct.pack(">BBBbb", gw, gh, adv_b, xoff, yoff))
        if gw > 0 and gh > 0:
            canvas = Image.new("L", (gw, gh), 0)
            from PIL import ImageDraw
            dr = ImageDraw.Draw(canvas)
            dr.text((-x0, -y0), ch, fill=255, font=font)
            if fake_bold:
                c2 = Image.new("L", (gw, gh), 0)
                dr2 = ImageDraw.Draw(c2)
                dr2.text((-x0 + 1, -y0), ch, fill=255, font=font)
                # Max blend
                b1 = canvas.tobytes()
                b2 = c2.tobytes()
                canvas_bytes = bytes(a if a >= b else b for a, b in zip(b1, b2))
            else:
                canvas_bytes = canvas.tobytes()
            out.extend(canvas_bytes)
    return ascent, line_h, bytes(out)


def main():
    out_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(CPORT, "assets", "themehotel.pak")

    with open(os.path.join(CPORT, "generated", "asset_defs.h"), "r", encoding="utf-8") as f:
        asset_hdr = f.read()
    with open(os.path.join(CPORT, "generated", "char_rig.h"), "r", encoding="utf-8") as f:
        rig_hdr = f.read()
    with open(os.path.join(CPORT, "generated", "room_dirt.h"), "r", encoding="utf-8") as f:
        dirt_hdr = f.read()
    with open(os.path.join(CPORT, "src", "gfx.h"), "r", encoding="utf-8") as f:
        gfx_hdr = f.read()
    with open(os.path.join(CPORT, "src", "gfx.c"), "r", encoding="utf-8") as f:
        gfx_c = f.read()

    spr_enum = parse_enum(asset_hdr, "SpriteId")
    btn_enum = parse_enum(asset_hdr, "ButtonId")
    extra_enum = parse_enum(gfx_hdr, "ExtraTex")
    rig_enum = parse_enum(rig_hdr, "RigPartId")

    entries = []  # list of (kind, id, frame, enc, w, h, data_bytes)

    def add_image(kind, eid, frame, full_path):
        img = Image.open(full_path)
        w, h, rle = encode_argb_rle(img)
        entries.append((kind, eid, frame, 1, w, h, rle))

    # kind=0: Sprites
    spr_count = 0
    for m in re.finditer(r'\[(SPR_[A-Z0-9_]+)\]\s*=\s*\{\s*"([^"]+)",\s*\d+,\s*(\d+),', asset_hdr):
        name, drel, frames = m.group(1), m.group(2), int(m.group(3))
        sid = spr_enum[name]
        for fi in range(frames):
            if name in CLEAN_OVERRIDES and fi == 0:
                p = os.path.join(CPORT, CLEAN_OVERRIDES[name])
            else:
                p = os.path.join(CPORT, drel, "%d.png" % (fi + 1))
            if os.path.isfile(p):
                add_image(0, sid, fi, p)
                spr_count += 1
    print("Packed %d sprite frames" % spr_count)

    # kind=1: Buttons
    btn_count = 0
    btn_names = ["1_up.png", "2_over.png", "3_down.png"]
    for m in re.finditer(r'\[(BTN_[A-Z0-9_]+)\]\s*=\s*\{\s*"([^"]+)",', asset_hdr):
        name, drel = m.group(1), m.group(2)
        bid = btn_enum[name]
        for st in range(3):
            p = os.path.join(CPORT, drel, btn_names[st])
            if not os.path.isfile(p) and st != 0:
                p = os.path.join(CPORT, drel, btn_names[0])
            if os.path.isfile(p):
                add_image(1, bid, st, p)
                btn_count += 1
    print("Packed %d button states" % btn_count)

    # kind=2: Extras
    ext_count = 0
    for m in re.finditer(r'\[(TEX_[A-Z0-9_]+)\]\s*=\s*"([^"]+)"', gfx_c):
        name, rel = m.group(1), m.group(2)
        if name not in extra_enum:
            continue
        p = os.path.join(CPORT, rel)
        if os.path.isfile(p):
            add_image(2, extra_enum[name], 0, p)
            ext_count += 1
    print("Packed %d extra UI textures" % ext_count)

    # kind=3: Character rig parts
    rig_count = 0
    for m in re.finditer(r'\[(PART_[A-Z0-9_]+)\]\s*=\s*\{\s*"([^"]+)",\s*(\d+),', rig_hdr):
        name, drel, frames = m.group(1), m.group(2), int(m.group(3))
        pid = rig_enum[name]
        for fi in range(frames):
            p = os.path.join(CPORT, drel, "%d.png" % (fi + 1))
            if os.path.isfile(p):
                add_image(3, pid, fi, p)
                rig_count += 1
    print("Packed %d rig part frames" % rig_count)

    # kind=4: Room dirt layers
    dirt_count = 0
    for idx, m in enumerate(re.finditer(r'\{\s*"(assets/dirt/[^"]+)",', dirt_hdr)):
        p = os.path.join(CPORT, m.group(1))
        if os.path.isfile(p):
            add_image(4, idx, 0, p)
            dirt_count += 1
    print("Packed %d dirt textures" % dirt_count)

    # kind=5: Pre-baked bitmap fonts (0=Arial, 1=Arial Bold, 2=Cooper Black)
    arial_path = find_font_file([
        os.path.join(ROOT, "dcmp", "fonts", "40_Arial.ttf"),
        "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "C:/Windows/Fonts/arial.ttf",
    ])
    arial_bold_path = find_font_file([
        "C:/Windows/Fonts/arialbd.ttf",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
        arial_path or "",
    ])
    cooper_path = find_font_file([
        os.path.join(ROOT, "dcmp", "fonts", "48_Cooper Black.ttf"),
        "C:/Windows/Fonts/COOPBL.TTF",
        arial_bold_path or "",
    ])
    # Fallback cleanly if SWF-extracted Arial lacks glyphs (test 'Z' and '9')
    def pick_usable(primary, fallbacks):
        for p in [primary] + fallbacks:
            if not p or not os.path.isfile(p):
                continue
            try:
                fnt = ImageFont.truetype(p, 14)
                b = fnt.getbbox("Z")
                if b and b[2] > b[0]:
                    return p
            except Exception:
                continue
        return primary

    f_arial = pick_usable(arial_path, [
        "C:/Windows/Fonts/arial.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
    ])
    f_arial_b = pick_usable(arial_bold_path, [
        "C:/Windows/Fonts/arialbd.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
        f_arial,
    ])
    f_cooper = pick_usable(cooper_path, [
        "C:/Windows/Fonts/COOPBL.TTF",
        os.path.join(ROOT, "dcmp", "fonts", "48_Cooper Black.ttf"),
        f_arial_b,
    ])
    font_specs = [
        (0, f_arial, False),
        (1, f_arial_b, f_arial_b == f_arial),
        (2, f_cooper, False),
    ]
    font_count = 0
    for fidx, fpath, fbold in font_specs:
        if not fpath:
            continue
        for sz in FONT_SIZES:
            asc, lh, blob = bake_font(fpath, sz, fake_bold=fbold)
            entries.append((5, fidx, sz, 2, asc, lh, blob))
            font_count += 1
    print("Packed %d baked font atlases (arial=%s, bold=%s, cooper=%s)" % (
        font_count, os.path.basename(f_arial), os.path.basename(f_arial_b), os.path.basename(f_cooper)))

    # kind=6: SFX PCM 8-bit unsigned mono 22050Hz
    sfx_count = 0
    for i, rel in enumerate(SFX_FILES):
        p = os.path.join(CPORT, rel)
        if os.path.isfile(p):
            pcm = encode_wav_u8_mono(p)
            entries.append((6, i, 0, 3, 22050, 0, pcm))
            sfx_count += 1
    print("Packed %d SFX clips" % sfx_count)

    # Sort index by (kind, id, frame) for binary search in C
    entries.sort(key=lambda e: (e[0], e[1], e[2]))

    header_size = 16
    offset = header_size
    index_bytes = bytearray()
    payload = bytearray()
    for kind, eid, frame, enc, w, h, data in entries:
        index_bytes.extend(struct.pack(">HHHHIIHH", kind, eid, frame, enc, offset, len(data), w, h))
        payload.extend(data)
        offset += len(data)

    idx_off = offset
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "wb") as f:
        f.write(struct.pack(">4sIII", b"THPK", 1, len(entries), idx_off))
        f.write(payload)
        f.write(index_bytes)

    total_mb = (header_size + len(payload) + len(index_bytes)) / (1024.0 * 1024.0)
    print("Wrote %s: %d entries, %.2f MB" % (out_path, len(entries), total_mb))


if __name__ == "__main__":
    main()
