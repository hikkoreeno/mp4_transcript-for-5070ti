@echo off
cd /d "%~dp0"
echo Launching MP4 Transcriber...
python main_gui.py
if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERROR] The application failed to start (Code: %ERRORLEVEL%).
    pause
)
