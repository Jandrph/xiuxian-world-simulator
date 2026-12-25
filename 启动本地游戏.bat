@echo off
chcp 936 >nul
cd /d "%~dp0"
title B站小游戏 本地版
set "PY=C:\Users\Joseph\.workbuddy\binaries\python\versions\3.13.12\python.exe"
if not exist "%PY%" set "PY=python"
echo 正在启动本地服务器（会另开一个服务器窗口，请保持它开着）...
start "" "%PY%" -m http.server 8765 --bind 127.0.0.1
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:8765/"
exit /b 0
