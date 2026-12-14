<#
.SYNOPSIS
    Detects when Microsoft Defender signatures are older than the allowed age.
.NOTES
    Exit 1 = out of date (run remediation). Exit 0 = fine.
#>

$MaxAgeDays = 2

try {
    $status = Get-MpComputerStatus
    $age    = $status.AntivirusSignatureAge

    if ($age -gt $MaxAgeDays) {
        Write-Output "Defender signatures are $age days old (max $MaxAgeDays). Version $($status.AntivirusSignatureVersion)"
        exit 1
    }

    Write-Output "OK: Defender signatures are $age days old"
    exit 0
}
catch {
    Write-Output "Detection failed (Defender may not be the active antivirus): $($_.Exception.Message)"
    exit 1
}
