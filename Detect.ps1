<#
.SYNOPSIS
    Detection script for Uptime Reminder.
.DESCRIPTION
    Checks if the uptime is greater than 14 days.
#>

param(
    [int]$ThresholdDays = 7
)
$thresholdDays = $ThresholdDays

$os = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $os.LastBootUpTime
$uptimeDays = [math]::Round($uptime.TotalDays, 1)

if ($uptimeDays -gt $thresholdDays) {
    Write-Output "Non-Compliant: Uptime is $uptimeDays days (threshold: $thresholdDays)."
    Write-Output "Neustart empfohlen, um Leistung und Sicherheit sicherzustellen."
    Write-Output "Restart recommended to ensure performance and security."
    exit 1
}

Write-Output "Compliant: Uptime is $uptimeDays days."

exit 0