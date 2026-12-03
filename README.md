# SvmProxmox Community Edition

SvmProxmox Community Edition is the self-hosted LXC/VPS management panel made by **AnkitCoder**.

This repository contains the Community source (files at the root) and a repeatable installer. It does not contain private credentials, production databases, API keys, or Pro license material.

## Repository Structure

All source files are at the **root** of the repository / archive (no wrapper folder):

```
.
├── svmproxmox.py          # Main application
├── api.py
├── node.py
├── install.sh
├── requirements.txt
├── README.md
├── INSTALLATION.md
├── static/
│   ├── css/svmproxmox.css
│   ├── img/
│   └── js/
├── templates/
└── .github/workflows/release.yml
```

## One-line installation

Run this on a fresh Ubuntu or Debian VPS as a sudo-capable user:

```bash
curl -fsSL https://raw.githubusercontent.com/AnkitCoder/svmproxmox-community/main/install.sh | sudo bash
```

The installer:

- installs the required OS packages and Python dependencies;
- downloads the source from this GitHub repository;
- creates a dedicated virtual environment;
- generates a fresh Flask secret and a random first-run administrator password;
- creates `/etc/systemd/system/svmproxmox-community.service`;
- starts the panel on port `5000`.

Credentials are written to `/root/svmproxmox-community-credentials.txt` with mode `0600`. Change the administrator password immediately after signing in.

## Manual download (root-level archive)

Download `SvmProxmox-Community-Source.tar.gz` or `.zip` from Releases.  
When you extract it, **all files appear directly** (no nested folder):

```bash
mkdir svmproxmox && cd svmproxmox
tar -xzf ../SvmProxmox-Community-Source.tar.gz
# or: unzip ../SvmProxmox-Community-Source.zip
```

## Requirements

- Ubuntu 22.04/24.04 or Debian 12;
- a public VPS with at least 1 GB RAM;
- root or sudo access;
- LXC/Incus installed separately if you want to create and manage containers.

The panel listens on `0.0.0.0:5000` by default. Put it behind a reverse proxy and TLS before exposing it publicly. To change the port, edit `/etc/svmproxmox-community/community.env`, then run `sudo systemctl restart svmproxmox-community`.

## Useful commands

```bash
sudo systemctl status svmproxmox-community --no-pager
sudo journalctl -u svmproxmox-community -f
sudo systemctl restart svmproxmox-community
```

## GitHub Release (automatic)

Push a tag (`v1.0.0`, `v2.0.1`, …) or run the **Build & Release Source** workflow manually.  
It builds both `.tar.gz` and `.zip` with files at the archive root and attaches them to the GitHub Release.

Community Edition does not require a Pro activation key. Pro distribution and license administration are kept separate from this public repository.

**Powered by AnkitCoder**
