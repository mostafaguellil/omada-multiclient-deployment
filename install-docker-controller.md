# Install the ARM64 Docker controller

## 1. Prepare the virtual machine

Bridge the Ubuntu ARM64 VM to the LAN, allocate at least 4 GB RAM and keep the Mac awake. Check that the selected community container tag supports ARM64.

## 2. Run the installation script

Use [install-omada-docker.sh](install-omada-docker.sh).

```bash
sudo bash install-omada-docker.sh
```

The default image in the source guide is `mbentley/omada-controller:6.2`. To select another compatible tag:

```bash
sudo env OMADA_TAG=<tag> bash install-omada-docker.sh
```

Replace the placeholder with a valid tag before running the command.

## 3. Container configuration

| Setting | Value |
| --- | --- |
| Container name | omada-controller |
| Network | Host networking on bridged Linux VM |
| Restart policy | unless-stopped |
| Time zone | Europe/Paris by default |
| Data volume | omada-data |
| Logs volume | omada-logs |
| Management | HTTPS on TCP 8043 |

The script installs Docker, checks the pulled image architecture, starts an existing container or creates one, then polls the local HTTPS endpoint. It does not replace an existing container when a new tag is selected. Back up the controller and plan a compatible migration before changing images.

## 4. Access the controller

From an authorized workstation, open `https://<controller-ip>:8043`. Verify the address and certificate identity before proceeding through initial setup. For production, configure trusted TLS and source-scoped firewall access. Host networking means the controller listens directly on the VM's network; apply appropriate host firewall rules.

If MongoDB exits with code 132, inspect guest CPU features and virtualization configuration.

Next: [configure client sites](configure-client-sites.md) and [verify deployment](verify-deployment.md).
