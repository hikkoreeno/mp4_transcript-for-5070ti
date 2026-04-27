$WshShell = New-Object -ComObject WScript.Shell
$DesktopPath = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $DesktopPath "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

# 動作が確認できた start_here.bat を直接実行するように設定
$TargetBat = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\start_here.bat"
$WorkDir = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"

$Shortcut.TargetPath = $TargetBat
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.Description = "Launch MP4 Transcription App"
$Shortcut.IconLocation = "shell32.dll, 161" # ビデオのようなアイコン
$Shortcut.Save()

Write-Host "Final shortcut created pointing to start_here.bat: $ShortcutPath"
