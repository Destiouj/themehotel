#!/usr/bin/env python3
"""
Extract exact SWF v11 metadata from theme-hotel-12688fdd9.swf:
- Stage dimensions, FPS, background color
- SymbolClass mappings (character_id <-> AS3 class name)
- DefineSprite timelines (frame count, frame labels, PlaceObject2/3, RemoveObject2)
- DefineButton2 records (up/over/down/hit character IDs & transforms)
- DefineEditText / DefineText / DefineText2 bounds, font, color, alignment, initial text
- DefineShape bounds (in pixels) for registration-point alignment with dcmp/sprites & dcmp/shapes
Outputs: c_port/generated/swf_meta.json
"""
import json
import os
import struct
import zlib


class BitReader:
    def __init__(self, data: bytes, pos: int = 0):
        self.data = data
        self.byte_pos = pos
        self.bit_pos = 0

    def align(self):
        if self.bit_pos:
            self.byte_pos += 1
            self.bit_pos = 0

    def read_ub(self, n: int) -> int:
        val = 0
        for _ in range(n):
            if self.byte_pos >= len(self.data):
                return val
            bit = (self.data[self.byte_pos] >> (7 - self.bit_pos)) & 1
            val = (val << 1) | bit
            self.bit_pos += 1
            if self.bit_pos == 8:
                self.bit_pos = 0
                self.byte_pos += 1
        return val

    def read_sb(self, n: int) -> int:
        if n == 0:
            return 0
        val = self.read_ub(n)
        if val & (1 << (n - 1)):
            val -= 1 << n
        return val

    def read_fb(self, n: int) -> float:
        return self.read_sb(n) / 65536.0

    def read_rect(self):
        self.align()
        nbits = self.read_ub(5)
        xmin = self.read_sb(nbits)
        xmax = self.read_sb(nbits)
        ymin = self.read_sb(nbits)
        ymax = self.read_sb(nbits)
        self.align()
        return [xmin / 20.0, ymin / 20.0, xmax / 20.0, ymax / 20.0]

    def read_matrix(self):
        self.align()
        sx, sy = 1.0, 1.0
        r0, r1 = 0.0, 0.0
        if self.read_ub(1):
            nb = self.read_ub(5)
            sx = self.read_fb(nb)
            sy = self.read_fb(nb)
        if self.read_ub(1):
            nb = self.read_ub(5)
            r0 = self.read_fb(nb)
            r1 = self.read_fb(nb)
        nb = self.read_ub(5)
        tx = self.read_sb(nb) / 20.0
        ty = self.read_sb(nb) / 20.0
        self.align()
        return [round(sx, 5), round(r0, 5), round(r1, 5), round(sy, 5), round(tx, 3), round(ty, 3)]

    def read_cxform_alpha(self):
        self.align()
        has_add = self.read_ub(1)
        has_mul = self.read_ub(1)
        nb = self.read_ub(4)
        mr = mg = mb = ma = 256
        ar = ag = ab = aa = 0
        if has_mul:
            mr = self.read_sb(nb)
            mg = self.read_sb(nb)
            mb = self.read_sb(nb)
            ma = self.read_sb(nb)
        if has_add:
            ar = self.read_sb(nb)
            ag = self.read_sb(nb)
            ab = self.read_sb(nb)
            aa = self.read_sb(nb)
        self.align()
        return {
            "mul": [round(mr / 256.0, 4), round(mg / 256.0, 4), round(mb / 256.0, 4), round(ma / 256.0, 4)],
            "add": [ar, ag, ab, aa],
        }

    def read_cstring(self) -> str:
        self.align()
        end = self.data.index(b"\x00", self.byte_pos)
        s = self.data[self.byte_pos:end].decode("utf-8", errors="replace")
        self.byte_pos = end + 1
        return s

    def read_u8(self) -> int:
        self.align()
        v = self.data[self.byte_pos]
        self.byte_pos += 1
        return v

    def read_u16(self) -> int:
        self.align()
        v = struct.unpack_from("<H", self.data, self.byte_pos)[0]
        self.byte_pos += 2
        return v

    def read_i16(self) -> int:
        self.align()
        v = struct.unpack_from("<h", self.data, self.byte_pos)[0]
        self.byte_pos += 2
        return v

    def read_u32(self) -> int:
        self.align()
        v = struct.unpack_from("<I", self.data, self.byte_pos)[0]
        self.byte_pos += 4
        return v


