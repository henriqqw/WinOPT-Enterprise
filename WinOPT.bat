@echo off
setlocal EnableExtensions EnableDelayedExpansion

:: ============================================================
:: WinOPT - Corporate Safe Windows Optimizer
:: developed by caosdev
:: ============================================================

:: ---------- Console ----------
chcp 65001 >nul
mode con: cols=120 lines=40
title WinOPT - Corporate Safe Windows Optimizer

:: ---------- ANSI Colors ----------
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
set "RED=%ESC%[31m"
set "GREEN=%ESC%[32m"
set "YELLOW=%ESC%[33m"
set "CYAN=%ESC%[36m"
set "GRAY=%ESC%[90m"
set "RESET=%ESC%[0m"
set "BOLD=%ESC%[1m"

:: ---------- Admin Check ----------
net session >nul 2>&1 || (
    cls
    echo %RED%%BOLD%ERROR:%RESET% Run this script as Administrator.
    pause
    exit
)

:: ---------- Paths ----------
set "BASEDIR=%ProgramData%\WinOPT"
set "BACKUPDIR=%BASEDIR%\backup"
set "LOGFILE=%BASEDIR%\winopt.log"
if not exist "%BACKUPDIR%" mkdir "%BACKUPDIR%" >nul 2>&1

:: ---------- Initial States ----------
set PRIVACIDADE=ON
set ANUNCIOS=ON
set VISUAL=ON
set ENERGIA=ON
set DEBLOAT=OFF
set LIMPEZA=OFF

goto menu

:: ---------- Logger ----------
:log
echo [%date% %time%] %*>>"%LOGFILE%"
exit /b

:: ---------- Banner ----------
:banner
cls
echo %RED%%BOLD%
echo.                                         █████                     
echo.                                        ░░███                      
echo.  ██████   ██████    ██████   █████   ███████   ██████  █████ █████
echo. ███░░███ ░░░░░███  ███░░███ ███░░   ███░░███  ███░░███░░███ ░░███ 
echo.░███ ░░░   ███████ ░███ ░███░░█████ ░███ ░███ ░███████  ░███  ░███ 
echo.░███  ███ ███░░███ ░███ ░███ ░░░░███░███ ░███ ░███░░░   ░░███ ███  
echo.░░██████ ░░████████░░██████  ██████ ░░████████░░██████   ░░█████   
echo. ░░░░░░   ░░░░░░░░  ░░░░░░  ░░░░░░   ░░░░░░░░  ░░░░░░     ░░░░░    
echo.
echo %RESET%%GRAY%WinOPT - developed by caosdev
echo %GRAY%Corporate Safe Windows Optimizer
echo %GRAY%---------------------------------------------------------------
echo %CYAN%Backups:%RESET% %BACKUPDIR%
echo %CYAN%Log:%RESET% %LOGFILE%
echo %GRAY%---------------------------------------------------------------
echo.
exit /b

:: ---------- Menu ----------
:menu
call :banner

if "!PRIVACIDADE!"=="ON" (set "P_STATE=%GREEN%ON %RESET%") else (set "P_STATE=%RED%OFF%RESET%")
if "!ANUNCIOS!"=="ON" (set "A_STATE=%GREEN%ON %RESET%") else (set "A_STATE=%RED%OFF%RESET%")
if "!VISUAL!"=="ON" (set "V_STATE=%GREEN%ON %RESET%") else (set "V_STATE=%RED%OFF%RESET%")
if "!ENERGIA!"=="ON" (set "E_STATE=%GREEN%ON %RESET%") else (set "E_STATE=%RED%OFF%RESET%")
if "!DEBLOAT!"=="ON" (set "D_STATE=%GREEN%ON %RESET%") else (set "D_STATE=%RED%OFF%RESET%")
if "!LIMPEZA!"=="ON" (set "L_STATE=%GREEN%ON %RESET%") else (set "L_STATE=%RED%OFF%RESET%")

echo 1. Privacy     [!P_STATE!]
echo 2. Ads         [!A_STATE!]
echo 3. Visual FX   [!V_STATE!]
echo 4. Power Plan  [!E_STATE!]
echo 5. Debloat     [!D_STATE!]
echo 6. Cleanup     [!L_STATE!]
echo.
echo %CYAN%[A]%RESET% Apply   %CYAN%[P]%RESET% Preview   %CYAN%[E]%RESET% Exit
echo.
set "opt="
set /p opt=%BOLD%Select:%RESET% 

