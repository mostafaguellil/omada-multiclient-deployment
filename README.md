# Deploying TP-Link Omada Software Controller

A centralized Wi-Fi management project for multiple client locations, using a TP-Link Omada Software Controller on Linux. One controller manages multiple Omada sites over routed VPN connections, with site-scoped administration.

## Project contents

- [deployment-architecture.md](deployment-architecture.md): lab and production architecture, prerequisites and network design.
- [install-docker-controller.md](install-docker-controller.md): ARM64 Docker lab deployment using the community image.
- [install-native-controller.md](install-native-controller.md): planned native x86-64 Ubuntu controller deployment.
- [configure-client-sites.md](configure-client-sites.md): controller access, firewall, site assignment, remote adoption and migration.
- [verify-deployment.md](verify-deployment.md): diagnostics, validation and maintenance checklist.
- [install-omada-docker.sh](install-omada-docker.sh): Docker lab installation script.
- [install-omada.sh](install-omada.sh): native Linux installation script.

## Deployment architecture

```mermaid
flowchart TD
    Admin["Authorized administrators"] -->|HTTPS 8043| Controller["Central Omada Controller<br/>Ubuntu Server 24.04 LTS / x86-64"]
    Controller <-->|Routed VPN| A["Client A router / DHCP"]
    Controller <-->|Routed VPN| B["Client B router / DHCP"]
    A --> SA["PoE switch"]
    B --> SB["PoE switch"]
    SA --> AA["Omada APs"]
    SB --> AB["Omada APs"]
    AA --> WA["Staff and guest Wi-Fi"]
    AB --> WB["Staff and guest Wi-Fi"]
```

*Target production architecture. Client networks remain isolated; the controller manages APs through their management networks.*

## Environments

| Component | Lab | Production (planned) |
| --- | --- | --- |
| Host | Mac with bridged VM | Always-on HP 260 G2 DM or ThinkCentre |
| OS | Ubuntu 26.04 ARM64 | Ubuntu Server 24.04 LTS x86-64 |
| Controller | Community Docker image | Official Linux x64 package |
| Management | HTTPS on TCP 8043 | Fixed management IP, scoped HTTPS and routed VPN |
| Client assignment | Lab testing | One site per physical client location |

## Quick start

1. Review the [architecture and prerequisites](deployment-architecture.md).
2. For the ARM64 lab, run the [Docker installation procedure](install-docker-controller.md).
3. For the native production path, confirm release dependencies and follow the [native installation procedure](install-native-controller.md).
4. Configure [client sites and remote adoption](configure-client-sites.md).
5. Complete the [deployment validation checklist](verify-deployment.md) before rollout.

## Deployment result

The December 2026 source procedure records the ARM64 Docker controller running in the lab. Native production installation and client rollout are planned, not confirmed as completed.

## Security and limitations

- Restrict management and device traffic to authorized administration and AP subnets over the VPN.
- Do not expose the controller database or permit routing between independent client networks.
- Use site-scoped roles for client users; a dedicated controller is appropriate where independent administration is required.
- Check controller, Java, MongoDB, image architecture, and device firmware compatibility against the specific release before installation.
- Vendor installation packages, credentials, backups and client configurations are not included.

## Author

Mostafa GUELLIL | N2SID Solutions
