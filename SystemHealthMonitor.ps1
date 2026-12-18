# Windows System Health Monitor
# Author: Amia Lee
# Version: 1.0
# Purpose: Automate Windows system diagnostics and reporting
# Compatible with Windows PowerShell 5.1

$ErrorActionPreference = "Stop"

# 1. Create a timestamped report directory

$ProjectPath = Join-Path $env:USERPROFILE "SystemHealthMonitor"
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss-fff"
$ReportPath = Join-Path $ProjectPath "Reports\$Timestamp"

New-Item -Path $ReportPath -ItemType Directory -Force | Out-Null

Write-Host "Starting Windows System Health Monitor..." -ForegroundColor Cyan

# 2. Collect operating system and memory information

$OS = Get-CimInstance -ClassName Win32_OperatingSystem

$TotalRAM = $OS.TotalVisibleMemorySize
$FreeRAM = $OS.FreePhysicalMemory
$UsedRAM = $TotalRAM - $FreeRAM
$RAMUsage = ($UsedRAM / $TotalRAM) * 100

# 3. Evaluate memory utilization

if ($RAMUsage -ge 90) {
    $MemoryStatus = "CRITICAL"
    $AlertColor = "Red"
} elseif ($RAMUsage -ge 80) {
    $MemoryStatus = "WARNING"
    $AlertColor = "Yellow"
} else {
    $MemoryStatus = "NORMAL"
    $AlertColor = "Green"
}

Write-Host "RAM Usage: $([math]::Round($RAMUsage, 2))%"
Write-Host "Memory Status: $MemoryStatus" -ForegroundColor $AlertColor

# 4. Generate system summary report

[PSCustomObject]@{
    Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    OperatingSystem = $OS.Caption
    Architecture = $OS.OSArchitecture
    TotalRAMGB = [math]::Round($TotalRAM / 1MB, 2)
    UsedRAMGB = [math]::Round($UsedRAM / 1MB, 2)
    FreeRAMGB = [math]::Round($FreeRAM / 1MB, 2)
    RAMUsagePercent = [math]::Round($RAMUsage, 2)
    MemoryStatus = $MemoryStatus
    LastBootTime = $OS.LastBootUpTime
} | Export-Csv -Path "$ReportPath\SystemSummary.csv" -NoTypeInformation -Encoding UTF8

Write-Host "System summary exported."

# 5. Identify the top 10 memory-intensive processes

Get-Process |
Sort-Object WorkingSet64 -Descending |
Select-Object -First 10 Name, Id,
@{Name="MemoryMB";Expression={[math]::Round($_.WorkingSet64 / 1MB, 2)}} |
Export-Csv -Path "$ReportPath\TopProcesses.csv" -NoTypeInformation -Encoding UTF8

Write-Host "Process report exported."

# 6. Analyze disk storage

Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" |
Where-Object {$_.Size -gt 0} |
Select-Object DeviceID,
@{Name="TotalGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
@{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
@{Name="UsedPercent";Expression={[math]::Round((($_.Size - $_.FreeSpace) / $_.Size) * 100, 2)}} |
Export-Csv -Path "$ReportPath\DiskStorage.csv" -NoTypeInformation -Encoding UTF8

Write-Host "Disk storage report exported."

# 7. Collect running Windows services

Get-Service |
Where-Object {$_.Status -eq "Running"} |
Select-Object Name, DisplayName, Status |
Sort-Object DisplayName |
Export-Csv -Path "$ReportPath\RunningServices.csv" -NoTypeInformation -Encoding UTF8

Write-Host "Windows services report exported."

# 8. Display completion message

Write-Host ""
Write-Host "System health monitoring completed." -ForegroundColor Green
Write-Host "Reports saved to: $ReportPath"

Invoke-Item $ReportPath