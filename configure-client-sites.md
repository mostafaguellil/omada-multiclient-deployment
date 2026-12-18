# Configure client sites and remote adoption

## 1. Restrict management access

Use the selected Omada release and device firmware to identify the complete required port matrix. The following entries are examples from the source procedure, not an exhaustive rule set.

| Traffic | Port | Scope |
| --- | --- | --- |
| Administration (HTTPS) | TCP 8043 | Authorized administration networks |
| Device discovery | UDP 29810 | Authorized AP management networks, as supported |
| v6 monitoring | TCP 29817 | Authorized AP management networks, release dependent |
| Firmware and portal | Release/feature dependent | Restrict to required services and source networks |

Example host firewall rule for an existing UFW configuration:

```bash
sudo ufw allow from 192.168.10.0/24 to any port 8043 proto tcp
```

Replace the example subnet with the authorized administrator subnet. Add source-scoped rules for AP management subnets. Confirm VPN connectivity and required ports; avoid public port forwarding, database exposure and routing between separate clients. Ensure authorized management access remains available before changing firewall policy.

## 2. Assign client sites

| Setting | Configuration |
| --- | --- |
| Client site | One Omada site per physical location |
| Naming | Client A – Paris, Client A – Lyon, Client B – Office |
| Devices | Assign APs to the correct site before applying profiles |
| Access | Site-scoped client roles; global operations roles |
| Adoption | Routed VPN and supported controller address or Discovery Utility |
| Management subnets | Unique address ranges or resolved overlaps |
| Independent boundary | Dedicated controller if independent administration is required |

Use generic client names in public documentation. Create and test site-specific staff and guest profiles before broad deployment.

## 3. Adopt remote devices

1. Establish VPN reachability between the AP management subnet and controller.
2. Confirm the controller address and version-specific adoption ports.
3. Use a supported routed adoption method (controller address or Discovery Utility, where applicable).
4. Assign the AP to its intended site and apply the site profiles.
5. Confirm the AP is connected and that client and guest access work as intended.

Do not assume local broadcast discovery crosses a routed VPN.

## 4. Migrate an existing deployment

Confirm source/destination versions are compatible. Back up the source controller and retain it until validation succeeds. Use Site Migration for one client location or Controller Migration for the entire instance. Follow the selected release's migration wizard to direct devices to the destination controller, then verify connectivity, settings and roles.

Next: [verify deployment](verify-deployment.md).
