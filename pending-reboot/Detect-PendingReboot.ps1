<#
.SYNOPSIS
    Detects when a device has not restarted for longer than the allowed number of days.
.NOTES
    Exit 1 = restart overdue (run remediation). Exit 0 = fine.
    Runs as the logged-on user so the remediation can show a notification.
#>

$MaxDaysSinceBoot = 7

try {
    $lastBoot = (Get-CimInstance -ClassName Win32_OperatingSystem).LastBootUpTime
    $days     = [math]::Round(((Get-Date) - $lastBoot).TotalDays, 1)

    if ($days -gt $MaxDaysSinceBoot) {
        Write-Output "Device has not restarted for $days days"
        exit 1
    }

    Write-Output "OK: last restart $days days ago"
    exit 0
}
catch {
    Write-Output "Detection failed: $($_.Exception.Message)"
    exit 0
}
