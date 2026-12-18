# Verify deployment and monitor operations

## 1. Docker controller diagnostics

```bash
sudo docker ps --filter name=omada-controller
sudo docker image inspect mbentley/omada-controller:6.2 --format '{{.Architecture}}'
sudo docker logs --tail 100 omada-controller
curl -ks -o /dev/null -w '%{http_code}\n' https://localhost:8043
```

Adjust the image tag if a different compatible release was selected. The local curl command skips certificate verification for a diagnostic probe only; use validated TLS for remote administration.

## 2. Native controller diagnostics

```bash
java -version
mongod --version | head -1
sudo tpeap status
sudo ss -ltn | grep -E '8043|8088'
sudo tail -f /opt/tplink/EAPController/logs/server.log
```

The native checks apply only after installation; confirm the log path and service command for the installed release.

## 3. Validate client connectivity and access

| Check | Expected result |
| --- | --- |
| Controller interface | HTTPS responds on the configured management address |
| AP adoption | AP connected and assigned to the correct site |
| Staff Wi-Fi | Client obtains DHCP address and reaches permitted services |
| Guest Wi-Fi | Client obtains DHCP address and is isolated from restricted networks |
| Client roles | Client users see only their assigned sites |
| Client separation | No unauthorized inter-client routing |
| Backups | Scheduled backups and off-host retention verified |

If APs remain disconnected, check routing, firewall rules, the controller address and the device management VLAN.

## Observed result

The source procedure records the ARM64 Docker controller running in the lab. Native production installation and multi-client deployment remain pending.

## Production deployment checklist

- [ ] Confirm hardware, OS and controller release compatibility.
- [ ] Set the fixed controller IP and validate VPN and firewall access.
- [ ] Install the controller and verify local HTTPS.
- [ ] Create client sites and apply site-scoped permissions.
- [ ] Adopt or migrate APs and verify both Wi-Fi networks.
- [ ] Configure scheduled backups and confirm off-host retention.
