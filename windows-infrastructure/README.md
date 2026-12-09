# Windows Infrastructure

## Overview

The Windows Server 2022 infrastructure provides the core enterprise services: Active Directory Domain Services, DNS, DHCP failover cluster, Enterprise Root CA, and IIS web hosting. All services run on a single Windows Server 2022 host with nested virtualization for advanced testing scenarios.

## Architecture

```
mermaid
graph TD
    A[Windows Server 2022] --> B[Active Directory DS]
    A --> C[DNS Server]
    A --> D[DHCP Failover Cluster]
    A --> E[Enterprise Root CA]
    A --> F[IIS Web Server]
    B --> G[AD Users]
    B --> H[AD Computers]
    C --> I[Internal Clients]
    C --> J[External Clients]
    D --> K[Leases]
    E --> L[Certificates]
    F --> M[Web Traffic]
```

## Core Services

| Service | Port | Description |
|---------|------|-------------|
| Active Directory DS | 389/445 | Domain controller, Kerberos, LDAP |
| DNS Server | 53 | Internal and external DNS resolution |
| DHCP Failover Cluster | 67/68 | Redundant IP address assignment |
| Enterprise Root CA | 636 | LDAPS certificate authority |
| IIS Web Server | 443 | HTTPS web hosting |

## Key Design Decisions

- **DHCP Failover Redundancy**: Two Windows Server 2022 nodes in a failover cluster provide automatic failover and load balancing for DHCP leases, eliminating single points of failure for client IP assignment.
- **Active Directory Domain Services**: Serves as the central identity management platform with integrated DNS and DHCP services.
- **Enterprise Root CA**: Provides certificate-based authentication for all internal services over LDAPS (port 636), enabling mutual TLS and eliminating plaintext certificate storage.
- **IIS Web Server**: Hosts internal web applications with SSL termination and certificate management.
- **Nested Virtualization**: Enables advanced testing scenarios including virtualized virtual machines and complex network configurations.

## Navigation

- [IT-Lab](../README.md)
- [Networking Security](../networking-security/README.md)
- [Linux Observability](../linux-observability/README.md)
- [Automation Scripts](../automation-scripts/README.md)
- [Post-Mortems](../post-mortems/README.md)
