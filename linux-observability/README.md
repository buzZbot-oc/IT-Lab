# lab.local — Linux Observability

## VM Fleet

| VM | Distribution |
|---|---|
| linux-01 | Debian |
| linux-02 | Alpine |
| linux-03 | AlmaLinux |
| linux-04 | Arch Linux |

## Mail Services

Postfix and Dovecot are deployed on the Linux fleet. Mail is integrated over LDAPS (TLS) using certificates issued by the lab-DC-PDC-CA PKI.

## Metrics Collection

Prometheus collects metrics from all Linux VMs. The fleet is monitored via the Prometheus exporter.

## Dashboards

Grafana hosts dashboards for:
- System metrics (CPU, memory, disk, network)
- Mail service health (Postfix, Dovecot)
- Network metrics (OPNsense)

## NOC Portal

Dashy serves as the internal NOC portal, providing a centralized gateway to all lab services.