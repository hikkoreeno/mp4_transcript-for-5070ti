@echo off
echo Cleaning up existing MP4 Transcription processes...
taskkill /F /IM python.exe /T >nul 2>&1
taskkill /F /IM pythonw.exe /T >nul 2>&1
taskkill /F /IM MP4Transcriber.exe /T >nul 2>&1
echo Done. You can now try launching the app again.
pause
