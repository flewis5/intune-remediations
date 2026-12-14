<#
.SYNOPSIS
    Sets Windows Update related services back to their default start types.
#>

$LogDir  = "$env:ProgramData\IntuneRemediations"
$LogFile = "$LogDir\windows-update-service.log"
New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
function Write-Log($Message) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Message" | Add-Content -Path $LogFile }

# Windows defaults
$Defaults = [ordered]@{
    'wuauserv' = 'Manual'
    'BITS'     = 'Manual'
    'UsoSvc'   = 'Automatic'
    'CryptSvc' = 'Automatic'
}

try {
    foreach ($name in $Defaults.Keys) {
        $svc = Get-Service -Name $name -ErrorAction SilentlyContinue
        if (-not $svc) { Write-Log "$name not found, skipping"; continue }

        if ($svc.StartType -eq 'Disabled') {
            Set-Service -Name $name -StartupType $Defaults[$name]
            Write-Log "$name changed from Disabled to $($Defaults[$name])"
        }

        if ((Get-Service -Name $name).Status -ne 'Running') {
            Start-Service -Name $name -ErrorAction SilentlyContinue
            Write-Log "$name started"
        }
    }

    Write-Output "Windows Update services restored to defaults"
    exit 0
}
catch {
    Write-Log "Remediation failed: $($_.Exception.Message)"
    Write-Output "Remediation failed: $($_.Exception.Message)"
    exit 1
}
