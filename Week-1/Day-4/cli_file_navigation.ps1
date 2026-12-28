$sandbox = Join-Path $env:TEMP "ey_dsci_week1_sandbox"
if (Test-Path $sandbox) {
    Remove-Item -Path $sandbox -Recurse -Force
}

$logsDir = Join-Path $sandbox "logs"
$archiveDir = Join-Path $sandbox "archive"
New-Item -ItemType Directory -Path $logsDir, $archiveDir -Force | Out-Null

$sampleFile = Join-Path $logsDir "sample_event.txt"
Set-Content -Path $sampleFile -Value "Week 1 CLI navigation verified" -Encoding UTF8
$hashBefore = (Get-FileHash -Path $sampleFile -Algorithm SHA256).Hash

$copiedFile = Join-Path $archiveDir "sample_event_copy.txt"
Copy-Item -Path $sampleFile -Destination $copiedFile
$hashAfter = (Get-FileHash -Path $copiedFile -Algorithm SHA256).Hash

Write-Output "Day 4: CLI File Navigation & Integrity Check"
Write-Output "Sandbox Path    : $sandbox"
Write-Output "SHA-256 (orig)  : $hashBefore"
Write-Output "SHA-256 (copy)  : $hashAfter"
Write-Output "Integrity Match : $($hashBefore -eq $hashAfter)"

Remove-Item -Path $sandbox -Recurse -Force
