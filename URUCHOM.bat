@echo off
setlocal
cd /d "%~dp0"
title SERWER_ZPL - DEBUG FIX

set "LOG=%~dp0logs/debug_start_serwer.log"
set "CFG=%~dp0config.json"
set "SERVER=%~dp0server.exe"
set "TMPPS=%TEMP%\zpl_debug_info.ps1"

echo =============================================> "%LOG%"
echo SERWER_ZPL DEBUG FIX %date% %time%>> "%LOG%"
echo Folder: %~dp0>> "%LOG%"
echo =============================================>> "%LOG%"

echo =============================================
echo SERWER_ZPL - DEBUG FIX
echo Folder: %~dp0
echo Log: %LOG%
echo =============================================
echo.

echo [1/8] Sprawdzam server.exe...
echo [1/8] Sprawdzam server.exe...>> "%LOG%"
if not exist "%SERVER%" goto ERR_SERVER

echo [2/8] Sprawdzam config.json...
echo [2/8] Sprawdzam config.json...>> "%LOG%"
if not exist "%CFG%" goto ERR_CFG

echo [3/8] Pokazuje config.json...
echo [3/8] Pokazuje config.json...>> "%LOG%"
type "%CFG%" >> "%LOG%"
echo ----- CONFIG JSON -----
type "%CFG%"
echo -----------------------
echo.

echo [4/8] Sprawdzam PowerShell...
echo [4/8] Sprawdzam PowerShell...>> "%LOG%"
where powershell >nul 2>nul
if errorlevel 1 goto ERR_PS

echo [5/8] Sprawdzam DNS serwer-zpl...
echo [5/8] Sprawdzam DNS serwer-zpl...>> "%LOG%"
ping -n 1 serwer-zpl >> "%LOG%" 2>&1

echo [6/8] Uruchamiam server.exe i testuje health...
echo [6/8] Uruchamiam server.exe i testuje health...>> "%LOG%"
start "SERWER_ZPL" "%SERVER%"
timeout /t 2 /nobreak >nul
powershell -NoProfile -Command "try { $r=Invoke-WebRequest -UseBasicParsing http://127.0.0.1:5000/health -TimeoutSec 5; Write-Host '[OK] health lokalny dziala'; Add-Content -Path '%LOG%' -Value '[OK] health lokalny dziala' } catch { Write-Host '[BLAD] health lokalny nie dziala'; Add-Content -Path '%LOG%' -Value ('[BLAD] health lokalny nie dziala: ' + $_.Exception.Message) }"


del "%TMPPS%" >nul 2>nul
echo.
echo -----------------------
echo KONFIGURACJA DRUKARKI
echo -----------------------
echo.
> "%TMPPS%" echo $c = Get-Content -Raw '%CFG%' ^| ConvertFrom-Json
>> "%TMPPS%" echo Write-Host ('Aktualne IP drukarki: ' + $c.zebra_ip)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%"
del "%TMPPS%" >nul 2>nul
set /p ip_drukarki=IP DRUKARKI (jesli bez zmian to nacisnij Enter, domyslnie=192.168.2.109):
if "%ip_drukarki%"=="" set ip_drukarki=192.168.2.109
echo Wybrano IP drukarki: %ip_drukarki%
echo Wybrano IP drukarki: %ip_drukarki%>> "%LOG%"

echo.
> "%TMPPS%" echo $c = Get-Content -Raw '%CFG%' ^| ConvertFrom-Json
>> "%TMPPS%" echo Write-Host ('Aktualny port drukarki: ' + $c.zebra_port)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%"
del "%TMPPS%" >nul 2>nul
set /p port_drukarki=PORT DRUKARKI (jesli bez zmian to nacisnij Enter, domyslnie=9100):
if "%port_drukarki%"=="" set port_drukarki=9100
echo Wybrano port drukarki: %port_drukarki%
echo Wybrano port drukarki: %port_drukarki%>> "%LOG%"

