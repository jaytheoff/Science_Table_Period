@echo off
setlocal

set "LOVE_DIR=%ProgramFiles%\LOVE"
set "Lanthanides_ROOT=%~dp0."
set "Lanthanides_OUTPUT=%~dp0Build"
set "Lanthanides_ARCHIVE=%TEMP%\SMS-%RANDOM%-%RANDOM%.zip"
set "Lanthanides_LOVE=%TEMP%\SMS-%RANDOM%-%RANDOM%.love"

if not exist "%LOVE_DIR%\love.exe" (
    echo Could not find LÖVE at "%LOVE_DIR%".
    echo Install LÖVE before building the Windows game.
    exit /b 1
)

if not exist "%Lanthanides_OUTPUT%" mkdir "%Lanthanides_OUTPUT%"
if errorlevel 1 (
    echo Could not create the output folder "%Lanthanides_OUTPUT%".
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $files = Get-ChildItem -LiteralPath $env:SMS_ROOT -Force | Where-Object { $_.Name -notin @('.git', 'dist', 'run.bat', 'build.bat') } | ForEach-Object FullName; if (-not $files) { throw 'No game files found.' }; Compress-Archive -LiteralPath $files -DestinationPath $env:SMS_ARCHIVE -Force; Move-Item -LiteralPath $env:SMS_ARCHIVE -Destination $env:SMS_LOVE -Force"
if errorlevel 1 goto failed

copy /b "%LOVE_DIR%\love.exe"+"%Lanthanides_LOVE%" "%Lanthanides_OUTPUT%\Lanthanides_Projet.exe" >nul
if errorlevel 1 goto failed

for %%F in ("%LOVE_DIR%\*.dll") do (
    copy /y "%%~fF" "%Lanthanides_OUTPUT%\" >nul
    if errorlevel 1 goto failed
)

del /q "%Lanthanides_ARCHIVE%" >nul 2>&1
del /q "%Lanthanides_LOVE%" >nul 2>&1

echo Build complete: "%Lanthanides_OUTPUT%"
echo Share the entire dist folder so the game has its required DLLs.
exit /b 0

:failed
del /q "%Lanthanides_ARCHIVE%" >nul 2>&1
del /q "%Lanthanides_LOVE%" >nul 2>&1
echo Build failed. Check your fuckin' gg ez LÖVE installation and try again.
exit /b 1
