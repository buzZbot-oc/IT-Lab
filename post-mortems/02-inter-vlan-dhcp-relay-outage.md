# Post-Mortem: Inter-VLAN DHCP Lease Failure After Failover Deployment

## Incident Summary
- **Environment:** `lab.local` (Campus LAN VLAN -> Core Services VLAN)
- **Impact:** Windows 11 clients on the Campus LAN VLAN failed to obtain IPv4 leases (`169.254.x.x` APIPA fallback) after configuring DHCP Failover between `PDC` and `ADC`.
- **Resolution Time:** ~25 minutes

## Root Cause
1. **Single-Target DHCP Relay:** OPNsense DHCP Relay on the Campus LAN interface was forwarding `DHCPDISCOVER` broadcasts exclusively to `PDC`, leaving `ADC` unaware of client requests during load-balance/failover intervals.
2. **Asymmetric Firewall Filtering:** Inter-VLAN firewall rules permitted return `DHCPOFFER` / `DHCPACK` traffic (UDP 67/68) from `PDC` only, dropping packets sourced from `ADC`.

## Resolution Steps
1. Opened **OPNsense -> Services -> DHCPv4 -> Relay** and added both `PDC` and `ADC` private IP addresses as relay destinations.
2. Updated the Campus LAN / Core Services firewall rules in OPNsense to permit bidirectional UDP `67:68` DHCP relay traffic between the firewall interface and both Domain Controllers.
3. Verified DHCP scope options on `PDC` and `ADC` were pushing both DNS server IPs (`Option 006`) consistently across the failover relationship.

## Verification
- Ran `ipconfig /release` and `ipconfig /renew` on the Campus LAN Windows 11 VM; confirmed immediate lease assignment with dual DNS servers populated.
- Confirmed active lease synchronization across both `PDC` and `ADC` in the Windows DHCP Management Console.
- Verified host reachability and service metrics returned to green in **Prometheus** and **Grafana**.