def parse_place_object(code: int, payload: bytes):
    br = BitReader(payload)
    flags = br.read_u8()
    flags2 = br.read_u8() if code == 70 else 0
    depth = br.read_u16()
    obj = {"op": "place", "depth": depth}
    has_move = bool(flags & 0x01)
    has_char = bool(flags & 0x02)
    has_matrix = bool(flags & 0x04)
    has_cxform = bool(flags & 0x08)
    has_ratio = bool(flags & 0x10)
    has_name = bool(flags & 0x20)
    has_clip = bool(flags & 0x40)
    has_class_name = bool(flags2 & 0x08)
    has_image = bool(flags2 & 0x10)
    if has_move:
        obj["move"] = True
    if has_class_name or (has_image and has_char):
        obj["className"] = br.read_cstring()
    if has_char:
        obj["charId"] = br.read_u16()
    if has_matrix:
        obj["matrix"] = br.read_matrix()
    if has_cxform:
        obj["cxform"] = br.read_cxform_alpha()
    if has_ratio:
        obj["ratio"] = br.read_u16()
    if has_name:
        obj["name"] = br.read_cstring()
    if has_clip:
        obj["clipDepth"] = br.read_u16()
    return obj


def parse_sprite(payload: bytes):
    sid = struct.unpack_from("<H", payload, 0)[0]
    frame_count = struct.unpack_from("<H", payload, 2)[0]
    pos = 4
    frames = []
    cur = []
    labels = {}
    while pos + 2 <= len(payload):
        th = struct.unpack_from("<H", payload, pos)[0]
        pos += 2
        code = th >> 6
        length = th & 0x3F
        if length == 0x3F:
            length = struct.unpack_from("<I", payload, pos)[0]
            pos += 4
        tpay = payload[pos:pos + length]
        pos += length
        if code == 0:
            break
        elif code == 1:  # ShowFrame
            frames.append(cur)
            cur = []
        elif code in (26, 70):  # PlaceObject2/3
            cur.append(parse_place_object(code, tpay))
        elif code == 28:  # RemoveObject2
            depth = struct.unpack_from("<H", tpay, 0)[0]
            cur.append({"op": "remove", "depth": depth})
        elif code == 43:  # FrameLabel
            lbl = tpay.split(b"\x00", 1)[0].decode("utf-8", errors="replace")
            labels[str(len(frames))] = lbl
    if cur:
        frames.append(cur)
    return sid, {"frameCount": frame_count, "labels": labels, "frames": frames}


def parse_button2(payload: bytes):
    br = BitReader(payload)
    bid = br.read_u16()
    _flags = br.read_u8()
    _action_off = br.read_u16()
    records = []
    while br.byte_pos < len(payload):
        rf = br.read_u8()
        if rf == 0:
            break
        cid = br.read_u16()
        depth = br.read_u16()
        mat = br.read_matrix()
        cx = br.read_cxform_alpha()
        rec = {
            "states": {
                "up": bool(rf & 0x01),
                "over": bool(rf & 0x02),
                "down": bool(rf & 0x04),
                "hit": bool(rf & 0x08),
            },
            "charId": cid,
            "depth": depth,
            "matrix": mat,
            "cxform": cx,
        }
        if rf & 0x10:  # HasFilterList
            cnt = br.read_u8()
            for _ in range(cnt):
                fid = br.read_u8()
                # skip filter payloads
                if fid in (0, 2, 5):
                    br.byte_pos += {0: 23, 2: 15, 5: 25}[fid]
                elif fid == 1:
                    br.byte_pos += 9
                elif fid in (3, 4):
                    br.byte_pos += 27 if fid == 3 else 25
                elif fid == 6:
                    br.byte_pos += 84
                elif fid == 7:
                    n = br.read_u8()
                    br.byte_pos += 4 * n + 4 * n + 11
        if rf & 0x20:  # HasBlendMode
            br.read_u8()
        records.append(rec)
    return bid, {"records": records}


def parse_edit_text(payload: bytes):
    # Byte 0 bits: 7=HasText, 6=WordWrap, 5=Multiline, 4=Password, 3=ReadOnly, 2=HasTextColor, 1=HasMaxLength, 0=HasFont
    # Byte 1 bits: 7=HasFontClass, 6=AutoSize, 5=HasLayout, 4=NoSelect, 3=Border, 2=WasStatic, 1=HTML, 0=UseOutlines
    br = BitReader(payload)
    tid = br.read_u16()
    bounds = br.read_rect()
    f0 = br.read_u8()
    f1 = br.read_u8()
    info = {
        "bounds": bounds,
        "hasText": bool(f0 & 0x80),
        "wordWrap": bool(f0 & 0x40),
        "multiline": bool(f0 & 0x20),
        "readOnly": bool(f0 & 0x08),
        "autoSize": bool(f1 & 0x40),
        "html": bool(f1 & 0x02),
    }
    if f0 & 0x01:
        info["fontId"] = br.read_u16()
    if f1 & 0x80:
        info["fontClass"] = br.read_cstring()
    if (f0 & 0x01) or (f1 & 0x80):
        info["fontHeight"] = br.read_u16() / 20.0
    if f0 & 0x04:
        info["color"] = [br.read_u8(), br.read_u8(), br.read_u8(), br.read_u8()]
    if f0 & 0x02:
        info["maxLength"] = br.read_u16()
    if f1 & 0x20:
        info["align"] = br.read_u8()  # 0=left, 1=right, 2=center, 3=justify
        info["leftMargin"] = br.read_u16() / 20.0
        info["rightMargin"] = br.read_u16() / 20.0
        info["indent"] = br.read_u16() / 20.0
        info["leading"] = br.read_i16() / 20.0
    info["variable"] = br.read_cstring()
    if f0 & 0x80:
        info["initialText"] = br.read_cstring()
    return tid, info


