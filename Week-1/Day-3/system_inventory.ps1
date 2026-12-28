# Day 3: Safe Read-Only System Hardware & OS Inventory
$ErrorActionPreference = "Stop"

$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$ramGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$diskFreeGB = [math]::Round($disk.FreeSpace / 1GB, 2)
$diskTotalGB = [math]::Round($disk.Size / 1GB, 2)

Write-Output "Day 3: System Hardware & OS Inventory"
Write-Output "----------------------------------------"
Write-Output "OS          : $($os.Caption) ($($os.OSArchitecture))"
Write-Output "OS Version  : $($os.Version)"
Write-Output "CPU         : $($cpu.Name.Trim())"
Write-Output "Total RAM   : $ramGB GB"
Write-Output "C: Drive    : $diskFreeGB GB free / $diskTotalGB GB total"
