# Deployment architecture

## Purpose and scope

Centralize Omada access point management across multiple client locations while retaining DHCP and internet access on each client's router. An ARM64 Docker lab validates the controller concept; the intended production deployment uses the official Linux x64 package on an always-on server.

## Selected configuration

| Component | Configuration | Purpose |
| --- | --- | --- |
| Lab host | Ubuntu 26.04 ARM64 VM on Mac | Test the community Docker image |
| Production host | HP 260 G2 DM or ThinkCentre | Run the official native x64 package |
| Controller access | Fixed management IP and HTTPS | Stable administration endpoint |
| Remote sites | Routed VPN | Reach AP management networks across locations |
| Client separation | One Omada site per location | Site-specific profiles and delegated roles |

## Network design

Each location has a router providing DHCP and internet access, a PoE switch or injectors powering the access points, and a routed VPN to the central controller. Plan unique management subnets or resolve address overlaps before onboarding. Block client-to-client routing and restrict access to controller services.

## Prerequisites

- Bridged ARM64 VM with at least 4 GB RAM and a host that stays awake.
- Production x86-64 mini PC with AVX, an SSD and preferably 8 GB RAM.
- Ubuntu Server 24.04 LTS for production; the reference native script also accepts 22.04 LTS.
- Official Omada Linux x64 .deb and compatible Java and MongoDB releases.
- Stable controller IP address, authorized management networks and working VPN routes.

## Working files

```text
omada-multiclient-deployment/
├── install-omada-docker.sh
├── install-omada.sh
└── Omada_SDN_Controller_vX.Y.Z.W_linux_x64.deb  (download separately)
```

The packaged vendor installer is intentionally excluded from the repository.

Next: [Docker lab installation](install-docker-controller.md) or [native controller installation](install-native-controller.md).
