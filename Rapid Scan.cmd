@echo off
rem Opens Rapid_Scan.html in its own Edge (or Chrome) window. Its profile folder keeps scores apart from normal browsing.
setlocal
set "PAGE=%~dp0Rapid_Scan.html"
if not exist "%PAGE%" goto unzip
set "BROWSER="
for %%E in (
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
) do if not defined BROWSER if exist %%E set "BROWSER=%%~E"
if not defined BROWSER goto nobrowser
start "" "%BROWSER%" --app="file:///%PAGE%" --user-data-dir="%LocalAppData%\Rapid Scan" --no-first-run --no-default-browser-check
exit /b 0

:unzip
echo Rapid_Scan.html was not found next to this file.
echo Right-click the zip file, choose Extract All, then open Rapid Scan from the new folder.
pause
exit /b 1

:nobrowser
echo Rapid Scan needs Microsoft Edge or Google Chrome. Ask your IT team to install one.
pause
exit /b 1
