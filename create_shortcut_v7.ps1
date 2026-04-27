$WshShell = New-Object -ComObject WScript.Shell
$DesktopPath = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $DesktopPath "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

# OneDriveのドキュメントフォルダを動的に取得する
$DocumentsPath = [Environment]::GetFolderPath("MyDocuments")
$TargetDir = Join-Path $DocumentsPath "Antigravity ファイル\mp4script"
$PsScript = Join-Path $TargetDir "launch.ps1"

# PowerShell経由で起動
# 引数を短くするため、-File を使用
$Shortcut.TargetPath = "powershell.exe"
$Shortcut.Arguments = "-ExecutionPolicy Bypass -WindowStyle Hidden -File `"$PsScript`""
$Shortcut.WorkingDirectory = $TargetDir
$Shortcut.IconLocation = "shell32.dll, 161"
$Shortcut.Save()

Write-Host "Shortcut updated with dynamic path: $ShortcutPath"
Write-Host "Resolved Target: $PsScript"
