<div align="center">

<!-- ═══════════════════════════════════════════════════════════════════════════
     SVMPROXMOX — ADVANCED README
     Powered by AnkitCoder
     ═══════════════════════════════════════════════════════════════════════════ -->

<img src="https://img.shields.io/badge/SvmProxmox-Community%20Edition-f57c00?style=for-the-badge&logo=proxmox&logoColor=white" alt="SvmProxmox" />

<br/><br/>

**Self-hosted LXC / VPS Management Panel**

*Modern • Fast • Secure • Beautiful*

<br/>

[![License](https://img.shields.io/badge/License-Community-blue?style=flat-square)](LICENSE)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=flat-square&logo=python&logoColor=white)](https://python.org)
[![Flask](https://img.shields.io/badge/Flask-3.x-000000?style=flat-square&logo=flask&logoColor=white)](https://flask.palletsprojects.com)
[![Status](https://img.shields.io/badge/Status-Active-success?style=flat-square)](#)
[![Version](https://img.shields.io/badge/Version-2.0-f57c00?style=flat-square)](#)
[![Powered by](https://img.shields.io/badge/Powered%20by-AnkitCoder-1d2733?style=flat-square)](#)
[![GitHub stars](https://img.shields.io/github/stars/AnkitKing7/SvmProxmox?style=flat-square&logo=github)](https://github.com/AnkitKing7/SvmProxmox)
[![GitHub forks](https://img.shields.io/github/forks/AnkitKing7/SvmProxmox?style=flat-square&logo=github)](https://github.com/AnkitKing7/SvmProxmox)
[![Issues](https://img.shields.io/github/issues/AnkitKing7/SvmProxmox?style=flat-square)](https://github.com/AnkitKing7/SvmProxmox/issues)
[![Last Commit](https://img.shields.io/github/last-commit/AnkitKing7/SvmProxmox?style=flat-square)](https://github.com/AnkitKing7/SvmProxmox)

<br/>

```text
   ███████╗██╗   ██╗███╗   ███╗██████╗ ██████╗  ██████╗ ██╗  ██╗███╗   ███╗ ██████╗ ██╗  ██╗
   ██╔════╝██║   ██║████╗ ████║██╔══██╗██╔══██╗██╔═══██╗╚██╗██╔╝████╗ ████║██╔═══██╗╚██╗██╔╝
   ███████╗██║   ██║██╔████╔██║██████╔╝██████╔╝██║   ██║ ╚███╔╝ ██╔████╔██║██║   ██║ ╚███╔╝ 
   ╚════██║╚██╗ ██╔╝██║╚██╔╝██║██╔═══╝ ██╔══██╗██║   ██║ ██╔██╗ ██║╚██╔╝██║██║   ██║ ██╔██╗ 
   ███████║ ╚████╔╝ ██║ ╚═╝ ██║██║     ██║  ██║╚██████╔╝██╔╝ ██╗██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗
   ╚══════╝  ╚═══╝  ╚═╝     ╚═╝╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝
```

<br/>

**One-line install**

```bash
curl -fsSL https://raw.githubusercontent.com/AnkitKing7/SvmProxmox/main/install.sh | sudo bash
```

<br/>

[Features](#-features) •
[Architecture](#-architecture) •
[Installation](#-installation) •
[Configuration](#-configuration) •
[Usage](#-usage) •
[API](#-api-overview) •
[Node Agent](#-node-agent) •
[Security](#-security) •
[Themes](#-themes--ui) •
[Troubleshooting](#-troubleshooting) •
[Roadmap](#-roadmap) •
[Credits](#-credits)

</div>

---

## 📋 Table of Contents

1. [Overview](#-overview)
2. [Features](#-features)
3. [Architecture](#-architecture)
4. [Tech Stack](#-tech-stack)
5. [System Requirements](#-system-requirements)
6. [Installation](#-installation)
7. [Quick Start](#-quick-start)
8. [Configuration](#-configuration)
9. [Directory Structure](#-directory-structure)
10. [Usage Guide](#-usage)
11. [Admin Panel](#-admin-panel)
12. [VPS / LXC Management](#-vps--lxc-management)
13. [Node Agent](#-node-agent)
14. [API Overview](#-api-overview)
15. [Authentication & Security](#-security)
16. [Themes & UI](#-themes--ui)
17. [AI Assistant](#-ai-assistant)
18. [Backups](#-backups)
19. [Monitoring & Logs](#-monitoring--logs)
20. [Environment Variables](#-environment-variables)
21. [Systemd Service](#-systemd-service)
22. [Reverse Proxy (Nginx)](#-reverse-proxy-nginx)
23. [Troubleshooting](#-troubleshooting)
24. [Development](#-development)
25. [Roadmap](#-roadmap)
26. [Contributing](#-contributing)
27. [License](#-license)
28. [Credits](#-credits)
29. [Support](#-support)
30. [Changelog](#-changelog)

---

## 🌟 Overview

**SvmProxmox** is a self-hosted, modern web panel for managing **LXC containers** and **VPS instances** across one or more nodes.

It is designed for:

- Homelab enthusiasts
- Small hosting providers
- Developers who need a clean Proxmox-inspired control plane
- Teams who want a lightweight alternative to heavy virtualization UIs

SvmProxmox focuses on:

| Pillar | Description |
|--------|-------------|
| **Simplicity** | One-line installer, sensible defaults |
| **Speed** | Lightweight Flask backend, fast UI |
| **Security** | API keys, 2FA-ready flows, isolated node agent |
| **Beauty** | Dark/light themes, orange–navy design system |
| **Extensibility** | REST API, node agent, settings-driven UI |

> **Powered by AnkitCoder** — Community Edition does not require a commercial license key.

---

## ✨ Features

### Core Platform

- [x] Multi-node LXC / VPS management
- [x] User & admin roles
- [x] Beautiful responsive dashboard
- [x] Dark / light theme support
- [x] Custom branding (logo, favicon, panel name)
- [x] Footer & site text fully configurable
- [x] Maintenance mode
- [x] Notification center
- [x] Profile & avatar management

### Compute

- [x] Create / start / stop / restart / delete containers
- [x] Resource limits (CPU, RAM, disk)
- [x] Network & IP configuration helpers
- [x] Console access (web)
- [x] File browser per VPS
- [x] OS icon library
- [x] Expiration & expiring VPS views

### Operations

- [x] Node agent for remote hosts
- [x] Host CPU / RAM / disk / uptime stats
- [x] Backup list & management hooks
- [x] System logs viewer
- [x] Error solver / diagnostics helpers
- [x] Fonts & glow effect controls

### Security & Access

- [x] Local authentication
- [x] API key protection for node agent
- [x] Discord OAuth hooks (configurable)
- [x] License / activation screen (Community-ready)
- [x] Suspended account views
- [x] Secure credential file on first install (`0600`)

### Developer Experience

- [x] REST API surface (`api.py`)
- [x] Clean Python codebase
- [x] Systemd unit out of the box
- [x] Virtualenv isolation
- [x] GitHub Actions release workflow support

---

## 🏗 Architecture

### High-Level Diagram

```text
                    ┌─────────────────────────────────────────┐
                    │           Browser / Client               │
                    │     (Dashboard • Admin • Console)        │
                    └─────────────────┬───────────────────────┘
                                      │ HTTPS / HTTP
                                      ▼
                    ┌─────────────────────────────────────────┐
                    │         SvmProxmox Panel (Flask)         │
                    │  svmproxmox.py  •  api.py  •  templates  │
                    │  static/  •  SQLite  •  Settings store   │
                    └─────────────────┬───────────────────────┘
                                      │
              ┌───────────────────────┼───────────────────────┐
              │                       │                       │
              ▼                       ▼                       ▼
     ┌────────────────┐    ┌────────────────┐      ┌────────────────┐
     │  Local Node    │    │  Remote Node   │      │  Remote Node   │
     │  (same host)   │    │  node.py agent │      │  node.py agent │
     │  LXC / Incus   │    │  API key auth  │      │  API key auth  │
     └────────────────┘    └────────────────┘      └────────────────┘
```

### Component Map

```mermaid
flowchart TB
    subgraph Client
        UI[Web UI]
        APIClient[API Clients]
    end

    subgraph Panel["SvmProxmox Panel"]
        App[svmproxmox.py]
        API[api.py]
        DB[(SQLite)]
        Static[static/]
        Tpl[templates/]
    end

    subgraph Nodes
        N1[Node Agent]
        N2[Node Agent]
        LXC[LXC / Incus]
    end

    UI --> App
    APIClient --> API
    App --> DB
    App --> Static
    App --> Tpl
    App --> N1
    App --> N2
    N1 --> LXC
    N2 --> LXC
```

### Request Flow (simplified)

```text
User → Nginx (TLS) → Gunicorn/Flask → Route Handler
                         │
                         ├─ Session / Auth check
                         ├─ Settings / Theme load
                         ├─ DB query (users, VPS, nodes)
                         ├─ Optional: Node Agent HTTP call
                         └─ Render template / JSON response
```

### Design Principles

1. **Panel is the brain** — UI, users, billing hooks, settings live here.
2. **Node agent is the muscle** — runs on each hypervisor, executes LXC ops.
3. **API keys** — node ↔ panel trust is explicit and rotatable.
4. **SQLite by default** — zero external DB for Community Edition.
5. **Settings in DB** — many UI strings and toggles are runtime-configurable.

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|------------|
| Backend | Python 3.10+, Flask |
| Templates | Jinja2 |
| Frontend | HTML5, CSS3, Vanilla JS |
| Icons | Font Awesome 6 |
| Fonts | Inter, Orbitron, Poppins, JetBrains Mono, … |
| Database | SQLite |
| Process | systemd |
| Node Agent | Flask microservice (`node.py`) |
| Optional AI | Groq LLM integration hooks |
| Packaging | tar.gz / zip, GitHub Actions |

### Brand Colors

| Token | Hex | Usage |
|-------|-----|--------|
| Navy | `#1d2733` | Sidebar, deep backgrounds |
| Navy Deep | `#131a22` | Header blocks |
| Orange | `#f57c00` | Primary accent, CTAs |
| Orange Bright | `#ff9d2e` | Highlights, glow |
| Blue | `#2f79b9` | Secondary accent |
| Green | `#3c9b59` | Success |
| Red | `#cf4b4b` | Danger |
| Muted | `#6b7280` | Secondary text |

---

## 💻 System Requirements

### Panel Host

| Resource | Minimum | Recommended |
|----------|---------|-------------|
| OS | Ubuntu 22.04 / 24.04, Debian 12 | Ubuntu 24.04 |
| CPU | 1 vCPU | 2+ vCPU |
| RAM | 1 GB | 2 GB+ |
| Disk | 10 GB | 20 GB+ |
| Network | Public IP or LAN | Public IP + DNS |
| Access | root / sudo | root / sudo |

### Node Host (where LXC runs)

- LXC or Incus installed and working
- Python 3 available
- Network reachability from panel (or localhost)
- Sufficient CPU / RAM / disk for containers

---

## 🚀 Installation

### Method A — One-line installer (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/AnkitKing7/SvmProxmox/main/install.sh | sudo bash
```

The installer will:

1. Install OS packages (`python3`, `venv`, `pip`, build tools, `curl`, `git`)
2. Download the Community source bundle
3. Create `/opt/svmproxmox-community`
4. Create a Python virtualenv
5. Write `/etc/svmproxmox-community/community.env`
6. Generate a random admin password
7. Install and enable `svmproxmox-community.service`
8. Save credentials to `/root/svmproxmox-community-credentials.txt` (mode `0600`)

### Method B — Manual from archive

```bash
# Download
wget https://github.com/AnkitKing7/SvmProxmox/releases/latest/download/SvmProxmox-Community-Source.tar.gz

# Extract (files at root — no wrapper folder)
mkdir -p /opt/svmproxmox-community
cd /opt/svmproxmox-community
tar -xzf /path/to/SvmProxmox-Community-Source.tar.gz

# Virtualenv
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

# Environment
mkdir -p /etc/svmproxmox-community
cp community.env.example /etc/svmproxmox-community/community.env   # if present
# or create manually — see Configuration section

# Run
python svmproxmox.py
```

### Method C — From Git

```bash
git clone https://github.com/AnkitKing7/SvmProxmox.git
cd SvmProxmox
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python svmproxmox.py
```

---

## ⚡ Quick Start

After installation:

```bash
# Status
sudo systemctl status svmproxmox-community --no-pager

# Logs
sudo journalctl -u svmproxmox-community -f

# Credentials (first install)
sudo cat /root/svmproxmox-community-credentials.txt
```

1. Open `http://YOUR_SERVER_IP:5000`
2. Sign in with the generated admin user
3. **Change the password immediately**
4. Go to **Admin → Settings** and set panel name, logo, footer
5. Add a node under **Admin → Nodes**
6. Create your first VPS

---

## ⚙ Configuration

### Main environment file

Path: `/etc/svmproxmox-community/community.env`

Typical variables:

```bash
PANEL_NAME=SvmProxmox
PANEL_DEVELOPER=AnkitCoder
PANEL_VERSION=2.0
SECRET_KEY=change-me-to-a-long-random-string
DATABASE_PATH=/opt/svmproxmox-community/svmproxmox.db
HOST=0.0.0.0
PORT=5000
```

After edits:

```bash
sudo systemctl restart svmproxmox-community
```

### In-panel settings

Many options live in the database and are editable under **Admin → Settings**:

- Site name
- Footer text (`Powered by AnkitCoder | SvmProxmox © 2026 | Version 2.0`)
- Maintenance message
- Favicon / header icon paths
- Discord OAuth client id / secret / redirect (optional)
- Glow / theme related keys

---

## 📁 Directory Structure

```text
.
├── svmproxmox.py          # Main Flask application
├── api.py                 # REST API layer
├── node.py                # Node agent + easy installer
├── install.sh             # One-line panel installer
├── requirements.txt       # Python dependencies
├── README.md              # This file
├── INSTALLATION.md        # Short install notes
├── .gitignore
├── .github/
│   └── workflows/
│       └── unzip.yml      # Build source archives
├── static/
│   ├── css/
│   │   └── svmproxmox.css # Design system / Proxmox-inspired skin
│   ├── img/
│   │   ├── logo.png
│   │   ├── logo.svg
│   │   ├── favicon.png
│   │   ├── svmproxmox-logo.png
│   │   └── ...
│   ├── js/
│   │   ├── animations.js
│   │   └── font-loader.js
│   └── uploads/
│       ├── profiles/
│       ├── settings/
│       └── os_icons/
├── templates/
│   ├── base.html
│   ├── admin-base.html
│   ├── index.html
│   ├── login.html
│   ├── register.html
│   ├── dashboard.html
│   ├── admin/
│   │   ├── dashboard.html
│   │   ├── nodes.html
│   │   ├── vps.html
│   │   ├── users.html
│   │   ├── settings.html
│   │   └── ...
│   └── errors/
│       ├── 403.html
│       ├── 404.html
│       └── 500.html
└── backups/               # Local backup hooks / storage
```

---

## 📖 Usage

### First login

1. Use credentials from `/root/svmproxmox-community-credentials.txt`
2. Open **Profile** → update password & avatar
3. Open **Admin → System Info** to verify environment

### Creating a node

1. **Admin → Nodes → Add Node**
2. Copy the generated API key
3. On the node host run:

```bash
sudo python3 node.py --install
```

4. Paste the API key when prompted
5. Confirm the node shows **Online** in the panel

### Creating a VPS

1. **Admin → VPS → Create** (or user-facing create flow if enabled)
2. Choose node, resources, OS template
3. Start the container
4. Use **Console** or **Files** as needed

### User management

- **Admin → Users** — list, create, edit, suspend
- Per-user VPS assignment and limits depend on your operational policy

---

## 🛡 Admin Panel

| Section | Purpose |
|---------|---------|
| Dashboard | High-level stats, quick links |
| Nodes | Register agents, health, API keys |
| VPS | Inventory, create, edit, expiration |
| Users | Accounts, roles, status |
| Settings | Branding, OAuth, maintenance, footer |
| Themes | Visual presets / glow |
| Fonts | Typography controls |
| Logs | Application / operational logs |
| System Info | Versions, paths, environment |
| Backups | Backup list hooks |
| OS Icons | Icon library for templates |
| API | API documentation / keys view |
| Error Solver | Diagnostics helpers |

---

## 🖥 VPS / LXC Management

### Lifecycle

```text
Create → Configure → Start → Monitor → Stop / Restart → Backup → Delete
```

### Common actions

- **Start / Stop / Restart** — via UI buttons
- **Console** — browser terminal session
- **Files** — browse container filesystem (where enabled)
- **Edit** — change resources or metadata
- **Expiration** — track and filter expiring instances

### Resource model (conceptual)

| Field | Meaning |
|-------|---------|
| CPU | vCPU / cores limit |
| RAM | Memory limit |
| Disk | Rootfs size |
| Node | Target agent / host |
| Status | running / stopped / suspended |
| Owner | User linkage |

---

## 📡 Node Agent

`node.py` is a lightweight agent that runs on each hypervisor.

### Install on a node

```bash
# Copy node.py to the server, then:
sudo python3 node.py --install
```

The installer:

- Ensures Python deps
- Writes `/etc/svmproxmox-node/.env`
- Installs `svmproxmox-node.service`
- Prints the API key location and status commands

### Useful commands

```bash
sudo systemctl status svmproxmox-node
sudo journalctl -u svmproxmox-node -f
sudo systemctl restart svmproxmox-node
cat /etc/svmproxmox-node/.env
```

### Security notes

- Treat the node API key like a password
- Restrict firewall so only the panel can reach the agent port
- Rotate keys from the panel when staff changes

---

## 🔌 API Overview

`api.py` exposes a management-oriented REST surface for automation.

### Typical areas

| Area | Examples |
|------|----------|
| Health | Version, developer, status |
| Auth | API key / session gated routes |
| VPS | List, get, power actions, stats |
| Nodes | List, detail, host metrics |
| Users | Admin-only user operations |

### Conventions

- JSON request / response
- Consistent `success` / `error` fields where applicable
- Unauthorized → `401`
- Panel and agent share version metadata for debugging

> For production automation, put the panel behind TLS and use strong API keys.

---

## 🔒 Security

### Built-in practices

- Secrets via environment variables
- First-run admin password written with mode `0600`
- Node agent authentication via API key
- Session-aware UI routes
- Maintenance mode to lock public access during upgrades

### Hardening checklist

- [ ] Change default admin password on first login
- [ ] Put panel behind Nginx + Let’s Encrypt
- [ ] Firewall: only 80/443 public; agent ports private
- [ ] Keep `SECRET_KEY` long and unique
- [ ] Restrict SSH and panel SSH access by key
- [ ] Regularly update OS packages
- [ ] Back up `svmproxmox.db` and `/etc/svmproxmox-community/`

### Discord OAuth (optional)

Configure in **Admin → Settings**:

1. Create an application in Discord Developer Portal
2. Set redirect URI to match panel setting
3. Paste Client ID / Secret
4. Test login flow in a private window

---

## 🎨 Themes & UI

### Design system

SvmProxmox ships with a Proxmox-inspired console skin:

- Navy sidebars
- Orange primary actions
- Card-based dashboards
- Optional glow animations
- Configurable fonts

### CSS entrypoint

```text
static/css/svmproxmox.css
```

Custom properties (excerpt):

```css
:root {
  --svm-orange: #f57c00;
  --svm-orange-bright: #ff9d2e;
  --svm-navy: #1d2733;
  --svm-navy-deep: #131a22;
  --svm-panel: #ffffff;
  --svm-muted: #6b7280;
  --svm-border: #d8dde5;
  --svm-blue: #2f79b9;
  --svm-green: #3c9b59;
  --svm-red: #cf4b4b;
}
```

### Branding assets

| File | Role |
|------|------|
| `static/img/logo.png` | Main logo |
| `static/img/logo.svg` | Vector logo |
| `static/img/favicon.png` | Favicon |
| `static/img/svmproxmox-logo.png` | Brand mark |
| `static/img/svmproxmox-text-logo.png` | Horizontal wordmark |

Sidebar shows:

```text
SvmProxmox
by AnkitCoder
```

Footer default:

```text
Powered by AnkitCoder | SvmProxmox © 2026 | Version 2.0
```

---

## 🤖 AI Assistant

The panel includes UI hooks for an in-app assistant (Neural Core / SvmProxmox Assistant).

Typical capabilities (when configured):

- Answer questions about the panel
- Help interpret resource usage
- Suggest next operational steps

Configuration depends on your chosen LLM provider (e.g. Groq) and keys stored in settings / environment.

---

## 💾 Backups

- `backups/` directory is reserved for local backup artifacts
- Admin backup list UI lists available backups
- Recommended external practice:
  - Dump SQLite regularly
  - Snapshot `/opt/svmproxmox-community` and `/etc/svmproxmox-community`
  - Keep off-box copies

Example:

```bash
sudo systemctl stop svmproxmox-community
sudo cp /opt/svmproxmox-community/svmproxmox.db /root/backups/svmproxmox-$(date +%F).db
sudo systemctl start svmproxmox-community
```

---

## 📊 Monitoring & Logs

### Panel logs

```bash
sudo journalctl -u svmproxmox-community -f
sudo journalctl -u svmproxmox-community -n 200 --no-pager
```

### Node logs

```bash
sudo journalctl -u svmproxmox-node -f
```

### Health

- UI health page / status endpoints (where enabled)
- Admin **System Info** for environment visibility
- Node online/offline indicators in the Nodes UI

---

## 🔐 Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `PANEL_NAME` | Product name in UI | `SvmProxmox` |
| `PANEL_DEVELOPER` | Developer credit | `AnkitCoder` |
| `PANEL_VERSION` | Version string | `2.0` |
| `SECRET_KEY` | Flask secret | long random |
| `DATABASE_PATH` | SQLite path | `/opt/svmproxmox-community/svmproxmox.db` |
| `HOST` | Bind address | `0.0.0.0` |
| `PORT` | Bind port | `5000` |

Node agent variables live under `/etc/svmproxmox-node/.env` (API key, bind host/port, etc.).

---

## 🧩 Systemd Service

### Panel unit (created by installer)

```text
/etc/systemd/system/svmproxmox-community.service
```

Common operations:

```bash
sudo systemctl enable svmproxmox-community
sudo systemctl start svmproxmox-community
sudo systemctl restart svmproxmox-community
sudo systemctl status svmproxmox-community --no-pager
```

### Node unit

```text
/etc/systemd/system/svmproxmox-node.service
```

---

## 🌐 Reverse Proxy (Nginx)

Example TLS termination:

```nginx
server {
    listen 80;
    server_name panel.example.com;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl http2;
    server_name panel.example.com;

    ssl_certificate     /etc/letsencrypt/live/panel.example.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/panel.example.com/privkey.pem;

    client_max_body_size 64m;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_read_timeout 300;
    }
}
```

Then firewall public port `5000` and only expose `80/443`.

---

## 🩺 Troubleshooting

### Panel will not start

```bash
sudo journalctl -u svmproxmox-community -n 100 --no-pager
sudo ss -tlnp | grep 5000
ls -la /opt/svmproxmox-community
ls -la /etc/svmproxmox-community
```

### Cannot log in

- Re-read `/root/svmproxmox-community-credentials.txt`
- Ensure DB file is writable by the service user
- Clear browser cookies for the panel host

### Node offline

```bash
sudo systemctl status svmproxmox-node
sudo journalctl -u svmproxmox-node -n 100 --no-pager
# Verify API key matches Admin → Nodes
# Verify network / firewall between panel and node
```

### Permission errors on LXC

- Agent must run as root (or with equivalent capabilities)
- Confirm LXC/Incus is installed and the user/agent can run `lxc` commands

### Static assets 404

- Confirm `static/` was deployed
- Check `url_for('static', ...)` paths
- Hard-refresh browser cache

---

## 🧑‍💻 Development

### Local run

```bash
git clone https://github.com/AnkitKing7/SvmProxmox.git
cd SvmProxmox
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
export PANEL_NAME=SvmProxmox
export PANEL_DEVELOPER=AnkitCoder
export SECRET_KEY=dev-secret
python svmproxmox.py
```

### Suggested workflow

1. Branch from `main`
2. Keep branding strings consistent (`SvmProxmox`, `AnkitCoder`)
3. Test login, node list, and one VPS power action
4. Open a PR with screenshots for UI changes

### Code map

| File | Role |
|------|------|
| `svmproxmox.py` | App factory, routes, settings, auth |
| `api.py` | JSON API |
| `node.py` | Agent + installer |
| `templates/` | Jinja views |
| `static/css/svmproxmox.css` | Visual system |

---

## 🗺 Roadmap

- [ ] Official Docker Compose stack
- [ ] More granular RBAC
- [ ] Built-in Prometheus metrics endpoint
- [ ] Webhook notifications (Discord / Slack)
- [ ] One-click OS template marketplace
- [ ] Multi-language UI packs
- [ ] Cluster-aware scheduling hints
- [ ] Hardened default Nginx snippet in installer

Community contributions are welcome.

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make focused commits
4. Ensure the panel starts cleanly
5. Submit a pull request

Please do not commit:

- Real API keys
- Production databases
- Private license material

---

## 📄 License

SvmProxmox **Community Edition** is provided for self-hosted use.

- No private production credentials are included in the public tree
- Pro / commercial distribution, if any, is separate from this repository

See repository license file for exact terms (add `LICENSE` if not present).

---

## 👏 Credits

<div align="center">

**SvmProxmox**

**Powered by AnkitCoder**

<br/>

[![AnkitCoder](https://img.shields.io/badge/Developer-AnkitCoder-f57c00?style=for-the-badge)](#)
[![GitHub](https://img.shields.io/badge/GitHub-AnkitKing7-181717?style=for-the-badge&logo=github)](https://github.com/AnkitKing7)

</div>

### Acknowledgements

- Proxmox VE — inspiration for operational clarity
- Flask & Jinja — application foundation
- Font Awesome — iconography
- Community testers and early adopters

---

## 📞 Support

- **Issues:** [GitHub Issues](https://github.com/AnkitKing7/SvmProxmox/issues)
- **Discussions:** use the repository Discussions tab (if enabled)
- **Security:** report vulnerabilities privately when possible

When opening an issue, include:

- OS version
- Panel version
- Relevant `journalctl` snippet
- Steps to reproduce

---

## 📝 Changelog

### v2.0 — Community Edition

- Full rebrand to **SvmProxmox**
- Developer credit **AnkitCoder** across UI and defaults
- Root-level source archives (no wrapper folder)
- Updated logos (SVG + PNG icon set)
- Orange / navy design tokens (`--svm-*`)
- GitHub Actions workflows for source packaging
- Node agent installer polish
- Settings-driven footer: `Powered by AnkitCoder | SvmProxmox © 2026 | Version 2.0`

### Earlier

- Initial community panel structure
- Multi-node agent model
- Admin and user dashboards
- Theme / glow / font controls

---

## 📦 Artifacts & Releases

GitHub Actions can build:

| Artifact | Description |
|----------|-------------|
| `SvmProxmox-Community-Source.tar.gz` | Full source, files at archive root |
| `SvmProxmox-Community-Source.zip` | Same content as zip |

Extract example:

```bash
mkdir svmproxmox && cd svmproxmox
tar -xzf ../SvmProxmox-Community-Source.tar.gz
# files appear directly — no nested wrapper folder
```

---

## 🧪 Verification Checklist

After install, verify:

- [ ] `systemctl is-active svmproxmox-community` → `active`
- [ ] Login works with saved credentials
- [ ] Admin → System Info shows `PANEL_NAME=SvmProxmox`
- [ ] Footer shows **Powered by AnkitCoder**
- [ ] Logo loads in sidebar
- [ ] Node can be added and reaches Online
- [ ] At least one VPS power action succeeds

---

## 🧭 Operational Tips

1. **Always** put TLS in front of production panels
2. Keep node agents on private networks when possible
3. Snapshot before major upgrades
4. Document your OS template naming scheme
5. Rotate node API keys on staff changes
6. Monitor disk on both panel and node hosts

---

## 📚 Appendix A — Useful Commands

```bash
# Panel
sudo systemctl status svmproxmox-community --no-pager
sudo systemctl restart svmproxmox-community
sudo journalctl -u svmproxmox-community -f
sudo cat /root/svmproxmox-community-credentials.txt

# Node
sudo systemctl status svmproxmox-node --no-pager
sudo journalctl -u svmproxmox-node -f
sudo cat /etc/svmproxmox-node/.env

# Files
ls -la /opt/svmproxmox-community
ls -la /etc/svmproxmox-community
ls -la /opt/svmproxmox-community/static/img
```

---

## 📚 Appendix B — Default Paths

| Path | Purpose |
|------|---------|
| `/opt/svmproxmox-community` | Application root |
| `/opt/svmproxmox-community/.venv` | Virtualenv |
| `/opt/svmproxmox-community/svmproxmox.db` | SQLite DB |
| `/etc/svmproxmox-community/community.env` | Panel env |
| `/etc/systemd/system/svmproxmox-community.service` | Panel unit |
| `/etc/svmproxmox-node/.env` | Node env |
| `/etc/systemd/system/svmproxmox-node.service` | Node unit |
| `/root/svmproxmox-community-credentials.txt` | First admin creds |

---

## 📚 Appendix C — Branding Quick Replace

If you fork and rebrand further, search for:

```text
SvmProxmox
svmproxmox
AnkitCoder
PANEL_NAME
PANEL_DEVELOPER
Powered by AnkitCoder
```

Keep file names and import paths in sync (`svmproxmox.py`, `from svmproxmox import ...`).

---

## 📚 Appendix D — UI Route Map (illustrative)

| Area | Examples |
|------|----------|
| Public | `/`, `/login`, `/register`, `/health` |
| User | `/dashboard`, `/profile`, `/vps`, `/notifications` |
| Admin | `/admin`, `/admin/nodes`, `/admin/users`, `/admin/settings` |
| Errors | `/403`, `/404`, `/500`, maintenance views |

Exact paths follow the Flask route table in `svmproxmox.py`.

---

## 📚 Appendix E — Safety Notes

- Community source does **not** ship production secrets
- Do not commit real `.env` files
- Do not expose node agent ports to the open internet without auth + firewall
- Treat backups as sensitive (they may contain customer metadata)

---

## 🏁 Final Notes

SvmProxmox aims to be the clean, fast, self-hosted control panel you can actually understand and extend.

If it helps your homelab or business:

1. Star the repository
2. Report bugs with logs
3. Share improvements via PR

<br/>

<div align="center">

**SvmProxmox Community Edition**

**Powered by AnkitCoder**

<br/>

```text
curl -fsSL https://raw.githubusercontent.com/AnkitKing7/SvmProxmox/main/install.sh | sudo bash
```

<br/>

[![Star](https://img.shields.io/github/stars/AnkitKing7/SvmProxmox?style=social)](https://github.com/AnkitKing7/SvmProxmox)
[![Fork](https://img.shields.io/github/forks/AnkitKing7/SvmProxmox?style=social)](https://github.com/AnkitKing7/SvmProxmox)

<br/>

<sub>Made with care for operators who want clarity over complexity.</sub>

</div>

<!--
  README generated for SvmProxmox Community Edition
  Branding: SvmProxmox · AnkitCoder
  Keep this file in repo root as README.md
-->


---

## 📐 Appendix F — Architecture Deep Dive

### Panel process model

```text
systemd
  └─ svmproxmox-community.service
       └─ python svmproxmox.py
            ├─ Flask app context
            ├─ SQLite connections (per request / pool pattern as implemented)
            ├─ Template renderer (Jinja2)
            └─ Optional outbound HTTP to node agents
```

### Node agent process model

```text
systemd
  └─ svmproxmox-node.service
       └─ python node.py
            ├─ Flask API for panel commands
            ├─ Local LXC/Incus executions
            └─ Host metrics collectors
```

### Trust boundary

```text
Internet users ──► TLS proxy ──► Panel (auth required for private routes)
                                      │
                                      │ API key
                                      ▼
                                 Node agents (private network preferred)
                                      │
                                      ▼
                                    LXC runtime
```

### Data stores

| Store | Contents |
|-------|----------|
| SQLite | Users, VPS metadata, nodes, settings, notifications |
| Uploads dir | Avatars, custom icons, settings assets |
| Env files | Secrets, bind addresses, developer strings |
| Journald | Runtime logs |

---

## 📐 Appendix G — Installer Behavior

`install.sh` high-level algorithm:

1. Wait for `apt` locks to clear
2. Install system packages
3. Create temp dir and download source archive
4. Locate `svmproxmox.py` regardless of wrapper folder
5. Backup existing `/opt/svmproxmox-community` if present
6. Copy source into app dir
7. Create virtualenv + `pip install -r requirements.txt`
8. Write environment file with `PANEL_NAME=SvmProxmox` and `PANEL_DEVELOPER=AnkitCoder`
9. Generate secret + admin password
10. Install systemd unit and start service
11. Write credentials file with restrictive permissions

---

## 📐 Appendix H — UI Inventory

### Public templates

- `index.html` — marketing / landing
- `login.html` — authentication
- `register.html` — registration
- `forgot_password.html` / `reset_password.html`
- `health.html`
- `maintenance.html` / `suspended.html`
- `activate_license.html`

### User templates

- `dashboard.html`
- `profile.html`
- `vps_list.html` / `vps_detail.html` / `vps_console.html` / `vps_files.html`
- `notifications.html` / `notification_list.html`
- `ports.html`
- `console.html`

### Admin templates

- `admin/dashboard.html`
- `admin/nodes.html` / `nodes_create.html` / `node_detail.html` / `node_edit.html` / `node_view.html`
- `admin/vps.html` / `vps_create.html` / `vps_edit.html` / `vps_expiration.html` / `vps_expiring.html`
- `admin/users.html` / `users_create.html` / `users_edit.html` / `user_detail.html`
- `admin/settings.html`
- `admin/themes.html` / `fonts.html` / `glow.html`
- `admin/logs.html` / `system_info.html` / `api.html`
- `admin/backup_list.html` / `os_icons.html`
- `admin/error_solver.html` / `error_solver_enhanced.html` / `maintenance.html`

### Error templates

- `errors/403.html`
- `errors/404.html`
- `errors/500.html`
- `errors/maintenance.html`

---

## 📐 Appendix I — CSS Architecture Notes

`static/css/svmproxmox.css` intentionally:

- Overrides legacy neon styles with calm navy/orange
- Uses `!important` selectively to win against inline theme experiments
- Targets shared class names: `.sidebar`, `.card`, `.btn-primary`, `.nav-link`
- Keeps behavior intact while normalizing look

Animation hooks in templates use names such as:

- `svmproxmoxGlowPulse`
- `svmproxmoxGlowPulse2`

---

## 📐 Appendix J — JavaScript Helpers

| File | Role |
|------|------|
| `static/js/animations.js` | Micro-interactions / UI polish |
| `static/js/font-loader.js` | Font loading / stuck loader safety |

Inline scripts in `base.html` / `admin-base.html` handle:

- Sidebar collapse
- Notification dropdowns
- Optional AI chat widget toggles
- Theme-related DOM attributes

---

## 📐 Appendix K — Security Threat Model (short)

| Threat | Mitigation |
|--------|------------|
| Stolen admin password | Force change on first login; strong secret key |
| Exposed panel port | Nginx TLS + firewall |
| Rogue node commands | API key auth; private networking |
| Session fixation | Flask session hardening; HTTPS |
| Supply chain | Pin deps; review `requirements.txt` |
| Backup leakage | Encrypt offsite backups; restrict file modes |

---

## 📐 Appendix L — Performance Tips

- Serve static assets via Nginx in production
- Keep SQLite on SSD
- Avoid huge log retention on the panel disk
- Limit concurrent console sessions on small nodes
- Monitor `journald` disk usage

---

## 📐 Appendix M — Migration Notes

When moving between servers:

1. Stop panel service
2. Copy `svmproxmox.db`
3. Copy `/etc/svmproxmox-community/community.env`
4. Copy `static/uploads`
5. Reinstall unit or reuse installer with backup path
6. Update DNS / TLS certificates
7. Re-point node agents if panel IP changed

---

## 📐 Appendix N — FAQ

**Q: Does Community Edition need a license key?**  
A: No. It is designed to run without Pro activation.

**Q: Can I change the name in the UI?**  
A: Yes — `PANEL_NAME` and Admin → Settings.

**Q: Where is the footer text controlled?**  
A: Default in code/settings: `Powered by AnkitCoder | SvmProxmox © 2026 | Version 2.0`.

**Q: Why is my node offline?**  
A: Check agent service, API key, and network path from panel to node.

**Q: Can I use Docker?**  
A: Not first-class in this Community tree yet; track the roadmap.

**Q: Is SQLite enough?**  
A: For single-panel Community deployments, yes. Large multi-tenant production may later prefer external DB (roadmap).

---

## 📐 Appendix O — Badge Reference

Common shields used in this README:

```markdown
![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=flat-square&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-3.x-000000?style=flat-square&logo=flask&logoColor=white)
![Version](https://img.shields.io/badge/Version-2.0-f57c00?style=flat-square)
![Powered by](https://img.shields.io/badge/Powered%20by-AnkitCoder-1d2733?style=flat-square)
```

---

## 📐 Appendix P — ASCII Logo Variants

```text
SvmProxmox
──────────
Powered by AnkitCoder
```

```text
[ S ]  SvmProxmox
       by AnkitCoder
```

```text
╔══════════════════════╗
║  SvmProxmox Panel    ║
║  AnkitCoder · v2.0   ║
╚══════════════════════╝
```

---

## 📐 Appendix Q — Release Checklist

- [ ] Version bumped in code + README
- [ ] Screenshots updated (if UI changed)
- [ ] `install.sh` still finds `svmproxmox.py`
- [ ] Workflow builds root-level archives
- [ ] Fresh VM install test
- [ ] Node agent install test
- [ ] Footer & logo verified

---

## 📐 Appendix R — Glossary

| Term | Meaning |
|------|---------|
| Panel | The central SvmProxmox web application |
| Node | A hypervisor host running the agent |
| Agent | `node.py` service executing local LXC ops |
| VPS | Managed container instance in this UI model |
| Community Edition | Public self-hosted distribution |
| API key | Shared secret between panel and agent |

---

## 📐 Appendix S — Style Guide for Contributors

- Prefer clear names over abbreviations in new code
- Keep user-visible strings brand-consistent
- Do not reintroduce old product names
- Match existing template structure when adding pages
- Document new env vars in this README

---

## 📐 Appendix T — Endmatter

This README is intentionally detailed so operators can deploy, harden, and extend SvmProxmox without tribal knowledge.

**Product:** SvmProxmox Community Edition  
**Developer:** AnkitCoder  
**Panel default port:** `5000`  
**Primary accent:** `#f57c00`  
**Primary navy:** `#1d2733`

Thank you for running SvmProxmox.

<div align="center">

**★ Star the repo if this was useful ★**

</div>


---

## 📐 Appendix U — Sample community.env

```bash
# /etc/svmproxmox-community/community.env
PANEL_NAME=SvmProxmox
PANEL_DEVELOPER=AnkitCoder
PANEL_VERSION=2.0
SECRET_KEY=REPLACE_WITH_LONG_RANDOM_STRING
DATABASE_PATH=/opt/svmproxmox-community/svmproxmox.db
HOST=0.0.0.0
PORT=5000
# Optional integrations
# DISCORD_CLIENT_ID=
# DISCORD_CLIENT_SECRET=
# DISCORD_REDIRECT_URI=https://panel.example.com/auth/discord/callback
```

---

## 📐 Appendix V — Sample systemd unit (panel)

```ini
[Unit]
Description=SvmProxmox Community management panel
After=network.target

[Service]
Type=simple
WorkingDirectory=/opt/svmproxmox-community
EnvironmentFile=/etc/svmproxmox-community/community.env
ExecStart=/opt/svmproxmox-community/.venv/bin/python /opt/svmproxmox-community/svmproxmox.py
Restart=on-failure
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
```

---

## 📐 Appendix W — Sample systemd unit (node)

```ini
[Unit]
Description=SvmProxmox Node Agent v2.0
After=network.target

[Service]
Type=simple
EnvironmentFile=/etc/svmproxmox-node/.env
ExecStart=/usr/bin/python3 /opt/svmproxmox-node/node.py
Restart=on-failure
RestartSec=5
SyslogIdentifier=svmproxmox-node

[Install]
WantedBy=multi-user.target
```

---

## 📐 Appendix X — API Examples (illustrative)

### Health / version

```bash
curl -s http://127.0.0.1:5000/api/health | jq
```

### Authorized node-facing style call (shape depends on implementation)

```bash
curl -s \
  -H "Authorization: Bearer YOUR_API_KEY" \
  http://127.0.0.1:5000/api/nodes | jq
```

### Power action pseudo-example

```bash
curl -s -X POST \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"action":"restart"}' \
  http://127.0.0.1:5000/api/vps/123/power | jq
```

> Exact paths and payloads follow `api.py` and `svmproxmox.py`. Treat these as orientation examples.

---

## 📐 Appendix Y — Nginx + Certbot quick path

```bash
sudo apt update
sudo apt install -y nginx certbot python3-certbot-nginx
sudo nano /etc/nginx/sites-available/svmproxmox
sudo ln -s /etc/nginx/sites-available/svmproxmox /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
sudo certbot --nginx -d panel.example.com
```

---

## 📐 Appendix Z — Firewall examples

### UFW

```bash
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw deny 5000/tcp
sudo ufw enable
sudo ufw status
```

### Node agent (allow only from panel IP)

```bash
sudo ufw allow from PANEL_IP to any port AGENT_PORT proto tcp
```

---

## 📚 Extended Feature Matrix

| Feature | Community | Notes |
|---------|-----------|-------|
| Local auth | ✅ | Built-in |
| Multi-node | ✅ | Via agent |
| VPS lifecycle | ✅ | Create/power/delete flows |
| Web console | ✅ | Template-backed |
| File browser | ✅ | Per VPS views |
| Themes | ✅ | Admin controls |
| Custom logo | ✅ | Settings + static |
| API | ✅ | `api.py` |
| Node installer | ✅ | `node.py --install` |
| SQLite | ✅ | Default |
| Discord OAuth | ⚙️ | Configurable |
| AI assistant UI | ⚙️ | Provider-dependent |
| Docker official | 🔜 | Roadmap |
| External DB | 🔜 | Roadmap |
| Full RBAC matrix | 🔜 | Roadmap |

---

## 📚 Operator Runbooks

### Runbook: First 15 minutes

1. Install with one-liner
2. Read credentials file
3. Login + change password
4. Set panel name + logo
5. Create node + install agent
6. Create test VPS
7. Start / console / stop test
8. Configure Nginx + TLS
9. Close port 5000 publicly
10. Snapshot disk

### Runbook: Rotate node API key

1. Admin → Nodes → select node
2. Generate / set new key
3. Update `/etc/svmproxmox-node/.env` on node
4. `systemctl restart svmproxmox-node`
5. Confirm Online in panel
6. Remove old key references

### Runbook: Disaster recovery (panel)

1. Provision new Ubuntu host
2. Install panel (or restore `/opt` + `/etc`)
3. Restore `svmproxmox.db` and uploads
4. Restore env file / secret key
5. Start service
6. Re-issue TLS
7. Verify nodes still reachable

### Runbook: Upgrade from archive

1. Backup DB + env + uploads
2. Stop service
3. Extract new source over app dir (preserve uploads/db)
4. `pip install -r requirements.txt` inside venv
5. Start service
6. Smoke test login + one VPS action

---

## 📚 Template Customization Guide

### Change sidebar title

Controlled by panel name + template spans:

```html
<span class="logo-main">SvmProxmox</span>
<span class="logo-sub">by AnkitCoder</span>
```

### Change footer

Default setting key `footer_text`:

```text
Powered by AnkitCoder | SvmProxmox © 2026 | Version 2.0
```

### Change accent color

Update CSS variables in `static/css/svmproxmox.css` and any admin theme defaults.

### Add a new admin page

1. Create `templates/admin/my_page.html` extending `admin-base.html`
2. Add route in `svmproxmox.py`
3. Add sidebar link in `admin-base.html`
4. Restrict to admin role

---

## 📚 Database Notes

Community Edition uses SQLite for:

- users
- sessions-related persistence (as implemented)
- nodes
- vps records
- settings key/value
- notifications
- optional license/activation flags

Maintenance tips:

```bash
# integrity check
sqlite3 /opt/svmproxmox-community/svmproxmox.db 'PRAGMA integrity_check;'

# backup
sqlite3 /opt/svmproxmox-community/svmproxmox.db ".backup '/root/svmproxmox-backup.db'"
```

---

## 📚 Logging Strategy

| Channel | Destination |
|---------|-------------|
| Panel stdout/err | journald via systemd |
| Node stdout/err | journald via systemd |
| App-level logger | configured in Python modules |
| Access proxy logs | Nginx access/error logs |

Suggested retention: rely on journald vacuum policies.

```bash
sudo journalctl --vacuum-time=14d
```

---

## 📚 Accessibility & UX Notes

- High-contrast orange on navy for primary actions
- Responsive templates for common breakpoints
- Font stack includes system UI fonts as fallback
- Loader fail-safes in JS to avoid stuck overlays

---

## 📚 Internationalization (future)

Current Community UI strings are primarily English.  
A future i18n pack approach may use:

- Jinja translation filters
- JSON locale files under `static/i18n/`
- Per-user locale preference

---

## 📚 Observability Wishlist

- `/metrics` Prometheus endpoint
- Structured JSON logs toggle
- Per-node latency panels
- Alert webhook on node offline

---

## 📚 Compliance Notes (operator responsibility)

- You are responsible for customer data handling on your deployment
- Enable TLS for any internet-facing panel
- Restrict staff access to credential files
- Keep audit-relevant logs for your jurisdiction needs

---

## 📚 Packaging Notes

Root-level archives mean:

```bash
tar -tzf SvmProxmox-Community-Source.tar.gz | head
# ./svmproxmox.py
# ./templates/...
# not ./svmproxmox-community-release/svmproxmox.py
```

This simplifies GitHub uploads and installer `find svmproxmox.py` logic.

---

## 📚 GitHub Actions Summary

| Workflow | Purpose |
|----------|---------|
| Build source archives | Produce tar.gz/zip artifacts |
| Unzip on push | Optional: extract uploaded zip into repo root |

Ensure workflows never commit secrets.

---

## 📚 File Ownership Recommendations

```bash
# After manual copy
sudo chown -R root:root /opt/svmproxmox-community
sudo chmod 600 /etc/svmproxmox-community/community.env
sudo chmod 600 /root/svmproxmox-community-credentials.txt
```

---

## 📚 SELinux / AppArmor

On hardened distros, allow the panel/node processes network and LXC interactions per your security profile. Community docs assume typical Ubuntu AppArmor defaults with LXC already functioning.

---

## 📚 Time sync

Ensure NTP is active so expiration views and logs remain coherent:

```bash
timedatectl status
```

---

## 📚 Capacity Planning (rough)

| Target | Panel RAM | Node sizing |
|--------|-----------|-------------|
| Homelab 5–20 VPS | 1–2 GB | per host workload |
| Small provider 50–200 VPS | 2–4 GB | multiple nodes |
| Larger | consider external DB roadmap + HA proxy |

---

## 📚 Support Bundle (what to collect)

When asking for help, package:

```bash
mkdir /tmp/svm-support
sudo systemctl status svmproxmox-community > /tmp/svm-support/panel-status.txt
sudo journalctl -u svmproxmox-community -n 200 --no-pager > /tmp/svm-support/panel-log.txt
sudo systemctl status svmproxmox-node > /tmp/svm-support/node-status.txt 2>/dev/null || true
uname -a > /tmp/svm-support/uname.txt
cat /etc/os-release > /tmp/svm-support/os-release.txt
tar -czf svm-support.tar.gz -C /tmp svm-support
```

Remove secrets before sharing.

---

## 📚 Final Branding Block

```text
Product : SvmProxmox Community Edition
Developer : AnkitCoder
Version : 2.0
Accent : #f57c00
Navy : #1d2733
Footer : Powered by AnkitCoder | SvmProxmox © 2026 | Version 2.0
Install : curl -fsSL https://raw.githubusercontent.com/AnkitKing7/SvmProxmox/main/install.sh | sudo bash
```

---

<div align="center">

### Thank you for choosing SvmProxmox

**Powered by AnkitCoder**

<br/>

[![GitHub](https://img.shields.io/badge/Repo-AnkitKing7%2FSvmProxmox-181717?style=for-the-badge&logo=github)](https://github.com/AnkitKing7/SvmProxmox)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![Flask](https://img.shields.io/badge/Flask-Backend-000000?style=for-the-badge&logo=flask&logoColor=white)](https://flask.palletsprojects.com)

<br/>

<sub>SvmProxmox Community Edition — self-hosted LXC/VPS control, built for operators.</sub>

</div>


---

## 📚 Screenshot Placeholders

> Replace these with real captures from your deployment.

```text
[Dashboard — resource cards + navigation]
[Admin Nodes — agent status table]
[VPS Detail — power controls + console button]
[Settings — branding + footer text]
[Login — SvmProxmox logo + AnkitCoder credit]
```

Suggested capture checklist:

1. Landing page hero
2. Login screen
3. User dashboard
4. Admin dashboard
5. Node list with Online badge
6. VPS create form
7. Web console session
8. Theme / glow settings
9. Mobile sidebar collapsed state

---

## 📚 Copy Deck (marketing snippets)

**Short:**  
SvmProxmox is a self-hosted LXC/VPS panel with a clean Proxmox-inspired UI.

**Medium:**  
SvmProxmox Community Edition helps you manage containers across nodes with a modern Flask panel, node agents, and branding powered by AnkitCoder.

**Long:**  
SvmProxmox delivers a practical control plane for operators who want multi-node LXC management without heavy enterprise overhead. Install in one line, connect agents with API keys, and run day-2 operations from a responsive dashboard.

---

## 📚 Social Preview Text

```text
Title: SvmProxmox — Self-hosted LXC/VPS Panel
Description: Community Edition by AnkitCoder. One-line install. Multi-node agents. Modern UI.
```

---

## 📚 License Header Suggestion (source files)

```text
SvmProxmox Community Edition
Powered by AnkitCoder
```

---

## 📚 Closing Operator Message

If you are reading this README after a successful install: welcome.

Your next best steps are always the same:

1. Secure the panel with TLS
2. Change the admin password
3. Add your first node
4. Create a disposable test VPS
5. Document your own runbooks on top of this guide

SvmProxmox is intentionally understandable. Keep it that way as you extend it.

**Powered by AnkitCoder**

---

<div align="center">

```text
███████╗██╗   ██╗███╗   ███╗██████╗ ██████╗  ██████╗ ██╗  ██╗███╗   ███╗ ██████╗ ██╗  ██╗
██╔════╝██║   ██║████╗ ████║██╔══██╗██╔══██╗██╔═══██╗╚██╗██╔╝████╗ ████║██╔═══██╗╚██╗██╔╝
███████╗██║   ██║██╔████╔██║██████╔╝██████╔╝██║   ██║ ╚███╔╝ ██╔████╔██║██║   ██║ ╚███╔╝ 
╚════██║╚██╗ ██╔╝██║╚██╔╝██║██╔═══╝ ██╔══██╗██║   ██║ ██╔██╗ ██║╚██╔╝██║██║   ██║ ██╔██╗ 
███████║ ╚████╔╝ ██║ ╚═╝ ██║██║     ██║  ██║╚██████╔╝██╔╝ ██╗██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗
╚══════╝  ╚═══╝  ╚═╝     ╚═╝╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝
```

**Community Edition v2.0**

[Documentation](#-table-of-contents) · [Install](#-installation) · [GitHub](https://github.com/AnkitKing7/SvmProxmox)

</div>


---

<!-- End of SvmProxmox Advanced README · Powered by AnkitCoder · v2.0 -->
