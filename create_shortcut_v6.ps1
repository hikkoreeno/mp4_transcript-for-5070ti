$WshShell = New-Object -ComObject WScript.Shell
$DesktopPath = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $DesktopPath "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

# PowerShellを最小化ウィンドウで実行し、スクリプトを呼び出す
$Shortcut.TargetPath = "powershell.exe"
$Shortcut.Arguments = "-ExecutionPolicy Bypass -WindowStyle Hidden -File `"c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\launch.ps1`""
$Shortcut.WorkingDirectory = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"
$Shortcut.IconLocation = "shell32.dll, 161"
$Shortcut.Save()

Write-Host "Shortcut recreated with PowerShell launcher: $ShortcutPath"
