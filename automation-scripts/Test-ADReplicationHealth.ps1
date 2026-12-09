<#
.SYNOPSIS
    Audits Active Directory service health and replication status across lab.local DCs.
#>
[CmdletBinding()]
param(
    [string[]]$DomainControllers = @("PDC.lab.local", "ADC.lab.local")
)

$Services = @("NTDS", "DNS", "Netlogon", "W32Time")

foreach ($DC in $DomainControllers) {
    Write-Host "`n=== Checking $DC ===" -ForegroundColor Cyan
    foreach ($Svc in $Services) {
        $Status = (Get-Service -ComputerName $DC -Name $Svc -ErrorAction SilentlyContinue).Status
        [PSCustomObject]@{
            Server  = $DC
            Service = $Svc
            Status  = if ($Status) { $Status } else { "Unreachable" }
        }
    }
}

Write-Host "`n=== AD Replication Failures ===" -ForegroundColor Cyan
$Failures = Get-ADReplicationFailure -Target "lab.local" -Scope Domain
if ($Failures) {
    $Failures | Select-Object Server, Partner, FailureCount, LastError | Format-Table -AutoSize
} else {
    Write-Host "PASS: Zero replication failures detected across lab.local." -ForegroundColor Green
}
