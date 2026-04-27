$WshShell = New-Object -ComObject WScript.Shell
$ShortcutPath = Join-Path ([Environment]::GetFolderPath("Desktop")) "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

# Use pythonw to prevent command prompt from showing up
$PythonExe = (Get-Command pythonw.exe -ErrorAction SilentlyContinue).Source
if (-not $PythonExe) {
    $PythonExe = (Get-Command python.exe).Source
}

$ScriptPath = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\main_gui.py"
$WorkDir = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"

$Shortcut.TargetPath = $PythonExe
$Shortcut.Arguments = "`"$ScriptPath`""
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.Description = "Launch MP4 Transcription App"
$Shortcut.Save()

Write-Host "Shortcut created at: $ShortcutPath"
