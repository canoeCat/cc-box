@echo off
rem 双击：下载最新的基础镜像并重建桌面镜像，然后用新镜像重启 cc-box（登录状态在数据卷里，不会丢）
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0cc-box.ps1" -Action rebuild
if errorlevel 1 pause