echo.
echo Aktualizuje config.json z nowym IP i portem drukarki...
echo Aktualizuje config.json z nowym IP i portem drukarki...>> "%LOG%"
> "%TMPPS%" echo $c = Get-Content -Raw '%CFG%' ^| ConvertFrom-Json
>> "%TMPPS%" echo $c.zebra_ip = '%ip_drukarki%'
>> "%TMPPS%" echo $c.zebra_port = [int]'%port_drukarki%'
>> "%TMPPS%" echo $c ^| ConvertTo-Json -Depth 10 ^| Set-Content '%CFG%'
powershell -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%"
if errorlevel 1 (
  echo [BLAD] Nie udalo sie zaktualizowac config.json
  echo [BLAD] Nie udalo sie zaktualizowac config.json>> "%LOG%"
) else (
  echo [OK] config.json zaktualizowany
  echo [OK] config.json zaktualizowany>> "%LOG%"
)

echo.
echo [7/8] Odczytuje zebra_ip i zebra_port z config.json...
echo [7/8] Odczytuje zebra_ip i zebra_port z config.json...>> "%LOG%"
> "%TMPPS%" echo $c = Get-Content -Raw '%CFG%' ^| ConvertFrom-Json
>> "%TMPPS%" echo Write-Host ('IP drukarki: ' + $c.zebra_ip)
>> "%TMPPS%" echo Write-Host ('Port drukarki: ' + $c.zebra_port)
@REM >> "%TMPPS%" echo Write-Host ('Printer URL: ' + $c.printer_ip)
>> "%TMPPS%" echo Add-Content -Path '%LOG%' -Value ('IP drukarki: ' + $c.zebra_ip)
>> "%TMPPS%" echo Add-Content -Path '%LOG%' -Value ('Port drukarki: ' + [string]$c.zebra_port)
@REM >> "%TMPPS%" echo Add-Content -Path '%LOG%' -Value ('Printer URL: ' + $c.printer_ip)
powershell -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%"
if errorlevel 1 (
  echo [BLAD] Nie udalo sie odczytac pol z config.json
  echo [BLAD] Nie udalo sie odczytac pol z config.json>> "%LOG%"
)

echo.
echo [8/8] Test polaczenia do drukarki...
echo [8/8] Test polaczenia do drukarki...>> "%LOG%"
> "%TMPPS%" echo $c = Get-Content -Raw '%CFG%' ^| ConvertFrom-Json
>> "%TMPPS%" echo try {
>> "%TMPPS%" echo   $t = Test-NetConnection $c.zebra_ip -Port $c.zebra_port -WarningAction SilentlyContinue
>> "%TMPPS%" echo   Write-Host ('TcpTestSucceeded: ' + $t.TcpTestSucceeded)
>> "%TMPPS%" echo   Add-Content -Path '%LOG%' -Value ('TcpTestSucceeded: ' + [string]$t.TcpTestSucceeded)
>> "%TMPPS%" echo } catch {
>> "%TMPPS%" echo   Write-Host '[BLAD] Test-NetConnection nie udal sie'
>> "%TMPPS%" echo   Add-Content -Path '%LOG%' -Value ('[BLAD] Test-NetConnection: ' + $_.Exception.Message)
>> "%TMPPS%" echo }
powershell -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%"
if errorlevel 1 (
  echo [BLAD] Problem przy tescie polaczenia do nowej drukarki
  echo [BLAD] Problem przy tescie polaczenia do nowej drukarki>> "%LOG%"
)

del "%TMPPS%" >nul 2>nul  
pause
exit /b 0

:ERR_SERVER
echo [BLAD] Nie znaleziono server.exe
echo [BLAD] Nie znaleziono server.exe>> "%LOG%"
pause
exit /b 1

:ERR_CFG
echo [BLAD] Nie znaleziono config.json
echo [BLAD] Nie znaleziono config.json>> "%LOG%"
pause
exit /b 1

:ERR_PS
echo [BLAD] PowerShell nie jest dostepny
echo [BLAD] PowerShell nie jest dostepny>> "%LOG%"
pause
exit /b 1
