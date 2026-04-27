$WshShell = New-Object -ComObject WScript.Shell
$ShortcutPath = Join-Path ([Environment]::GetFolderPath("Desktop")) "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

$BatPath = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\run.bat"
$WorkDir = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"

$Shortcut.TargetPath = $BatPath
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.Description = "Launch MP4 Transcription App"
$Shortcut.Save()

Write-Host "Shortcut updated to point to run.bat: $ShortcutPath"
