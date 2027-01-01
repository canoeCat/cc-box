@echo off
rem 双击启动 cc-box（第一次运行会生成配置、询问代理端口和数据目录）
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0cc-box.ps1" -Action start
if errorlevel 1 pause
