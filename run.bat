@echo off
setlocal

set "LOVE_EXE=%ProgramFiles%\LOVE\love.exe"

if not exist "%LOVE_EXE%" (
    where.exe love.exe >nul 2>&1
    if errorlevel 1 (
        echo Could not find love.exe. Install LÖVE on your own computer or maybe.. like add it to PATH.
        pause
        exit /b 1
    )
    set "LOVE_EXE=love.exe"
)

"%LOVE_EXE%" "%~dp0."
exit /b %errorlevel%
