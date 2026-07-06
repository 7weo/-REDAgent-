@echo off
chcp 936 >nul
title HongZhiZhu Process Suspend Tool
cd /d "%~dp0"

REM check admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ============================================
    echo   Please right-click and select
    echo   "Run as administrator"
    echo ============================================
    echo.
    pause
    exit /b
)

echo ============================================
echo   HongZhiZhu Process Suspend Tool
echo   Close this window = stop monitoring
echo ============================================
echo.

if not exist "pssuspend.exe" (
    if not exist "pssuspend64.exe" (
        echo ERROR: pssuspend.exe not found
        pause
        exit /b 1
    ) else (
        set "TOOL=pssuspend64.exe"
    )
) else (
    set "TOOL=pssuspend.exe"
)

"%TOOL%" REDAgent >nul 2>&1
if %errorlevel% equ 0 echo [OK] REDAgent.exe suspended

"%TOOL%" RedSpider >nul 2>&1
if %errorlevel% equ 0 echo [OK] RedSpider.exe suspended

"%TOOL%" REDServer >nul 2>&1
if %errorlevel% equ 0 echo [OK] REDServer.exe suspended

echo.
echo First suspend done. Monitoring started...
echo.

:MONITOR
ping 127.0.0.1 -n 3 >nul

"%TOOL%" REDAgent >nul 2>&1
if %errorlevel% equ 0 echo [%time%] New REDAgent.exe - suspended

"%TOOL%" RedSpider >nul 2>&1
if %errorlevel% equ 0 echo [%time%] New RedSpider.exe - suspended

"%TOOL%" REDServer >nul 2>&1
if %errorlevel% equ 0 echo [%time%] New REDServer.exe - suspended

goto MONITOR
