# Day 4: Safe CLI File Navigation and Integrity Exercise
$ErrorActionPreference = "Stop"

$sandbox = Join-Path $env:TEMP "ey_dsci_week1_sandbox"
if (Test-Path $sandbox) {
    Remove-Item -Path $sandbox -Recurse -Force
}

try {
    # 1. Create isolated directory structure
    $logsDir = Join-Path $sandbox "logs"
    $archiveDir = Join-Path $sandbox "archive"
    New-Item -ItemType Directory -Path $logsDir, $archiveDir -Force | Out-Null

    # 2. Create sample file and compute SHA-256 hash
    $sampleFile = Join-Path $logsDir "sample_event.txt"
    Set-Content -Path $sampleFile -Value "2026-12-28 INFO Week1 CLI navigation verified" -Encoding UTF8
    $hashBefore = (Get-FileHash -Path $sampleFile -Algorithm SHA256).Hash

    # 3. Copy and verify integrity
    $copiedFile = Join-Path $archiveDir "sample_event_copy.txt"
    Copy-Item -Path $sampleFile -Destination $copiedFile
    $hashAfter = (Get-FileHash -Path $copiedFile -Algorithm SHA256).Hash

    if ($hashBefore -ne $hashAfter) {
        throw "Integrity check failed: SHA-256 mismatch!"
    }

    # 4. List sandbox contents
    $items = Get-ChildItem -Path $sandbox -Recurse -File
    if ($items.Count -ne 2) {
        throw "Expected 2 files in sandbox, found $($items.Count)"
    }

    Write-Output "Day 4: CLI File Navigation & Integrity Exercise"
    Write-Output "-----------------------------------------------"
    Write-Output "Sandbox Path    : $sandbox"
    Write-Output "Files Created   : $($items.Count)"
    Write-Output "SHA-256 (orig)  : $hashBefore"
    Write-Output "SHA-256 (copy)  : $hashAfter"
    Write-Output "Integrity Match : True"
    Write-Output "All Day 4 CLI checks passed."
}
finally {
    if (Test-Path $sandbox) {
        Remove-Item -Path $sandbox -Recurse -Force
    }
}
