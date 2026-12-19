# Theme Hotel (Native C Windows Port)

1:1 native C Windows port of the Flash game **Theme Hotel** (700×500 @ 30 fps) using Win32, OpenGL, GDI+, and WinMM — no Flash Player or external SDK required.

## Running the Release

1. Download and extract `ThemeHotel-win-x64-v1.0.0.zip`.
2. Run `c_port\themehotel.exe` (keep `c_port\` and `dcmp\` side by side).
3. Saves are stored automatically in `c_port\saves\`.

## Controls

| Input | Action |
|---|---|
| `WASD` / Arrow Keys / Right- or Middle-Drag | Pan camera (stops following selection) |
| Mouse Wheel / `Q` / `E` | Zoom (`50%` / `100%` / `150%`) |
| `Space` | Pause / resume |
| `1` / `2` / `3` | Speed `1x` / `2x` / `4x` |
| `B` | Build menu |
| `H` | Hire staff |
| `L` | Bank loan |
| `X` | Destroy mode |
| `Esc` | Cancel tool / close window |

## Building from Source

Requires MinGW-W64 GCC on `PATH`.

```bat
c_port\build.bat
```

Outputs `c_port\themehotel.exe`.

## Layout

- `c_port/src/` — C11 source (`main.c`, `gfx.c`, `game.c`, `ui.c`)
- `c_port/generated/` — SWF-extracted metadata, sprite/button offsets, character rig transforms, room dirt layers
- `c_port/assets/` — Clean UI PNGs, room dirt PNGs, WAV SFX
- `tools/` — Python extraction/generation pipeline
- `dcmp/` — Original SWF assets/scripts (sprites, buttons, fonts, music referenced at runtime)

## Credits

Original game concept and assets © 2011 Toffee Games. All rights reserved. Third-party sponsor logos and analytics are omitted.
