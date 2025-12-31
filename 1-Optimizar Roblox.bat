@echo off
setlocal enabledelayedexpansion

REM  --> Check for permissions
    IF "%PROCESSOR_ARCHITECTURE%" EQU "amd64" (
>nul 2>&1 "%SYSTEMROOT%\SysWOW64\cacls.exe" "%SYSTEMROOT%\SysWOW64\config\system"
) ELSE (
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
)

REM --> If error flag set, we do not have admin.
if '%errorlevel%' NEQ '0' (
    goto UACPrompt
) else ( goto gotAdmin )

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    set params= %*
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0"" %params:"=""%", "", "runas", 1 >> "%temp%\getadmin.vbs"

    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    pushd "%CD%"
    CD /D "%~dp0\data"

set EXE=RobloxPlayerBeta.exe
set GAME=Roblox

title %GAME% Optimizer (By OptiJuegos)
echo Esperando a que inicies %GAME%...

:LOOP
tasklist | find /i "%EXE%" >nul 2>&1
IF ERRORLEVEL 1 (
  GOTO LOOP
) ELSE (
  cls
  GOTO CONTINUE
)

:CONTINUE
qres /x 800 /y 600
timeout /t 15 /nobreak
net stop uxsms
net stop SysMain
net stop DiagTrack
net stop Themes
net stop WSEARCH
net stop wuauserv
net stop WinDefend
net stop FontCache
net stop UevAgentService
net stop TabletInputService
net stop ShellHWDetection
net stop shpamsvc
net stop RemoteRegistry
net stop AJRouter
net stop AssignedAccessManagerSvc
net stop MapsBroker
net stop DPS
taskkill /f /im CompatTelRunner.exe
taskkill /f /im RuntimeBroker.exe
taskkill /f /im StartMenuExperienceHost.exe
taskkill /f /im taskhostw.exe
taskkill /f /im mscorsvw.exe
wmic process where name="%EXE%" CALL setpriority "32768"
wmic process where name="explorer.exe" CALL setpriority "64"
wmic process where name="audiodg.exe" CALL setpriority "64"
wmic process where name="svchost.exe" CALL setpriority "64"
wmic process where name="csrss.exe" CALL setpriority "64"
wmic process where name="winlogon.exe" CALL setpriority "64"
wmic process where name="dwm.exe" CALL setpriority "64"
wmic process where name="ntoskrnl.exe" CALL setpriority "64"
cls

:WAIT
echo Esperando a que cierres %GAME%...
timeout /t 10 /nobreak 
tasklist | find /i "%EXE%" >nul 2>&1
IF ERRORLEVEL 1 (
  GOTO END
) ELSE (
  cls
  GOTO WAIT
)

:END
net start uxsms
net start SysMain
net start DiagTrack
net start Themes
net start WSEARCH
net start wuauserv
net start WinDefend
net start FontCache
net start UevAgentService
net start TabletInputService
net start ShellHWDetection
net start shpamsvc
net start RemoteRegistry
net start AJRouter
net start AssignedAccessManagerSvc
net start MapsBroker
net start DPS
wmic process where name="EXPLORER.exe" CALL setpriority "32"
wmic process where name="audiodg.exe" CALL setpriority "32"
wmic process where name="svchost.exe" CALL setpriority "32"
wmic process where name="csrss.exe" CALL setpriority "32"
wmic process where name="winlogon.exe" CALL setpriority "32"
wmic process where name="dwm.exe" CALL setpriority "32"
wmic process where name="ntoskrnl.exe" CALL setpriority "32"
