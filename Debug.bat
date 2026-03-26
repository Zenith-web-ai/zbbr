@echo off
chcp 437 >nul
title ZBBR CONTROL CENTER v4.2.1
color 0A
mode con: cols=90 lines=45

powershell -ExecutionPolicy Bypass -File "%~dp0scripts\control-center.ps1" -ScriptDir "%~dp0scripts"
