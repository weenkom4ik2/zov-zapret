@echo off
set "LOCAL_VERSION=1.9.8d"

:: External commands
if "%~1"=="status_zapret" (
    call :test_service zapret soft
    call :tcp_enable
    exit /b
)

if "%~1"=="check_updates" (
    if exist "%~dp0utils\check_updates.enabled" (
        if not "%~2"=="soft" (
            start /b service check_updates soft
        ) else (
            call :service_check_updates soft
        )
    )
    exit /b
)

if "%~1"=="load_game_filter" (
    call :game_switch_status
    exit /b
)

if "%1"=="admin" (
    call :check_command chcp
    call :check_command find
    call :check_command findstr
    call :check_command netsh

    echo Started with admin rights
) else (
    call :check_extracted
    call :check_command powershell
    color 4
    echo Requesting admin rights...
    powershell -Command "Start-Process 'cmd.exe' -ArgumentList '/c \"\"%~f0\" admin\"' -Verb RunAs"
    exit
)


:: MENU ================================
setlocal EnableDelayedExpansion
:menu
cls
chcp 65001 >nul
call :newyear_midnight_check
call :ipset_switch_status
call :game_switch_status
call :check_updates_switch_status

set "menu_choice=null"
mode con: cols=90 lines=42

:: New Year decoration
call :xmas_snow
call :xmas_garland

echo.
echo   ================================================================
echo     *  *  *   Z O V   Z A P R E T   -   N E W   Y E A R   *  *  *
echo   ================================================================
echo.
call :xmas_version
echo.
echo   ================================================================
echo     1. Install Service              ^| 10. Run Tests
echo     2. Remove Services              ^| 11. Restart Zapret Service
echo   ----------------------------------------------------------------
echo     3. Check Status                 ^| 12. Open lists folder
echo     4. Run Diagnostics              ^| 13. Credits
echo     5. Check Updates                ^| 14. FLC (Fast Language Changer) [TESTING]
echo   ----------------------------------------------------------------
echo     6. Switch Check Updates (%CheckUpdatesStatus%)
echo     7. Switch Game Filter (%GameFilterStatus%)
echo     8. Switch ipset (%IPsetStatus%)
echo     9. Update ipset list
echo   ================================================================
echo     15. Source Opener
echo     16. Roblox Thumbnail Fixer Tool
echo     17. VDV Panel
echo     18. Configs Editor
echo   ----------------------------------------------------------------
echo     0. Exit
echo   ================================================================
echo.
call :xmas_warning
echo.
set /p menu_choice=  Enter choice (0-18): 

if "%menu_choice%"=="1" goto service_install
if "%menu_choice%"=="2" goto service_remove
if "%menu_choice%"=="3" goto service_status
if "%menu_choice%"=="4" goto service_diagnostics
if "%menu_choice%"=="5" goto service_check_updates
if "%menu_choice%"=="6" goto check_updates_switch
if "%menu_choice%"=="7" goto game_switch
if "%menu_choice%"=="8" goto ipset_switch
if "%menu_choice%"=="9" goto ipset_update
if "%menu_choice%"=="10" goto run_tests
if "%menu_choice%"=="11" goto service_restart
if "%menu_choice%"=="12" goto open_lists
if "%menu_choice%"=="13" call :credits_zov
if "%menu_choice%"=="14" call :flc
if "%menu_choice%"=="15" call :lc
if "%menu_choice%"=="16" call :rthumb
if "%menu_choice%"=="17" call :vdv
if "%menu_choice%"=="18" call :cfedit
if "%menu_choice%"=="0" exit /b
goto menu


:: TCP ENABLE ==========================
:tcp_enable
netsh interface tcp show global | findstr /i "timestamps" | findstr /i "enabled" > nul || netsh interface tcp set global timestamps=enabled > nul 2>&1
exit /b

:: LC ===========================
:lc
set "folderOur=%~dp0source_opener.bat"
if not exist "%folderOur%" (
    call :PrintRed "source_opener.bat not found"
    pause
    exit /b
)
start "" "%folderOur%"
exit /b

:: VDV ========================
:vdv
cls
color 1
if exist "%~dp0source\VDV.mp3" (
    start "" "%~dp0source\VDV.mp3"
) else (
    echo [ERROR] VDV.mp3 not found dude
)

set "prank_choice=null"
echo ============================================
echo        VDV PATRIOT PANEL  [ZOV ZOV ZOV OMG PANEL]
echo ============================================
echo  1. Play VDV Song
echo  2. Show VDV Rank
echo  3. ZOV ZOV ZOV Generator
echo  4. Call VDV Commander
echo  5. Airborne Jump Simulator
echo  6. Load Russia Map
echo  7. Patriot Mode ON
echo  8. Show Motherland Stats
echo  9. Defend The Border
echo 10. Spetsnaz Training
echo 11. Secret VDV Document
echo 12. Send ZOV To Friend
echo 13. VDV Diet Plan
echo 14. Parachute Check
echo 15. Motherland Loyalty Test
echo  0. Back
echo ============================================
echo this just a meme panel, not real panel for use
echo Song That Playing: VDV S Neba Privet - Aleksandr Buinov
echo ============================================
set /p prank_choice=Choose (0-15): 

