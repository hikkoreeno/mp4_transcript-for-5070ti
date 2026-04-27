$sh = New-Object -ComObject WScript.Shell
$dt = $sh.SpecialFolders("Desktop")
$dc = $sh.SpecialFolders("MyDocuments")

# 日本語名のフォルダをワイルドカードで探す
$antidir = Get-ChildItem $dc -Directory | Where-Object { $_.Name -like "Antigravity*" } | Select-Object -First 1
if (-not $antidir) { 
    Write-Error "Could not find Antigravity folder"
    exit 1
}

$projdir = Join-Path $antidir.FullName "mp4script"
$target = Join-Path $projdir "start_here.bat"
$dest = Join-Path $dt "Start_MP4_Transcription.bat"

$lines = @(
    "@echo off",
    "cd /d `"$projdir`"",
    "call `"$target`""
)
$content = $lines -join "`r`n"

# Shift-JISで保存
$encoding = [System.Text.Encoding]::GetEncoding(932)
[System.IO.File]::WriteAllText($dest, $content, $encoding)

Write-Host "Desktop Launcher created successfully at: $dest"
