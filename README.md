# Enterprise IT Infrastructure Homelab Portfolio

## Overview

This multi-subnet virtualized lab environment replicates a production enterprise IT infrastructure for hands-on learning, disaster recovery testing, and security operations. The lab consists of four virtualized subnets:

- **Management VLAN (10.0.0.0/24)**: Windows Server 2022 domain controller, DNS, DHCP failover cluster, Enterprise Root CA, IIS web server
- **Application VLAN (10.0.1.0/24)**: Linux application nodes, reverse proxy, mail server
- **Database VLAN (10.0.2.0/24)**: PostgreSQL and SQL Server instances
- **DMZ VLAN (10.0.3.0/24)**: Public-facing web services behind OPNsense firewall

## Architecture

```
mermaid
graph TD
    A[Internet/WAN] --> B[OPNsense Firewall] 
    B --> C[Management VLAN 10.0.0.0/24]
    B --> D[Application VLAN 10.0.1.0/24]
    B --> E[Database VLAN 10.0.2.0/24]
    B --> F[DMZ VLAN 10.0.3.0/24]
    C --> G[Windows Server 2022]
    G --> H[Active Directory DS]
    G --> I[DNS Server]
    G --> J[DHCP Failover Cluster]
    G --> K[Enterprise Root CA]
    G --> L[IIS Web Server]
    D --> M[Linux Application Nodes]
    M --> N[Prometheus Monitoring]
    M --> O[Grafana Dashboard]
    M --> P[Reverse Proxy]
    M --> Q[Mail Server]
    E --> R[PostgreSQL Cluster]
    E --> S[SQL Server Cluster]
    F --> T[DMZ Web Services]
```

## Core Infrastructure Components

| Component | OS/Platform | Role |
|-----------|-------------|------|
| OPNsense | FreeBSD | Layer 3 firewall, NAT, VLAN segmentation |
| Windows Server 2022 | Windows | Active Directory DS, DNS, DHCP, PKI, IIS |
| Linux Nodes | Ubuntu 22.04 | Prometheus, Grafana, Reverse Proxy, Mail |
| PostgreSQL | Linux | Database server |
| SQL Server | Windows | Database server |
| OPNGuard | FreeBSD | OPNsense security hardening |
| OPNSecure | FreeBSD | OPNsense security hardening |

## Key Design Decisions

- **DHCP Failover Redundancy**: Two Windows Server 2022 nodes in a failover cluster provide automatic failover and load balancing for DHCP leases, eliminating single points of failure for client IP assignment.
- **Inter-VLAN Firewall Segmentation**: OPNsense enforces strict access control between all VLANs, with default-deny policies and explicit allow rules for required traffic flows.
- **Internal PKI (LDAPS)**: Enterprise Root CA provides certificate-based authentication for all internal services over LDAPS (port 636), enabling mutual TLS and eliminating plaintext certificate storage.
- **Multi-tier Architecture**: Separation of management, application, database, and DMZ tiers enables targeted isolation and security policies per tier.
- **Virtualization Layer**: All infrastructure runs in Hyper-V with nested virtualization for advanced testing scenarios.

## Navigation

- [Windows Infrastructure](./windows-infrastructure/README.md)
- [Networking Security](./networking-security/README.md)
- [Linux Observability](./linux-observability/README.md)
- [Automation Scripts](./automation-scripts/README.md)
- [Post-Mortems](./post-mortems/README.md)
