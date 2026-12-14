<#
.SYNOPSIS
    Forces a Microsoft Defender signature update.
.DESCRIPTION
    Tries the normal update source first, then falls back to Microsoft Update.
#>

$LogDir  = "$env:ProgramData\IntuneRemediations"
$LogFile = "$LogDir\defender-signatures.log"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
function Write-Log($Message) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Message" | Add-Content -Path $LogFile }

try {
    $before = (Get-MpComputerStatus).AntivirusSignatureVersion
    Write-Log "Updating signatures. Current version: $before"

    try {
        Update-MpSignature -ErrorAction Stop
    }
    catch {
        Write-Log "Default source failed, trying Microsoft Update: $($_.Exception.Message)"
        Update-MpSignature -UpdateSource MicrosoftUpdateServer -ErrorAction Stop
    }

    $after = Get-MpComputerStatus
    Write-Log "Update finished. Version $($after.AntivirusSignatureVersion), age $($after.AntivirusSignatureAge) days"
    Write-Output "Signatures updated to $($after.AntivirusSignatureVersion)"
    exit 0
}
catch {
    Write-Log "Remediation failed: $($_.Exception.Message)"
    Write-Output "Remediation failed: $($_.Exception.Message)"
    exit 1
}
