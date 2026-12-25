#!/usr/bin/env bash
# B站小游戏 本地离线版 - Linux/macOS 启动脚本
cd "$(dirname "$0")" || exit 1
PORT=8765
if command -v python3 >/dev/null 2>&1; then PY=python3; else PY=python; fi
echo "本地服务器: http://127.0.0.1:$PORT/ （关闭此终端或 Ctrl+C 即停止）"
"$PY" -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
SRV=$!
sleep 1
if command -v xdg-open >/dev/null 2>&1; then xdg-open "http://127.0.0.1:$PORT/" >/dev/null 2>&1;
elif command -v open >/dev/null 2>&1; then open "http://127.0.0.1:$PORT/"; fi
wait $SRV
