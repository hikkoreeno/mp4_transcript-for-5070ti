$content = Get-Content 'launch_tmp.txt' -Raw
$encoding = [System.Text.Encoding]::GetEncoding(932)
[System.IO.File]::WriteAllText('launch.vbs', $content, $encoding)
Write-Host "VBScript saved with Shift-JIS encoding."