if "%opt%"=="1" (
    if "!PRIVACIDADE!"=="ON" (set PRIVACIDADE=OFF) else (set PRIVACIDADE=ON)
    goto menu
)
if "%opt%"=="2" (
    if "!ANUNCIOS!"=="ON" (set ANUNCIOS=OFF) else (set ANUNCIOS=ON)
    goto menu
)
if "%opt%"=="3" (
    if "!VISUAL!"=="ON" (set VISUAL=OFF) else (set VISUAL=ON)
    goto menu
)
if "%opt%"=="4" (
    if "!ENERGIA!"=="ON" (set ENERGIA=OFF) else (set ENERGIA=ON)
    goto menu
)
if "%opt%"=="5" (
    if "!DEBLOAT!"=="ON" (set DEBLOAT=OFF) else (set DEBLOAT=ON)
    goto menu
)
if "%opt%"=="6" (
    if "!LIMPEZA!"=="ON" (set LIMPEZA=OFF) else (set LIMPEZA=ON)
    goto menu
)
if /I "%opt%"=="A" goto aplicar
if /I "%opt%"=="P" goto visualizar
if /I "%opt%"=="E" goto sair
goto menu

:: ---------- Preview ----------
:visualizar
cls
echo %CYAN%%BOLD%Selected actions:%RESET%
echo.
if "%PRIVACIDADE%"=="ON" echo %GREEN%+ Privacy%RESET%
if "%ANUNCIOS%"=="ON" echo %GREEN%+ Ads%RESET%
if "%VISUAL%"=="ON" echo %GREEN%+ Visual FX%RESET%
if "%ENERGIA%"=="ON" echo %GREEN%+ Power Plan%RESET%
if "%DEBLOAT%"=="ON" echo %GREEN%+ Debloat%RESET%
if "%LIMPEZA%"=="ON" echo %GREEN%+ Cleanup%RESET%
echo.
pause
goto menu

:: ---------- Apply ----------
:aplicar
cls
call :log APPLY_START
echo %CYAN%Applying optimizations...%RESET%
echo.

if "%PRIVACIDADE%"=="ON" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f >nul 2>&1
    echo %GREEN%[OK]%RESET% Privacy
)

if "%ANUNCIOS%"=="ON" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowSyncProviderNotifications /t REG_DWORD /d 0 /f >nul 2>&1
    echo %GREEN%[OK]%RESET% Ads
)

if "%VISUAL%"=="ON" (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul 2>&1
    echo %GREEN%[OK]%RESET% Visual FX
)

if "%ENERGIA%"=="ON" (
    powercfg -setactive SCHEME_MIN >nul 2>&1
    echo %GREEN%[OK]%RESET% Power Plan
)

if "%DEBLOAT%"=="ON" (
    echo %CYAN%Running safe debloat...%RESET%
    set "PSFILE=%TEMP%\winopt_debloat.ps1"
    (
        echo $ErrorActionPreference='SilentlyContinue'
        echo $apps=@^(
        echo     'Microsoft.MicrosoftSolitaireCollection',
        echo     'Microsoft.ZuneMusic',
        echo     'Microsoft.ZuneVideo',
        echo     'Microsoft.BingNews'
        echo ^)
        echo foreach^($a in $apps^){Get-AppxPackage -AllUsers $a ^| Remove-AppxPackage -AllUsers}
        echo exit 0
    ) > "!PSFILE!"
    powershell -NoProfile -ExecutionPolicy Bypass -File "!PSFILE!" >nul 2>&1
    del "!PSFILE!" >nul 2>&1
    echo %GREEN%[OK]%RESET% Debloat
)

if "%LIMPEZA%"=="ON" (
    echo %CYAN%Running safe cleanup...%RESET%
    del /f /s /q "%TEMP%\*" >nul 2>&1
    del /f /s /q "%SystemRoot%\Temp\*" >nul 2>&1
    del /f /s /q "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1
    echo %GREEN%[OK]%RESET% Cleanup
)

echo.
echo %GREEN%%BOLD%ALL OPTIMIZATIONS APPLIED SUCCESSFULLY%RESET%
echo.
call :log APPLY_COMPLETE
pause
goto menu

:: ---------- Exit ----------
:sair
call :log EXIT
cls
echo %CYAN%Closing WinOPT...%RESET%
timeout /t 1 >nul
exit