def parse_shape_bounds(code: int, payload: bytes):
    br = BitReader(payload)
    sid = br.read_u16()
    bounds = br.read_rect()
    return sid, {"tag": code, "bounds": bounds}


def parse_font_name(payload: bytes):
    br = BitReader(payload)
    fid = br.read_u16()
    name = br.read_cstring()
    return fid, name


def main():
    swf_path = "theme-hotel-12688fdd9.swf"
    out_dir = os.path.join("c_port", "generated")
    os.makedirs(out_dir, exist_ok=True)

    with open(swf_path, "rb") as f:
        raw = f.read()

    sig = raw[:3].decode("ascii")
    ver = raw[3]
    body = zlib.decompress(raw[8:]) if sig == "CWS" else raw[8:]

    br = BitReader(body)
    stage_rect = br.read_rect()
    fps = br.read_u16() / 256.0
    frame_count = br.read_u16()

    bg = [255, 255, 255]
    symbols = {}
    sprites = {}
    buttons = {}
    edit_texts = {}
    shapes = {}
    fonts = {}
    sounds = []

    pos = br.byte_pos
    while pos + 2 <= len(body):
        th = struct.unpack_from("<H", body, pos)[0]
        pos += 2
        code = th >> 6
        length = th & 0x3F
        if length == 0x3F:
            length = struct.unpack_from("<I", body, pos)[0]
            pos += 4
        pay = body[pos:pos + length]
        pos += length
        if code == 0:
            break
        elif code == 9:
            bg = [pay[0], pay[1], pay[2]]
        elif code == 76:  # SymbolClass
            cnt = struct.unpack_from("<H", pay, 0)[0]
            p = 2
            for _ in range(cnt):
                cid = struct.unpack_from("<H", pay, p)[0]
                p += 2
                end = pay.index(b"\x00", p)
                name = pay[p:end].decode("utf-8", errors="replace")
                p = end + 1
                symbols[name] = cid
        elif code == 39:  # DefineSprite
            sid, data = parse_sprite(pay)
            sprites[str(sid)] = data
        elif code == 34:  # DefineButton2
            bid, data = parse_button2(pay)
            buttons[str(bid)] = data
        elif code == 37:  # DefineEditText
            tid, data = parse_edit_text(pay)
            edit_texts[str(tid)] = data
        elif code in (2, 22, 32, 83):  # DefineShape*
            sid, data = parse_shape_bounds(code, pay)
            shapes[str(sid)] = data
        elif code == 88:  # DefineFontName
            fid, fname = parse_font_name(pay)
            fonts[str(fid)] = fname
        elif code == 14:  # DefineSound
            sid = struct.unpack_from("<H", pay, 0)[0]
            sounds.append(sid)

    meta = {
        "swfVersion": ver,
        "stageWidth": stage_rect[2] - stage_rect[0],
        "stageHeight": stage_rect[3] - stage_rect[1],
        "fps": fps,
        "frameCount": frame_count,
        "backgroundColor": bg,
        "symbols": symbols,
        "fonts": fonts,
        "sounds": sounds,
        "sprites": sprites,
        "buttons": buttons,
        "editTexts": edit_texts,
        "shapes": shapes,
    }
    out_path = os.path.join(out_dir, "swf_meta.json")
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(meta, f, indent=1)

    print(f"Wrote {out_path} ({os.path.getsize(out_path)/1024:.1f} KB)")
    print(f"  Stage: {meta['stageWidth']}x{meta['stageHeight']} @ {fps} fps")
    print(f"  Symbols: {len(symbols)}, Sprites: {len(sprites)}, Buttons: {len(buttons)}, EditTexts: {len(edit_texts)}, Shapes: {len(shapes)}, Fonts: {len(fonts)}, Sounds: {len(sounds)}")


if __name__ == "__main__":
    main()
