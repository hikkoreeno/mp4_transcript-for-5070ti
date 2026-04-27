$WshShell = New-Object -ComObject WScript.Shell
$DesktopPath = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $DesktopPath "MP4 Transcriber.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)

# フォルダパス (全角スペースや日本語を含む可能性があるため、慎重に扱う)
$WorkDir = "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"

# cmd.exe /c を経由することで、作業ディレクトリ (WorkingDirectory) から相対的に VBS を実行させる
# これにより、ショートカットの「リンク先」に日本語パスが混入して文字化けするのを防ぐ
$Shortcut.TargetPath = "cmd.exe"
$Shortcut.Arguments = "/c start /min wscript.exe launch.vbs"
$Shortcut.WorkingDirectory = $WorkDir
$Shortcut.WindowStyle = 7 # 最小化 (一瞬黒い画面が出るのを抑える)
$Shortcut.IconLocation = "shell32.dll, 161" # ビデオのようなアイコン
$Shortcut.Save()

Write-Host "Shortcut recreated with CMD wrapper: $ShortcutPath"
