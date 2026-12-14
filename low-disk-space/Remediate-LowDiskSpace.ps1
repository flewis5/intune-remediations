<#
.SYNOPSIS
    Frees disk space by clearing safe-to-delete locations.
.DESCRIPTION
    Clears Windows temp, user temp folders, the Windows Update download cache
    and the Recycle Bin. Does not touch user documents.
#>

$LogDir  = "$env:ProgramData\IntuneRemediations"
$LogFile = "$LogDir\low-disk-space.log"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
function Write-Log($Message) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Message" | Add-Content -Path $LogFile }

function Get-FreeGB {
    $d = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='$($env:SystemDrive)'"
    [math]::Round($d.FreeSpace / 1GB, 2)
}

try {
    $before = Get-FreeGB
    Write-Log "Starting clean-up. Free space before: $before GB"

    # Windows temp
    Remove-Item -Path "$env:SystemRoot\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue

    # Every user's temp folder
    Get-ChildItem -Path "$env:SystemDrive\Users" -Directory -ErrorAction SilentlyContinue | ForEach-Object {
        Remove-Item -Path "$($_.FullName)\AppData\Local\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    }

    # Windows Update download cache (service must be stopped first)
    Stop-Service -Name wuauserv -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$env:SystemRoot\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    Start-Service -Name wuauserv -ErrorAction SilentlyContinue

    # Recycle Bin
    Clear-RecycleBin -DriveLetter $env:SystemDrive.TrimEnd(':') -Force -ErrorAction SilentlyContinue

    $after = Get-FreeGB
    Write-Log "Clean-up finished. Free space after: $after GB (recovered $([math]::Round($after - $before, 2)) GB)"
    Write-Output "Recovered $([math]::Round($after - $before, 2)) GB. Now $after GB free."
    exit 0
}
catch {
    Write-Log "Remediation failed: $($_.Exception.Message)"
    Write-Output "Remediation failed: $($_.Exception.Message)"
    exit 1
}
