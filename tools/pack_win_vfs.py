#!/usr/bin/env python3
"""
Pack original lossless Windows assets (PNGs, TTFs, 16-bit stereo WAVs, MP3s)
byte-for-byte into a single uncompressed RCDATA archive (win_assets.bin) for
embedding inside ThemeHotel.exe. Zero recompression, zero quality loss.

Format (little-endian):
  Header (12 bytes):
    magic:   "THWV" (4B)
    version: uint32 = 1
    count:   uint32
  Index (count entries, sorted by path):
    path_len: uint16
    path:     UTF-8 bytes (normalized with '/')
    offset:   uint32
    size:     uint32
  Payload: raw original file bytes
"""
import os
import re
import struct
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
CPORT = os.path.join(ROOT, "c_port")

CLEAN_OVERRIDES = {
    "SPR_ROOM_SINGLE":    "assets/ui/room_single_clean.png",
    "SPR_ROOM_LUX":       "assets/ui/room_lux_clean.png",
    "SPR_ROOM_LUX_PR":    "assets/ui/room_lux_pr_clean.png",
    "SPR_MAIN_MENU_BACK": "assets/ui/menu_back_clean.png",
    "SPR_BACKGROUND":     "assets/ui/bg_clean.png",
}

FONTS = [
    "../dcmp/fonts/48_Cooper Black.ttf",
    "../dcmp/fonts/826_Cooper Black.ttf",
    "../dcmp/fonts/40_Arial.ttf",
    "../dcmp/fonts/479_Arial Black.ttf",
    "../dcmp/fonts/432_Calibri.ttf",
    "../dcmp/fonts/429_04b_09.ttf",
]

SFX = [
    "assets/audio/build.wav",
    "assets/audio/buy.wav",
    "assets/audio/certify.wav",
    "assets/audio/destroy.wav",
    "assets/audio/wrong.wav",
]

MUSIC = [
    "../dcmp/sounds/509_Hotel.Sounds.InGameMusic_Hotel.Sounds.InGameMusic.mp3",
    "../dcmp/sounds/510_Hotel.Sounds.MenuMusic_Hotel.Sounds.MenuMusic.mp3",
]


def main():
    out_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(CPORT, "assets", "win_assets.bin")
    with open(os.path.join(CPORT, "generated", "asset_defs.h"), "r", encoding="utf-8") as f:
        asset_hdr = f.read()
    with open(os.path.join(CPORT, "generated", "char_rig.h"), "r", encoding="utf-8") as f:
        rig_hdr = f.read()
    with open(os.path.join(CPORT, "generated", "room_dirt.h"), "r", encoding="utf-8") as f:
        dirt_hdr = f.read()
    with open(os.path.join(CPORT, "src", "gfx.c"), "r", encoding="utf-8") as f:
        gfx_c = f.read()

    files = {}  # vpath -> full disk path

    def add(vpath, disk_path=None):
        v = vpath.replace("\\", "/")
        d = disk_path if disk_path else os.path.join(CPORT, v)
        if os.path.isfile(d):
            files[v] = d

    # Sprites
    for m in re.finditer(r'\[(SPR_[A-Z0-9_]+)\]\s*=\s*\{\s*"([^"]+)",\s*\d+,\s*(\d+),', asset_hdr):
        name, drel, frames = m.group(1), m.group(2), int(m.group(3))
        for fi in range(frames):
            if name in CLEAN_OVERRIDES and fi == 0:
                add(CLEAN_OVERRIDES[name])
            else:
                add("%s/%d.png" % (drel, fi + 1))

    # Buttons
    for m in re.finditer(r'\[(BTN_[A-Z0-9_]+)\]\s*=\s*\{\s*"([^"]+)",', asset_hdr):
        drel = m.group(2)
        for nm in ("1_up.png", "2_over.png", "3_down.png"):
            add("%s/%s" % (drel, nm))

    # Extra UI PNGs
    for m in re.finditer(r'\[(TEX_[A-Z0-9_]+)\]\s*=\s*"([^"]+)"', gfx_c):
        add(m.group(2))

    # Character rig parts
    for m in re.finditer(r'\[(PART_[A-Z0-9_]+)\]\s*=\s*\{\s*"([^"]+)",\s*(\d+),', rig_hdr):
        drel, frames = m.group(2), int(m.group(3))
        for fi in range(frames):
            add("%s/%d.png" % (drel, fi + 1))

    # Room dirt layers
    for m in re.finditer(r'\{\s*"(assets/dirt/[^"]+)",', dirt_hdr):
        add(m.group(1))

    # Original TTF fonts, 16-bit stereo WAV SFX, original MP3 music
    for rel in FONTS + SFX + MUSIC:
        add(rel)

    items = sorted(files.items(), key=lambda kv: kv[0])
    # Compute index size first so payload offsets are exact
    idx_size = 12 + sum(2 + len(k.encode("utf-8")) + 8 for k, _ in items)
    offset = idx_size
    index = bytearray()
    payload = bytearray()
    for vpath, dpath in items:
        with open(dpath, "rb") as rf:
            data = rf.read()
        pb = vpath.encode("utf-8")
        index.extend(struct.pack("<H", len(pb)))
        index.extend(pb)
        index.extend(struct.pack("<II", offset, len(data)))
        payload.extend(data)
        offset += len(data)

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "wb") as wf:
        wf.write(struct.pack("<4sII", b"THWV", 1, len(items)))
        wf.write(index)
        wf.write(payload)

    print("Wrote %s: %d original files, %.2f MB" % (out_path, len(items), offset / (1024.0 * 1024.0)))


if __name__ == "__main__":
    main()
