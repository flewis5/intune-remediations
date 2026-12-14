<#
.SYNOPSIS
    Detects when the Windows Time service is not running or has not synced recently.
.NOTES
    Exit 1 = problem (run remediation). Exit 0 = fine.
#>

$MaxHoursSinceSync = 24

try {
    $service = Get-Service -Name W32Time -ErrorAction Stop
    if ($service.Status -ne 'Running') {
        Write-Output "Windows Time service is $($service.Status)"
        exit 1
    }

    $statusText = w32tm /query /status 2>&1 | Out-String
    $line = ($statusText -split "`r?`n") | Where-Object { $_ -match '^Last Successful Sync Time:' } | Select-Object -First 1

    if (-not $line -or $line -match 'unspecified') {
        Write-Output "No successful time sync recorded"
        exit 1
    }

    $lastSync = [datetime]::Parse(($line -replace '^Last Successful Sync Time:\s*', '').Trim())
    $hours    = [math]::Round(((Get-Date) - $lastSync).TotalHours, 1)

    if ($hours -gt $MaxHoursSinceSync) {
        Write-Output "Last time sync was $hours hours ago"
        exit 1
    }

    Write-Output "OK: last time sync $hours hours ago"
    exit 0
}
catch {
    Write-Output "Detection failed: $($_.Exception.Message)"
    exit 1
}
