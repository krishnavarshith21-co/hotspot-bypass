@echo off
color 0A
title Hotspot TTL Bypass Tool
cls

echo.
echo  ============================================================
echo     HOTSPOT TTL BYPASS TOOL
echo     Sets your PC TTL to 65 so it arrives as 64 at the carrier
echo  ============================================================
echo.

:: ---- Check for Administrator privileges ----
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo  [!] ERROR: Administrator privileges required.
    echo.
    echo      Right-click this file and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

echo  [OK] Running as Administrator
echo.

:: ---- Show current TTL values ----
echo  --- Current TTL Settings ---
echo.
for /f "tokens=*" %%i in ('netsh int ipv4 show glob ^| findstr /i "Hop Limit"') do echo   IPv4: %%i
for /f "tokens=*" %%i in ('netsh int ipv6 show glob ^| findstr /i "Hop Limit"') do echo   IPv6: %%i
echo.

:: ---- Menu ----
echo  ============================================================
echo   Choose an option:
echo.
echo   [1] ENABLE  bypass  (set TTL to 65)
echo   [2] DISABLE bypass  (restore TTL to default 128)
echo   [3] Show current TTL
echo   [4] Exit
echo  ============================================================
echo.
set /p choice="  Enter your choice (1/2/3/4): "

if "%choice%"=="1" goto enable
if "%choice%"=="2" goto disable
if "%choice%"=="3" goto show
if "%choice%"=="4" goto quit
echo  [!] Invalid choice.
pause
goto quit

:: ==============================
:enable
echo.
echo  [*] Setting IPv4 default TTL to 65...
netsh int ipv4 set glob defaultcurhoplimit=65
if %errorLevel% == 0 (
    echo  [OK] IPv4 TTL set to 65
) else (
    echo  [!] Failed to set IPv4 TTL
)

echo  [*] Setting IPv6 default TTL to 65...
netsh int ipv6 set glob defaultcurhoplimit=65
if %errorLevel% == 0 (
    echo  [OK] IPv6 TTL set to 65
) else (
    echo  [!] Failed to set IPv6 TTL
)

echo.
echo  ============================================================
echo   BYPASS ENABLED
echo   Your PC will now send packets with TTL=65.
echo   After passing through your phone's hotspot (-1 hop),
echo   packets will arrive at the carrier with TTL=64.
echo  ============================================================
echo.
echo  TIP: For best results, also use a VPN to encrypt your
echo       traffic and hide User-Agent / DPI signatures.
echo.
pause
goto quit

:: ==============================
:disable
echo.
echo  [*] Restoring IPv4 default TTL to 128...
netsh int ipv4 set glob defaultcurhoplimit=128
if %errorLevel% == 0 (
    echo  [OK] IPv4 TTL restored to 128
) else (
    echo  [!] Failed to restore IPv4 TTL
)

echo  [*] Restoring IPv6 default TTL to 128...
netsh int ipv6 set glob defaultcurhoplimit=128
if %errorLevel% == 0 (
    echo  [OK] IPv6 TTL restored to 128
) else (
    echo  [!] Failed to restore IPv6 TTL
)

echo.
echo  ============================================================
echo   BYPASS DISABLED - TTL restored to Windows default (128)
echo  ============================================================
echo.
pause
goto quit

:: ==============================
:show
echo.
echo  --- Current TTL Settings ---
echo.
for /f "tokens=*" %%i in ('netsh int ipv4 show glob ^| findstr /i "Hop Limit"') do echo   IPv4: %%i
for /f "tokens=*" %%i in ('netsh int ipv6 show glob ^| findstr /i "Hop Limit"') do echo   IPv6: %%i
echo.
pause
goto quit

:: ==============================
:quit
exit /b 0
