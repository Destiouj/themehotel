@echo off
cd /d "%~dp0"
if not exist assets\win_assets.bin (
    echo Packing lossless win_assets.bin...
    python ..\tools\pack_win_vfs.py assets\win_assets.bin
    if errorlevel 1 (
        echo VFS PACK FAILED
        exit /b 1
    )
)
windres win_res.rc -O coff -o win_res.o
if errorlevel 1 (
    echo WINDRES FAILED
    exit /b 1
)
gcc -O2 -Wall -Wextra -std=c11 src/main.c src/gfx.c src/game.c src/ui.c win_res.o -o themehotel.exe -mwindows -lopengl32 -lgdi32 -lgdiplus -lole32 -lwinmm -lm
if errorlevel 1 (
    echo BUILD FAILED
    exit /b 1
)
del /q win_res.o 2>nul
echo BUILD OK: themehotel.exe (self-contained original OpenGL + lossless assets)
