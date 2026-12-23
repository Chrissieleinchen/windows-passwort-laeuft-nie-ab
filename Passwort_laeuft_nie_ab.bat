@echo off
setlocal
title Passwortablauf abschalten

set "ZIEL=%~1"
if defined ZIEL goto admincheck

set "ZIEL=%USERNAME%"
if /i not "%USERDOMAIN%"=="%COMPUTERNAME%" goto domaene

:admincheck
fltmc >nul 2>&1
if not errorlevel 1 goto los
set "SELF=%~f0"
powershell -NoProfile -Command "$q=[string][char]34; Start-Process -FilePath $env:ComSpec -ArgumentList ('/k '+$q+$q+$env:SELF+$q+' '+$q+$env:ZIEL+$q+$q) -Verb RunAs -ErrorAction Stop"
if errorlevel 1 pause
exit /b

:los
echo Konto: %ZIEL%
echo.
echo [1/2] Maximales Kennwortalter fuer diesen PC auf unbegrenzt setzen
net accounts /maxpwage:unlimited
if errorlevel 1 goto fehler

echo [2/2] "Kennwort laeuft nie ab" fuer das Konto setzen
powershell -NoProfile -Command "try { Set-LocalUser -Name $env:ZIEL -PasswordNeverExpires $true -ErrorAction Stop } catch { Write-Host $_; exit 1 }"
if errorlevel 1 goto fehler

echo.
echo Kontrolle:
net accounts
net user "%ZIEL%"
echo Fertig. Oben muss beim Ablauf des Kennworts "Nie" stehen.
pause
exit /b 0

:domaene
echo Das Konto %USERDOMAIN%\%USERNAME% ist kein lokales Konto.
echo Den Passwortablauf gibt hier die Domaene bzw. Firma vor.
echo Es wurde nichts geaendert.
pause
exit /b 1

:fehler
echo.
echo FEHLER: Der letzte Schritt hat nicht geklappt, Meldung siehe oben.
pause
exit /b 1
