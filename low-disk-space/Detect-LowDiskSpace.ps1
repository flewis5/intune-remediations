<#
.SYNOPSIS
    Detects when the system drive has less free space than the threshold.
.NOTES
    Exit 1 = low disk space (run remediation). Exit 0 = fine.
#>

$ThresholdGB = 10

try {
    $drive  = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='$($env:SystemDrive)'"
    $freeGB = [math]::Round($drive.FreeSpace / 1GB, 2)

    if ($freeGB -lt $ThresholdGB) {
        Write-Output "Low disk space: $freeGB GB free on $($env:SystemDrive) (threshold $ThresholdGB GB)"
        exit 1
    }

    Write-Output "OK: $freeGB GB free on $($env:SystemDrive)"
    exit 0
}
catch {
    Write-Output "Detection failed: $($_.Exception.Message)"
    exit 1
}
