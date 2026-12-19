@echo off
cd /d "%~dp0"
gcc -O2 -Wall -Wextra -std=c11 src/main.c src/gfx.c src/game.c src/ui.c -o themehotel.exe -mwindows -lopengl32 -lgdi32 -lgdiplus -lwinmm -lm
if errorlevel 1 (
    echo BUILD FAILED
    exit /b 1
)
echo BUILD OK: themehotel.exe
