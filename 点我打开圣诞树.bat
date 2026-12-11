@echo off
chcp 65001 >nul
title 拾光圣诞 · 手势粒子树
cd /d "%~dp0"
where py >nul 2>nul && (py -3 "%~dp0start_server.py" & goto :done)
where python >nul 2>nul && (python "%~dp0start_server.py" & goto :done)
where python3 >nul 2>nul && (python3 "%~dp0start_server.py" & goto :done)
echo 未检测到 Python 3，请先安装 Python 3 后再双击运行。
pause
:done
