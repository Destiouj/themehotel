@echo off
cd /d "%~dp0"
if not exist assets\themehotel.pak (
    echo Packing themehotel.pak...
    python ..\tools\pack_os9_assets.py assets\themehotel.pak
    if errorlevel 1 (
        echo PAK FAILED
        exit /b 1
    )
)
windres win_res.rc -O coff -o win_res.o
if errorlevel 1 (
    echo WINDRES FAILED
    exit /b 1
)
gcc -O2 -Wall -Wextra -std=c11 -DTH_SOFTWARE_GFX=1 src/main_win_sw.c src/gfx_sw.c src/game.c src/ui.c win_res.o -o themehotel.exe -mwindows -lgdi32 -lwinmm -lm
if errorlevel 1 (
    echo BUILD FAILED
    exit /b 1
)
del /q win_res.o 2>nul
echo BUILD OK: themehotel.exe (self-contained single executable)
