@echo off
chcp 65001 >nul
rem Ap dung thong so: doc gia tri da sua trong Obsidian (docs/Thong so) va ghi vao data/*.tres.
cd /d "%~dp0..\.."
"D:\Tools\Godot\Godot_v4.7.2-stable_win64.exe" --headless --path . res://tools/stats_sync/stats_sync.tscn -- --import 2>nul | findstr /C:"[STATS]"
echo.
pause