if "%prank_choice%"=="1" goto prank_anthem
if "%prank_choice%"=="2" goto prank_rank
if "%prank_choice%"=="3" goto prank_zov
if "%prank_choice%"=="4" goto prank_commander
if "%prank_choice%"=="5" goto prank_jump
if "%prank_choice%"=="6" goto prank_map
if "%prank_choice%"=="7" goto prank_patriot
if "%prank_choice%"=="8" goto prank_stats
if "%prank_choice%"=="9" goto prank_border
if "%prank_choice%"=="10" goto prank_spetsnaz
if "%prank_choice%"=="11" goto prank_document
if "%prank_choice%"=="12" goto prank_send
if "%prank_choice%"=="13" goto prank_diet
if "%prank_choice%"=="14" goto prank_parachute
if "%prank_choice%"=="15" goto prank_loyalty
if "%prank_choice%"=="0" (
    color 4
    goto menu
)
goto vdv


:: --- Prank handlers ---

:prank_anthem
cls
echo Playing VDV Song...
if exist "%~dp0source\VDV.mp3" (
    start "" "%~dp0source\VDV.mp3"
) else (
    echo [ERROR] VDV.mp3 not found dude
)
echo ZOV ZOV ZOV Z Z Z Z Z VDV SLAVA ROSSIE YA PATRIOT
pause
goto vdv

:prank_rank
cls
echo Calculating VDV rank...
timeout /t 1 >nul
echo Your rank: PRIVATE OF THE AIRBORNE
echo Next rank: SERGEANT (need 3 more jumps)
pause
goto vdv

:prank_zov
cls
echo Generating ZOV sequence...
for /l %%i in (1,1,5) do (
    echo ZOV ZOV ZOV ZOV ZOV
    timeout /t 1 >nul
)
echo ZOV GENERATED. MOTHERLAND APPROVES.
pause
goto vdv

:prank_commander
cls
echo Calling VDV Commander...
timeout /t 2 >nul
echo [PHONE] Commander: "ZOV ZOV, comrade. Stay strong."
echo Call disconnected after 2 seconds.
pause
goto vdv

:prank_jump
cls
echo Preparing airborne jump...
for /l %%i in (3,-1,1) do (
    echo Jumping in %%i...
    timeout /t 1 >nul
)
echo JUMP! You are now falling.
timeout /t 2 >nul
echo [SIMULATION ENDED] You landed in your chair.
pause
goto vdv

:prank_map
cls
echo Loading Russia map...
timeout /t 1 >nul
echo [MAP] Russia: 17,098,242 km2 loaded.
echo [MAP] VDV bases: 42 found.
echo [MAP] ZOV zones: 7 found.
pause
goto vdv

:prank_patriot
cls
echo Activating PATRIOT MODE...
timeout /t 1 >nul
echo [PATRIOT MODE] ON
echo [FPS] +0 (but your heart is +100)
echo [MOTHERLAND] Protected
pause
goto vdv

:prank_stats
cls
echo ===== MOTHERLAND STATS =====
echo Citizens: 146,000,000
echo VDV soldiers: 45,000
echo ZOV level: MAXIMUM
echo Patriotism: 100%%
echo ============================
pause
goto vdv

:prank_border
cls
echo Defending the border...
timeout /t 2 >nul
echo [BORDER] Secure.
echo [BORDER] No threats detected.
echo [BORDER] ZOV approved.
pause
goto vdv

:prank_spetsnaz
cls
echo Starting Spetsnaz training...
timeout /t 1 >nul
echo Task 1: Push-ups ... DONE
timeout /t 1 >nul
echo Task 2: Parachute jump ... DONE
timeout /t 1 >nul
echo Task 3: ZOV shout ... DONE
echo TRAINING COMPLETE. YOU ARE SPETSNAZ.
pause
goto vdv

:prank_document
cls
echo Decrypting secret VDV document...
timeout /t 2 >nul
echo ===== TOP SECRET =====
echo Operation: ZOV ZOV ZOV
echo Status: CLASSIFIED
echo Clearance: DENIED
echo ======================
pause
goto vdv

:prank_send
cls
echo Sending ZOV to friend...
timeout /t 1 >nul
echo [SENT] Message: ZOV ZOV ZOV SLAVA ROSSIE
echo [SENT] Friend is now a patriot.
pause
goto vdv

:prank_diet
cls
echo ===== VDV DIET PLAN =====
echo Breakfast: Buckwheat + ZOV
echo Lunch: Buckwheat + ZOV
echo Dinner: ZOV + Buckwheat
echo Water: Optional
echo ==========================
pause
goto vdv

:prank_parachute
cls
echo Checking parachute...
timeout /t 1 >nul
echo [PARACHUTE] Found
echo [PARACHUTE] Holes: 0
echo [PARACHUTE] ZOV approved
echo Safe to jump, comrade.
pause
goto vdv

