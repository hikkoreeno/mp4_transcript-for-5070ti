$desktopPath = "c:\Users\hikko\OneDrive\MUSIC\デスクトップ"
$targetFile = Join-Path $desktopPath "MP4_Transcriber.bat"
$content = "@echo off`r`ncd /d `"c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script`"`r`nstart start_here.bat"

# Shift-JIS (932) で保存することで、バッチファイル内の日本語パスを正しく認識させる
$encoding = [System.Text.Encoding]::GetEncoding(932)
[System.IO.File]::WriteAllText($targetFile, $content, $encoding)

Write-Host "Desktop Batch Launcher created: $targetFile"
