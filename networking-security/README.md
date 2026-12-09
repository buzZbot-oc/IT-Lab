# lab.local — Networking & Security

## Virtual Switches

- **vSW-WAN**: External virtual switch connecting to the Internet via NAT on OPNsense.
- **vSW-Lab**: Internal virtual switch carrying all lab VLANs.

## VLAN Segmentation

| VLAN | Name | Purpose |
|---|---|---|
| 10 | Core Services | AD, DNS, DHCP, PKI, IIS, Mail, Prometheus, Grafana |
| 20 | Campus LAN | Windows 11 Client VMs |

## OPNsense Inter-VLAN Routing

OPNsense performs inter-VLAN routing between Core Services and Campus LAN. Routing is configured with static routes and NAT for Internet access.

## Firewall Segmentation

Firewall rules enforce segmentation:
- Core Services VLAN can reach the Internet via NAT
- Campus LAN VLAN can reach Core Services (DNS, DHCP) and the Internet via NAT
- Cross-VLAN access is restricted by default

## DHCP Relay

OPNsense DHCP Relay is configured to forward DHCP requests from the Campus LAN VLAN to both PDC and ADC. Both servers act as DHCP servers with failover enabled.