# Install the native Linux controller

> Planned production procedure; the source guide does not record a completed native installation.

## 1. Prepare the host

Use an always-on x86-64 mini PC with AVX, an SSD and preferably 8 GB RAM. Install Ubuntu Server 24.04 LTS, reserve a fixed management address, and consider BIOS recovery after power loss.

## 2. Download the vendor package

Obtain the official Omada Software Controller Linux x64 .deb from TP-Link. Check the compatibility requirements of the exact selected controller release before running the script. The source procedure targets Java 21, jsvc and MongoDB 8.0, subject to release support.

## 3. Run the installation script

Use [install-omada.sh](install-omada.sh). Replace the example path with the actual installer.

```bash
sudo bash install-omada.sh /path/to/omada-linux-x64.deb
```

The script verifies the Ubuntu version, architecture and AVX support, installs Java and jsvc, configures the signed MongoDB repository, installs MongoDB and the local Omada package, and polls the HTTPS management endpoint.

## 4. Check service and access

```bash
java -version
mongod --version | head -1
sudo tpeap status
sudo ss -ltn | grep -E '8043|8088'
```

Open `https://<controller-ip>:8043` from an authorized workstation. Complete the setup wizard before adoption. Keep the database private and verify dependencies, firewall policy, backup strategy and boot behavior on a test host before production rollout.

Next: [configure client sites](configure-client-sites.md).
