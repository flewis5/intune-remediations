<#
.SYNOPSIS
    Detects when the services Windows Update depends on are disabled.
.NOTES
    Exit 1 = problem (run remediation). Exit 0 = fine.
#>

$Services = @('wuauserv', 'BITS', 'UsoSvc', 'CryptSvc')

try {
    $problems = foreach ($name in $Services) {
        $svc = Get-Service -Name $name -ErrorAction SilentlyContinue
        if (-not $svc) { "$name missing"; continue }
        if ($svc.StartType -eq 'Disabled') { "$name disabled" }
    }

    if ($problems) {
        Write-Output "Windows Update services not healthy: $($problems -join ', ')"
        exit 1
    }

    Write-Output "OK: Windows Update services are enabled"
    exit 0
}
catch {
    Write-Output "Detection failed: $($_.Exception.Message)"
    exit 1
}
