<#
.SYNOPSIS
    Restarts the Windows Time service and forces a resync.
#>

$LogDir  = "$env:ProgramData\IntuneRemediations"
$LogFile = "$LogDir\time-sync.log"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
function Write-Log($Message) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Message" | Add-Content -Path $LogFile }

try {
    Write-Log "Starting time sync fix"

    Set-Service -Name W32Time -StartupType Automatic
    Restart-Service -Name W32Time -Force -ErrorAction Stop
    Start-Sleep -Seconds 5

    $result = w32tm /resync /force 2>&1 | Out-String
    Write-Log "Resync result: $($result.Trim())"

    Write-Output "Time service restarted and resync requested"
    exit 0
}
catch {
    Write-Log "Remediation failed: $($_.Exception.Message)"
    Write-Output "Remediation failed: $($_.Exception.Message)"
    exit 1
}