:prank_loyalty
cls
echo Running Motherland Loyalty Test...
timeout /t 1 >nul
set /a score=%random% %% 101
echo Your loyalty score: %score%%%
if %score% GEQ 50 (
    echo [PASSED] You are a true patriot.
) else (
    echo [FAILED] Report to VDV Commander immediately.
)
pause
goto vdv


:: CREDITS ==========================
:credits_zov
cls
call :xmas_garland
echo.
echo   ================================================================
echo     *  *  *   Z O V   Z A P R E T   -   C R E D I T S   *  *  *
echo   ================================================================
echo.
echo Original Zapret belongs to Flowseal (https://github.com/Flowseal)
echo Zov Zapret belongs to Weenkom4ik (https://github.com/weenkom4ik2)
echo Download Original Zapret you can by link here: https://github.com/Flowseal/zapret-discord-youtube/releases
echo That Zapret is old and remaked version of original. We have lists for Roblox, Youtube, Discord, Cloudflare Systems and much more you can watch at folder with name lists.
echo All Assets by Flowseal. Thats remake. Owner don't want to earn by this. This old version of zapret that you can still download. (https://github.com/Flowseal/zapret-discord-youtube/releases/tag/1.9.4)
echo ==========================
echo Thanks You for using our Zov Zapret!
pause
goto menu

:: FLC ==========================
:flc
set "folderOur=%~dp0utils\FLC\FLC.bat"
if not exist "%folderOur%" (
    call :PrintRed "utils\FLC\FLC.bat not found"
    pause
    exit /b
)
start "" "%folderOur%"
exit /b

:: CONFIG EDITOR ==========================
:cfedit
set "folderOur=%~dp0utils\configsEditor.bat"
if not exist "%folderOur%" (
    call :PrintRed "utils\configsEditor.bat not found"
    pause
    exit /b
)
start "" "%folderOur%"
exit /b

:: ROBLOX THUMBNAILS ==========================
:rthumb
if not exist "%~dp0RobloxThumbnailFixer.bat" (
    call :PrintRed "RobloxThumbnailFixer.bat not found"
    pause
    exit /b
)
start "" "%~dp0RobloxThumbnailFixer.bat"
exit /b

:: OPEN LISTS FOLDER ===================
:open_lists
start "" "%~dp0lists"
goto menu

:: RESTART SERVICE =====================
:service_restart
cls

sc query "zapret" >nul 2>&1
if !errorlevel! neq 0 (
    call :PrintRed "Service zapret is not installed. Install it first (option 1)."
    pause
    goto menu
)

echo Restarting zapret service...
net stop zapret >nul 2>&1
net start zapret >nul 2>&1

sc query "zapret" | findstr /I "RUNNING" >nul
if !errorlevel!==0 (
    call :PrintGreen "zapret service restarted successfully"
) else (
    call :PrintRed "Failed to restart zapret service. Run Diagnostics (option 4)."
)

pause
goto menu

:: STATUS ==============================
:service_status
cls

sc query "zapret" >nul 2>&1
if !errorlevel!==0 (
    for /f "tokens=2*" %%A in ('reg query "HKLM\System\CurrentControlSet\Services\zapret" /v zapret-discord-youtube 2^>nul') do echo Service strategy installed from "%%B"
)

call :test_service zapret
call :test_service WinDivert

set "BIN_PATH=%~dp0bin\"
if not exist "%BIN_PATH%\*.sys" (
    call :PrintRed "WinDivert64.sys file NOT found."
)
echo:

tasklist /FI "IMAGENAME eq winws.exe" | find /I "winws.exe" > nul
if !errorlevel!==0 (
    call :PrintGreen "Bypass (winws.exe) is RUNNING."
) else (
    call :PrintRed "Bypass (winws.exe) is NOT running."
)

pause
goto menu

:test_service
set "ServiceName=%~1"
set "ServiceStatus="

for /f "tokens=3 delims=: " %%A in ('sc query "%ServiceName%" ^| findstr /i "STATE"') do set "ServiceStatus=%%A"
set "ServiceStatus=%ServiceStatus: =%"

if "%ServiceStatus%"=="RUNNING" (
    if "%~2"=="soft" (
        echo "%ServiceName%" is ALREADY RUNNING as service, use "service.bat" and choose "Remove Services" first if you want to run standalone bat.
        pause
        exit /b
    ) else (
        echo "%ServiceName%" service is RUNNING.
    )
) else if "%ServiceStatus%"=="STOP_PENDING" (
    call :PrintYellow "!ServiceName! is STOP_PENDING, that may be caused by a conflict with another bypass. Run Diagnostics to try to fix conflicts"
) else if not "%~2"=="soft" (
    echo "%ServiceName%" service is NOT running.
)

exit /b


:: REMOVE ==============================
:service_remove
cls

set SRVCNAME=zapret
sc query "!SRVCNAME!" >nul 2>&1
if !errorlevel!==0 (
    net stop %SRVCNAME%
    sc delete %SRVCNAME%
) else (
    echo Service "%SRVCNAME%" is not installed.
)

tasklist /FI "IMAGENAME eq winws.exe" | find /I "winws.exe" > nul
if !errorlevel!==0 (
    taskkill /IM winws.exe /F > nul
)

sc query "WinDivert" >nul 2>&1
if !errorlevel!==0 (
    net stop "WinDivert"

    sc query "WinDivert" >nul 2>&1
    if !errorlevel!==0 (
        sc delete "WinDivert"
    )
)
net stop "WinDivert14" >nul 2>&1
sc delete "WinDivert14" >nul 2>&1

pause
goto menu


:: INSTALL =============================
:service_install
cls

:: Main
cd /d "%~dp0"
set "BIN_PATH=%~dp0bin\"
set "LISTS_PATH=%~dp0lists\"

:: Searching for .bat files in current folder, except files that start with "service"
echo Pick one of the options:
set "count=0"
for %%f in (*.bat) do (
    set "filename=%%~nxf"
    if /i not "!filename:~0,7!"=="service" (
        set /a count+=1
        echo !count!. %%f
        set "file!count!=%%f"
    )
)

:: Choosing file
set "choice="
set /p "choice=Input file index (number): "
if "!choice!"=="" goto :eof

set "selectedFile=!file%choice%!"
if not defined selectedFile (
    echo Invalid choice, exiting...
    pause
    goto menu
)

:: Args that should be followed by value
set "args_with_value=sni host altorder"

:: Parsing args (mergeargs: 2=start param|3=arg with value|1=params args|0=default)
set "args="
set "capture=0"
set "mergeargs=0"
set QUOTE="

for /f "tokens=*" %%a in ('type "!selectedFile!"') do (
    set "line=%%a"
    call set "line=%%line:^!=EXCL_MARK%%"

    echo !line! | findstr /i "%BIN%winws.exe" >nul
    if not errorlevel 1 (
        set "capture=1"
    )

    if !capture!==1 (
        if not defined args (
            set "line=!line:*%BIN%winws.exe"=!"
        )

        set "temp_args="
        for %%i in (!line!) do (
            set "arg=%%i"

            if not "!arg!"=="^" (
                if "!arg:~0,2!" EQU "--" if not !mergeargs!==0 (
                    set "mergeargs=0"
                )

                if "!arg:~0,1!" EQU "!QUOTE!" (
                    set "arg=!arg:~1,-1!"

                    echo !arg! | findstr ":" >nul
                    if !errorlevel!==0 (
                        set "arg=\!QUOTE!!arg!\!QUOTE!"
                    ) else if "!arg:~0,1!"=="@" (
                        set "arg=\!QUOTE!@%~dp0!arg:~1!\!QUOTE!"
                    ) else if "!arg:~0,5!"=="%%BIN%%" (
                        set "arg=\!QUOTE!!BIN_PATH!!arg:~5!\!QUOTE!"
                    ) else if "!arg:~0,7!"=="%%LISTS%%" (
                        set "arg=\!QUOTE!!LISTS_PATH!!arg:~7!\!QUOTE!"
                    ) else (
                        set "arg=\!QUOTE!%~dp0!arg!\!QUOTE!"
                    )
                ) else if "!arg:~0,12!" EQU "%%GameFilter%%" (
                    set "arg=%GameFilter%"
                )

                if !mergeargs!==1 (
                    set "temp_args=!temp_args!,!arg!"
                ) else if !mergeargs!==3 (
                    set "temp_args=!temp_args!=!arg!"
                    set "mergeargs=1"
                ) else (
                    set "temp_args=!temp_args! !arg!"
                )

                if "!arg:~0,2!" EQU "--" (
                    set "mergeargs=2"
                ) else if !mergeargs! GEQ 1 (
                    if !mergeargs!==2 set "mergeargs=1"

                    for %%x in (!args_with_value!) do (
                        if /i "%%x"=="!arg!" (
                            set "mergeargs=3"
                        )
                    )
                )
            )
        )

        if not "!temp_args!"=="" (
            set "args=!args! !temp_args!"
        )
    )
)

:: Creating service with parsed args
call :tcp_enable

set ARGS=%args%
call set "ARGS=%%ARGS:EXCL_MARK=^!%%"
echo Final args: !ARGS!
set SRVCNAME=zapret

net stop %SRVCNAME% >nul 2>&1
sc delete %SRVCNAME% >nul 2>&1
sc create %SRVCNAME% binPath= "\"%BIN_PATH%winws.exe\" !ARGS!" DisplayName= "zapret" start= auto
sc description %SRVCNAME% "Zapret DPI bypass software"
sc start %SRVCNAME%
for %%F in ("!file%choice%!") do (
    set "filename=%%~nF"
)
reg add "HKLM\System\CurrentControlSet\Services\zapret" /v zapret-discord-youtube /t REG_SZ /d "!filename!" /f

pause
goto menu


:: CHECK UPDATES =======================
:service_check_updates
cls

set "GITHUB_VERSION_URL=https://raw.githubusercontent.com/weenkom4ik2/zov-zapret/main/.service/version.txt"
set "GITHUB_RELEASE_URL=https://github.com/weenkom4ik2/zov-zapret/releases/tag/"
set "GITHUB_DOWNLOAD_URL=https://github.com/weenkom4ik2/zov-zapret/archive/refs/tags/"

for /f "delims=" %%A in ('powershell -command "(Invoke-WebRequest -Uri \"%GITHUB_VERSION_URL%\" -Headers @{\"Cache-Control\"=\"no-cache\"} -UseBasicParsing -TimeoutSec 5).Content.Trim()" 2^>nul') do set "GITHUB_VERSION=%%A"

if not defined GITHUB_VERSION (
    echo Warning: failed to fetch the latest version. This warning does not affect the operation of zapret. Check your internet connection,
    timeout /T 9
    if "%1"=="soft" exit 
    goto menu
)

if "%LOCAL_VERSION%"=="%GITHUB_VERSION%" (
    echo Latest version installed: %LOCAL_VERSION%
    
    if "%1"=="soft" exit 
    pause
    goto menu
) 

echo New version available: %GITHUB_VERSION%
echo Release page: %GITHUB_RELEASE_URL%%GITHUB_VERSION%

set "CHOICE="
set /p "CHOICE=Do you want to automatically download the new version of ZOV ZAPRET? (Y/N) (default: Y) "
if "%CHOICE%"=="" set "CHOICE=Y"
if /i "%CHOICE%"=="y" set "CHOICE=Y"

if /i "%CHOICE%"=="Y" (
    echo Opening the download page...
    start "" "%GITHUB_DOWNLOAD_URL%%GITHUB_VERSION%.zip"
)


if "%1"=="soft" exit 
pause
goto menu


:: DIAGNOSTICS =========================
:service_diagnostics
cls

sc query BFE | findstr /I "RUNNING" > nul
if !errorlevel!==0 (
    call :PrintGreen "Base Filtering Engine check passed"
) else (
    call :PrintRed "[X] Base Filtering Engine is not running. This service is required for zapret to work"
)
echo:

set "proxyEnabled=0"
set "proxyServer="

for /f "tokens=2*" %%A in ('reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyEnable 2^>nul ^| findstr /i "ProxyEnable"') do (
    if "%%B"=="0x1" set "proxyEnabled=1"
)

if !proxyEnabled!==1 (
    for /f "tokens=2*" %%A in ('reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyServer 2^>nul ^| findstr /i "ProxyServer"') do (
        set "proxyServer=%%B"
    )
    
    call :PrintYellow "[?] System proxy is enabled: !proxyServer!"
    call :PrintYellow "Make sure it's valid or disable it if you don't use a proxy"
) else (
    call :PrintGreen "Proxy check passed"
)
echo:

where netsh >nul 2>nul
if !errorlevel! neq 0  (
    call :PrintRed "[X] netsh command not found, check your PATH variable"
	echo PATH = "%PATH%"
	echo:
	pause
	goto menu
)

netsh interface tcp show global | findstr /i "timestamps" | findstr /i "enabled" > nul
if !errorlevel!==0 (
    call :PrintGreen "TCP timestamps check passed"
) else (
    call :PrintYellow "[?] TCP timestamps are disabled. Enabling timestamps..."
    netsh interface tcp set global timestamps=enabled > nul 2>&1
    if !errorlevel!==0 (
        call :PrintGreen "TCP timestamps successfully enabled"
    ) else (
        call :PrintRed "[X] Failed to enable TCP timestamps"
    )
)
echo:

tasklist /FI "IMAGENAME eq AdguardSvc.exe" | find /I "AdguardSvc.exe" > nul
if !errorlevel!==0 (
    call :PrintRed "[X] Adguard process found. Adguard may cause problems with Discord"
    call :PrintRed "https://github.com/Flowseal/zapret-discord-youtube/issues/417"
) else (
    call :PrintGreen "Adguard check passed"
)
echo:

sc query | findstr /I "Killer" > nul
if !errorlevel!==0 (
    call :PrintRed "[X] Killer services found. Killer conflicts with zapret"
    call :PrintRed "https://github.com/Flowseal/zapret-discord-youtube/issues/2512#issuecomment-2821119513"
) else (
    call :PrintGreen "Killer check passed"
)
echo:

sc query | findstr /I "Intel" | findstr /I "Connectivity" | findstr /I "Network" > nul
if !errorlevel!==0 (
    call :PrintRed "[X] Intel Connectivity Network Service found. It conflicts with zapret"
    call :PrintRed "https://github.com/ValdikSS/GoodbyeDPI/issues/541#issuecomment-2661670982"
) else (
    call :PrintGreen "Intel Connectivity check passed"
)
echo:

set "checkpointFound=0"
sc query | findstr /I "TracSrvWrapper" > nul
if !errorlevel!==0 (
    set "checkpointFound=1"
)

sc query | findstr /I "EPWD" > nul
if !errorlevel!==0 (
    set "checkpointFound=1"
)

if !checkpointFound!==1 (
    call :PrintRed "[X] Check Point services found. Check Point conflicts with zapret"
    call :PrintRed "Try to uninstall Check Point"
) else (
    call :PrintGreen "Check Point check passed"
)
echo:

sc query | findstr /I "SmartByte" > nul
if !errorlevel!==0 (
    call :PrintRed "[X] SmartByte services found. SmartByte conflicts with zapret"
    call :PrintRed "Try to uninstall or disable SmartByte through services.msc"
) else (
    call :PrintGreen "SmartByte check passed"
)
echo:

set "BIN_PATH=%~dp0bin\"
if not exist "%BIN_PATH%\*.sys" (
    call :PrintRed "WinDivert64.sys file NOT found."
)
echo:

set "VPN_SERVICES="
sc query | findstr /I "VPN" > nul
if !errorlevel!==0 (
    for /f "tokens=2 delims=:" %%A in ('sc query ^| findstr /I "VPN"') do (
        if not defined VPN_SERVICES (
            set "VPN_SERVICES=!VPN_SERVICES!%%A"
        ) else (
            set "VPN_SERVICES=!VPN_SERVICES!,%%A"
        )
    )
    call :PrintYellow "[?] VPN services found:!VPN_SERVICES!. Some VPNs can conflict with zapret"
    call :PrintYellow "Make sure that all VPNs are disabled"
) else (
    call :PrintGreen "VPN check passed"
)
echo:

set "dohfound=0"
for /f "delims=" %%a in ('powershell -Command "Get-ChildItem -Recurse -Path 'HKLM:System\CurrentControlSet\Services\Dnscache\InterfaceSpecificParameters\' | Get-ItemProperty | Where-Object { $_.DohFlags -gt 0 } | Measure-Object | Select-Object -ExpandProperty Count"') do (
    if %%a gtr 0 (
        set "dohfound=1"
    )
)
if !dohfound!==0 (
    call :PrintYellow "[?] Make sure you have configured secure DNS in a browser with some non-default DNS service provider,"
    call :PrintYellow "If you use Windows 11 you can configure encrypted DNS in the Settings to hide this warning"
) else (
    call :PrintGreen "Secure DNS check passed"
)
echo:

tasklist /FI "IMAGENAME eq winws.exe" | find /I "winws.exe" > nul
set "winws_running=!errorlevel!"

sc query "WinDivert" | findstr /I "RUNNING STOP_PENDING" > nul
set "windivert_running=!errorlevel!"

if !winws_running! neq 0 if !windivert_running!==0 (
    call :PrintYellow "[?] winws.exe is not running but WinDivert service is active. Attempting to delete WinDivert..."
    
    net stop "WinDivert" >nul 2>&1
    sc delete "WinDivert" >nul 2>&1
    sc query "WinDivert" >nul 2>&1
    if !errorlevel!==0 (
        call :PrintRed "[X] Failed to delete WinDivert. Checking for conflicting services..."
        
        set "conflicting_services=GoodbyeDPI"
        set "found_conflict=0"
        
        for %%s in (!conflicting_services!) do (
            sc query "%%s" >nul 2>&1
            if !errorlevel!==0 (
                call :PrintYellow "[?] Found conflicting service: %%s. Stopping and removing..."
                net stop "%%s" >nul 2>&1
                sc delete "%%s" >nul 2>&1
                if !errorlevel!==0 (
                    call :PrintGreen "Successfully removed service: %%s"
                ) else (
                    call :PrintRed "[X] Failed to remove service: %%s"
                )
                set "found_conflict=1"
            )
        )
        
        if !found_conflict!==0 (
            call :PrintRed "[X] No conflicting services found. Check manually if any other bypass is using WinDivert."
        ) else (
            call :PrintYellow "[?] Attempting to delete WinDivert again..."

            net stop "WinDivert" >nul 2>&1
            sc delete "WinDivert" >nul 2>&1
            sc query "WinDivert" >nul 2>&1
            if !errorlevel! neq 0 (
                call :PrintGreen "WinDivert successfully deleted after removing conflicting services"
            ) else (
                call :PrintRed "[X] WinDivert still cannot be deleted. Check manually if any other bypass is using WinDivert."
            )
        )
    ) else (
        call :PrintGreen "WinDivert successfully removed"
    )
    
    echo:
)

set "conflicting_services=GoodbyeDPI discordfix_zapret winws1 winws2"
set "found_any_conflict=0"
set "found_conflicts="

for %%s in (!conflicting_services!) do (
    sc query "%%s" >nul 2>&1
    if !errorlevel!==0 (
        if "!found_conflicts!"=="" (
            set "found_conflicts=%%s"
        ) else (
            set "found_conflicts=!found_conflicts! %%s"
        )
        set "found_any_conflict=1"
    )
)

if !found_any_conflict!==1 (
    call :PrintRed "[X] Conflicting bypass services found: !found_conflicts!"
    
    set "CHOICE="
    set /p "CHOICE=Do you want to remove these conflicting services? (Y/N) (default: N) "
    if "!CHOICE!"=="" set "CHOICE=N"
    if "!CHOICE!"=="y" set "CHOICE=Y"
    
    if /i "!CHOICE!"=="Y" (
        for %%s in (!found_conflicts!) do (
            call :PrintYellow "Stopping and removing service: %%s"
            net stop "%%s" >nul 2>&1
            sc delete "%%s" >nul 2>&1
            if !errorlevel!==0 (
                call :PrintGreen "Successfully removed service: %%s"
            ) else (
                call :PrintRed "[X] Failed to remove service: %%s"
            )
        )

        net stop "WinDivert" >nul 2>&1
        sc delete "WinDivert" >nul 2>&1
        net stop "WinDivert14" >nul 2>&1
        sc delete "WinDivert14" >nul 2>&1
    )
    
    echo:
)

set "CHOICE="
set /p "CHOICE=Do you want to clear the Discord cache? (Y/N) (default: Y)  "
if "!CHOICE!"=="" set "CHOICE=Y"
if "!CHOICE!"=="y" set "CHOICE=Y"

if /i "!CHOICE!"=="Y" (
    tasklist /FI "IMAGENAME eq Discord.exe" | findstr /I "Discord.exe" > nul
    if !errorlevel!==0 (
        echo Discord is running, closing...
        taskkill /IM Discord.exe /F > nul
        if !errorlevel! == 0 (
            call :PrintGreen "Discord was successfully closed"
        ) else (
            call :PrintRed "Unable to close Discord"
        )
    )

    set "discordCacheDir=%appdata%\discord"

    for %%d in ("Cache" "Code Cache" "GPUCache") do (
        set "dirPath=!discordCacheDir!\%%~d"
        if exist "!dirPath!" (
            rd /s /q "!dirPath!"
            if !errorlevel!==0 (
                call :PrintGreen "Successfully deleted !dirPath!"
            ) else (
                call :PrintRed "Failed to delete !dirPath!"
            )
        ) else (
            call :PrintRed "!dirPath! does not exist"
        )
    )
)
echo:

pause
goto menu


:: GAME SWITCH ========================
:game_switch_status

set "gameFlagFile=%~dp0utils\game_filter.enabled"

if exist "%gameFlagFile%" (
    set "GameFilterStatus=enabled"
    set "GameFilter=1024-65535"
) else (
    set "GameFilterStatus=disabled"
    set "GameFilter=12"
)
exit /b


:game_switch
cls

if not exist "%gameFlagFile%" (
    echo Enabling game filter...
    echo ENABLED > "%gameFlagFile%"
    call :PrintYellow "Restart the zapret to apply the changes"
) else (
    echo Disabling game filter...
    del /f /q "%gameFlagFile%"
    call :PrintYellow "Restart the zapret to apply the changes"
)

pause
goto menu


:: CHECK UPDATES SWITCH =================
:check_updates_switch_status

set "checkUpdatesFlag=%~dp0utils\check_updates.enabled"

if exist "%checkUpdatesFlag%" (
    set "CheckUpdatesStatus=enabled"
) else (
    set "CheckUpdatesStatus=disabled"
)
exit /b


:check_updates_switch
cls

if not exist "%checkUpdatesFlag%" (
    echo Enabling check updates...
    echo ENABLED > "%checkUpdatesFlag%"
) else (
    echo Disabling check updates...
    del /f /q "%checkUpdatesFlag%"
)

pause
goto menu


:: IPSET SWITCH =======================
:ipset_switch_status

set "listFile=%~dp0lists\ipset-all.txt"
for /f %%i in ('type "%listFile%" 2^>nul ^| find /c /v ""') do set "lineCount=%%i"

if !lineCount!==0 (
    set "IPsetStatus=any"
) else (
    findstr /R "^203\.0\.113\.113/32$" "%listFile%" >nul
    if !errorlevel!==0 (
        set "IPsetStatus=none"
    ) else (
        set "IPsetStatus=loaded"
    )
)
exit /b


:ipset_switch
cls

set "listFile=%~dp0lists\ipset-all.txt"
set "backupFile=%listFile%.backup"

if "%IPsetStatus%"=="loaded" (
    echo Switching to none mode...
    
    if not exist "%backupFile%" (
        ren "%listFile%" "ipset-all.txt.backup"
    ) else (
        del /f /q "%backupFile%"
        ren "%listFile%" "ipset-all.txt.backup"
    )
    
    >"%listFile%" (
        echo 203.0.113.113/32
    )
    
) else if "%IPsetStatus%"=="none" (
    echo Switching to any mode...
    
    >"%listFile%" (
        rem Creating empty file
    )
    
) else if "%IPsetStatus%"=="any" (
    echo Switching to loaded mode...
    
    if exist "%backupFile%" (
        del /f /q "%listFile%"
        ren "%backupFile%" "ipset-all.txt"
    ) else (
        echo Error: no backup to restore. Update list from service menu first
        pause
        goto menu
    )
    
)

pause
goto menu


:: IPSET UPDATE =======================
:ipset_update
cls

set "listFile=%~dp0lists\ipset-all.txt"
set "url=https://raw.githubusercontent.com/Flowseal/zapret-discord-youtube/refs/heads/main/.service/ipset-service.txt"

echo Updating ipset-all...

if exist "%SystemRoot%\System32\curl.exe" (
    curl -L -o "%listFile%" "%url%"
) else (
    powershell -Command ^
        "$url = '%url%';" ^
        "$out = '%listFile%';" ^
        "$dir = Split-Path -Parent $out;" ^
        "if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null };" ^
        "$res = Invoke-WebRequest -Uri $url -TimeoutSec 10 -UseBasicParsing;" ^
        "if ($res.StatusCode -eq 200) { $res.Content | Out-File -FilePath $out -Encoding UTF8 } else { exit 1 }"
)

echo Finished

pause
goto menu


:: RUN TESTS =============================
:run_tests
cls

powershell -NoProfile -Command "if ($PSVersionTable -and $PSVersionTable.PSVersion -and $PSVersionTable.PSVersion.Major -ge 2) { exit 0 } else { exit 1 }" >nul 2>&1
if %errorLevel% neq 0 (
    echo PowerShell 2.0 or newer is required.
    echo Please upgrade PowerShell and rerun this script.
    echo.
    pause
    goto menu
)

echo Starting configuration tests in PowerShell window...
echo.
start "" powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0utils\test zapret.ps1"
pause
goto menu


:: ========== NEW YEAR DECOR ==========

:xmas_snow
powershell -Command "$s=@('*','.','o','+'); $line=''; for($i=0;$i -lt 80;$i++){ $line += $s | Get-Random }; Write-Host $line -ForegroundColor White; Write-Host $line -ForegroundColor Red"
exit /b

:xmas_garland
powershell -Command "$c=@('Red','White','Red','White','Red','White','Red','White','Red','White'); foreach($col in $c){ Write-Host 'o' -NoNewline -ForegroundColor $col }; Write-Host ''"
exit /b

:xmas_version
powershell -Command "Write-Host '        Merry Christmas  ^&  Happy New Year!' -ForegroundColor Red"
powershell -Command "Write-Host ('              Version: ' + '%LOCAL_VERSION%' + '   *   *   *') -ForegroundColor White"
exit /b

:xmas_warning
powershell -Command "Write-Host '   [!] Some extra functions (14, 16, 17, 18) can be bugged.' -ForegroundColor Yellow"
powershell -Command "Write-Host '       Manually: utils\FLC\FLC.bat ^| source_opener.bat ^| RobloxThumbnailFixer.bat ^| utils\configsEditor.bat' -ForegroundColor White"
exit /b


:: ========== NEW YEAR MIDNIGHT TRIGGER ==========

:newyear_midnight_check
if not exist "%~dp0source\happynewyear.mp3" exit /b
if exist "%~dp0utils\.ny_played" exit /b

:: Получаем текущие дату и время (не зависит от локали)
for /f %%D in ('powershell -NoProfile -Command "Get-Date -Format dd"') do set "cur_day=%%D"
for /f %%M in ('powershell -NoProfile -Command "Get-Date -Format MM"') do set "cur_month=%%M"
for /f %%H in ('powershell -NoProfile -Command "Get-Date -Format HH"') do set "cur_hour=%%H"

:: Убираем ведущие нули для числового сравнения
set /a cur_day=%cur_day%
set /a cur_month=%cur_month%
set /a cur_hour=%cur_hour%

:: 31 декабря, с 18:00 и до конца дня
if %cur_month%==12 if %cur_day%==31 if %cur_hour% GEQ 18 (
    call :newyear_greeting
    if not exist "%~dp0utils" mkdir "%~dp0utils"
    >"%~dp0utils\.ny_played" echo played
    exit /b
)

:: 1 января, с 00:00 до 06:00
if %cur_month%==1 if %cur_day%==1 if %cur_hour% LSS 6 (
    call :newyear_greeting
    if not exist "%~dp0utils" mkdir "%~dp0utils"
    >"%~dp0utils\.ny_played" echo played
    exit /b
)

exit /b


:newyear_greeting
cls
color 0c

call :xmas_snow
call :xmas_garland
echo.
echo   ================================================================
echo.
echo        *  *  *   H A P P Y   N E W   Y E A R !   *  *  *
echo.
echo   ================================================================
echo.
echo        Thanks for being with us!
echo        Wish your ping was low and Youtube loaded fast
echo        and your Discord always connecting successfuly.
echo.
echo        ZOV ZAPRET wishes you a Happy New Year!
echo        Happy new year! Happy 2027!
echo.
echo   ================================================================
echo.
echo        Press any key to continue to the menu...
echo.
pause >nul
exit /b


:: Utility functions

:PrintGreen
powershell -Command "Write-Host \"%~1\" -ForegroundColor Red"
exit /b

:PrintRed
powershell -Command "Write-Host \"%~1\" -ForegroundColor Red"
exit /b

:PrintYellow
powershell -Command "Write-Host \"%~1\" -ForegroundColor White"
exit /b

:check_command
where %1 >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] %1 not found in PATH
    echo Fix your PATH variable with instructions here https://github.com/Flowseal/zapret-discord-youtube/issues/7490
    pause
    exit /b 1
)
exit /b 0

:check_extracted
set "extracted=1"

if not exist "%~dp0bin\" set "extracted=0"

if "%extracted%"=="0" (
    echo Zov Zapret must be extracted from archive first or bin folder not found for some reason
    pause
    exit
)
exit /b 0
