@echo off
echo === SERWER_ZPL - PROSTE TESTY ===
echo.
echo 1. LOKALNY HEALTH:
powershell -NoProfile -Command "try { Invoke-WebRequest -UseBasicParsing http://127.0.0.1:5000/health -TimeoutSec 3 | Out-Null; echo [OK] Serwer dziala } catch { echo [BLAD] Serwer nie dziala }"

echo.
echo 2. SERWER-ZPL:
powershell -NoProfile -Command "$p=Test-NetConnection serwer-zpl -WarningAction SilentlyContinue; if ($p.PingSucceeded) { echo [OK] serwer-zpl OK } else { echo [BLAD] serwer-zpl nie odpowiada }"

echo.
echo 3. DRUKARKA PING:
powershell -NoProfile -Command "$p=Test-NetConnection 192.168.2.109 -WarningAction SilentlyContinue; if ($p.PingSucceeded) { echo [OK] Drukarka w sieci } else { echo [BLAD] Drukarka nie odpowiada }"

echo.
echo 4. PORT DRUKARKI:
powershell -NoProfile -Command "$t=Test-NetConnection 192.168.2.109 -Port 9100 -WarningAction SilentlyContinue; if ($t.TcpTestSucceeded) { echo [OK] Port 9100 OK } else { echo [BLAD] Port 9100 nie odpowiada }"

echo.
echo 5. ENDPOINT DRUK:
powershell -NoProfile -Command "try { Invoke-WebRequest -UseBasicParsing 'http://serwer-zpl:5000/print?name=TEST' -TimeoutSec 5 | Out-Null; echo [OK] Drukowanie OK } catch { echo [BLAD] Drukowanie nie dziala }"

echo.
echo === GOTOWE ===
echo Wszystkie [OK] = system dziala
pause
