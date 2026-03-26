@echo off
chcp 437 >nul
title ZBBR - Closing All Modules
color 0C
echo.
echo   Closing all ZBBR modules...
echo.
powershell -ExecutionPolicy Bypass -Command "Get-CimInstance Win32_Process -Filter 'Name=''powershell.exe''' -EA SilentlyContinue | Where-Object { $_.CommandLine -like '*ZBBR*' -or $_.CommandLine -like '*01-memory*' -or $_.CommandLine -like '*02-network*' -or $_.CommandLine -like '*03-downloader*' -or $_.CommandLine -like '*04-decrypt*' -or $_.CommandLine -like '*05-tracer*' -or $_.CommandLine -like '*06-stream*' -or $_.CommandLine -like '*07-infiltrate*' -or $_.CommandLine -like '*08-console*' -or $_.CommandLine -like '*09-isolator*' -or $_.CommandLine -like '*10-repair*' -or $_.CommandLine -like '*popups*' -or $_.CommandLine -like '*control-center*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -EA SilentlyContinue }; Write-Host '  All ZBBR modules closed.' -ForegroundColor Green"
echo.
timeout /t 3
