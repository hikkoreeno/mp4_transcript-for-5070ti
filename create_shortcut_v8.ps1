$WshShell = New-Object -ComObject WScript.Shell
$DesktopPath = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $DesktopPath "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

$TargetExe = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\MP4Transcriber.exe"
$WorkDir = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"

$Shortcut.TargetPath = $TargetExe
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.Description = "Launch MP4 Transcription App"
$Shortcut.Save()

Write-Host "Shortcut updated to point directly to EXE: $ShortcutPath"
