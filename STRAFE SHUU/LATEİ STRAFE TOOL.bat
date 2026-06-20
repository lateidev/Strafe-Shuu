@echo off
title STRAFE SHUU - by Latei
color 57
chcp 65001 >nul
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -start-process -filepath '%0' -verb runas
    exit /b
)
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files\menu.ps1"