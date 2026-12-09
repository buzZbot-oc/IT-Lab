<#
.SYNOPSIS
    Verifies DHCPv4 Failover state, scope utilization, and dual-DNS options on PDC and ADC.
#>
[CmdletBinding()]
param(
    [string]$PrimaryDHCP = "PDC.lab.local"
)

Write-Host "=== DHCP Failover Relationships ===" -ForegroundColor Cyan
Get-DhcpServerv4Failover -ComputerName $PrimaryDHCP |
    Select-Object Name, PartnerServer, Mode, State, LoadBalancePercent |
    Format-Table -AutoSize

Write-Host "=== Scope Utilization & DNS Options ===" -ForegroundColor Cyan
Get-DhcpServerv4Scope -ComputerName $PrimaryDHCP | ForEach-Object {
    $Stats = Get-DhcpServerv4ScopeStatistics -ComputerName $PrimaryDHCP -ScopeId $_.ScopeId
    $DnsOpt = (Get-DhcpServerv4OptionValue -ComputerName $PrimaryDHCP -ScopeId $_.ScopeId -OptionId 6 -ErrorAction SilentlyContinue).Value -join ", "
    [PSCustomObject]@{
        ScopeId      = $_.ScopeId
        Name         = $_.Name
        State        = $_.State
        PercentInUse = [math]::Round($Stats.PercentageInUse, 1)
        DNSServers   = $DnsOpt
    }
} | Format-Table -AutoSize
