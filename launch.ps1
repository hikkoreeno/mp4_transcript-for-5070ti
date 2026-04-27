# このスクリプトは、実行ファイルの場所を自動的に特定してアプリを起動します。
$ErrorActionPreference = "SilentlyContinue"

# スクリプトがあるフォルダを取得
$ScriptDir = $PSScriptRoot
if (-not $ScriptDir) {
    $ScriptDir = Split-Path $MyInvocation.MyCommand.Path -Parent
}

Set-Location -Path $ScriptDir

# Pythonの実行パスを自動で探す
$PythonExe = "C:\Users\hikko\AppData\Local\Programs\Python\Python313\pythonw.exe"
if (-not (Test-Path $PythonExe)) {
    $PythonExe = (Get-Command pythonw.exe).Source
}
if (-not $PythonExe) {
    $PythonExe = "pythonw.exe"
}

# 起動
Start-Process -FilePath $PythonExe -ArgumentList "`"$ScriptDir\main_gui.py`"" -WindowStyle Hidden
