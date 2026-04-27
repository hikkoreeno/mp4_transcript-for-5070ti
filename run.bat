@echo off
pushd "C:\mp4script"
"C:\Users\hikko\AppData\Local\Programs\Python\Python313\python.exe" main_gui.py
if %ERRORLEVEL% neq 0 (
    echo.
    echo Application failed with error code %ERRORLEVEL%
    pause
)
popd
