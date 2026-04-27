$WshShell = New-Object -ComObject WScript.Shell
$ShortcutPath = Join-Path ([Environment]::GetFolderPath("Desktop")) "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

$VbsPath = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\launch.vbs"
$WorkDir = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"

$Shortcut.TargetPath = "wscript.exe"
$Shortcut.Arguments = "`"$VbsPath`""
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.Description = "Launch MP4 Transcription App"
$Shortcut.Save()

Write-Host "Shortcut updated to use VBScript launcher: $ShortcutPath"
