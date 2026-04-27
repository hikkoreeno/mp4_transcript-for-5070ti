$desktopPath = "c:\Users\hikko\OneDrive\MUSIC\デスクトップ"
$targetFile = $desktopPath + "\MP4_Transcriber.bat"
$lines = @(
    '@echo off',
    'cd /d "c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script"',
    'start start_here.bat'
)
$content = $lines -join "`r`n"

$encoding = [System.Text.Encoding]::GetEncoding(932)
[System.IO.File]::WriteAllText($targetFile, $content, $encoding)

Write-Host "Desktop Batch Launcher created successfully at: $targetFile"
