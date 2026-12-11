#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"
if command -v python3 >/dev/null 2>&1; then
  exec python3 "$DIR/start_server.py"
elif command -v python >/dev/null 2>&1; then
  exec python "$DIR/start_server.py"
else
  echo "未检测到 Python 3，请先安装 Python 3。"
  read -r -p "按回车键退出..."
fi
