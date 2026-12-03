#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════════════════════
#  SvmProxmox Community Edition — Advanced Installer
#  Powered by AnkitCoder
# ═══════════════════════════════════════════════════════════════════════════════
#  Usage:
#    curl -fsSL https://raw.githubusercontent.com/AnkitKing7/SvmProxmox/main/install.sh | sudo bash
#    sudo bash install.sh
#    sudo SVMPROXMOX_PORT=8080 bash install.sh
# ═══════════════════════════════════════════════════════════════════════════════

set -Eeuo pipefail

# ── Branding / defaults ──────────────────────────────────────────────────────
REPO_OWNER="${SVMPROXMOX_REPO_OWNER:-AnkitKing7}"
REPO_NAME="${SVMPROXMOX_REPO_NAME:-SvmProxmox}"
BRANCH="${SVMPROXMOX_BRANCH:-main}"
APP_DIR="${SVMPROXMOX_APP_DIR:-/opt/svmproxmox-community}"
ENV_DIR="${SVMPROXMOX_ENV_DIR:-/etc/svmproxmox-community}"
ENV_FILE="$ENV_DIR/community.env"
SERVICE_NAME="${SVMPROXMOX_SERVICE:-svmproxmox-community}"
CREDENTIAL_FILE="${SVMPROXMOX_CRED_FILE:-/root/svmproxmox-community-credentials.txt}"
PORT="${SVMPROXMOX_PORT:-5000}"
PANEL_NAME="SvmProxmox"
PANEL_DEVELOPER="AnkitCoder"
PANEL_VERSION="2.0-community"
MIN_DISK_MB=512
MIN_RAM_MB=512
INSTALL_LOG="/var/log/svmproxmox-install.log"

# ── Colors ───────────────────────────────────────────────────────────────────
if [[ -t 1 ]] && command -v tput >/dev/null 2>&1; then
  C_RESET="$(tput sgr0)"
  C_BOLD="$(tput bold)"
  C_DIM="$(tput dim)"
  C_RED="$(tput setaf 1)"
  C_GREEN="$(tput setaf 2)"
  C_YELLOW="$(tput setaf 3)"
  C_BLUE="$(tput setaf 4)"
  C_MAGENTA="$(tput setaf 5)"
  C_CYAN="$(tput setaf 6)"
  C_ORANGE="$(tput setaf 3)"
else
  C_RESET=""; C_BOLD=""; C_DIM=""
  C_RED=""; C_GREEN=""; C_YELLOW=""; C_BLUE=""; C_MAGENTA=""; C_CYAN=""; C_ORANGE=""
fi

# ── Logging ──────────────────────────────────────────────────────────────────
mkdir -p "$(dirname "$INSTALL_LOG")" 2>/dev/null || true
touch "$INSTALL_LOG" 2>/dev/null || INSTALL_LOG="/tmp/svmproxmox-install.log"

_ts() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }

log() {
  local msg="$*"
  printf '%s\n' "[$(_ts)] [INFO] $msg" >>"$INSTALL_LOG" 2>/dev/null || true
  printf '\n%s[SvmProxmox]%s %s\n' "$C_CYAN$C_BOLD" "$C_RESET" "$msg"
}

ok() {
  local msg="$*"
  printf '%s\n' "[$(_ts)] [ OK ] $msg" >>"$INSTALL_LOG" 2>/dev/null || true
  printf '%s[  OK  ]%s %s\n' "$C_GREEN$C_BOLD" "$C_RESET" "$msg"
}

warn() {
  local msg="$*"
  printf '%s\n' "[$(_ts)] [WARN] $msg" >>"$INSTALL_LOG" 2>/dev/null || true
  printf '%s[ WARN ]%s %s\n' "$C_YELLOW$C_BOLD" "$C_RESET" "$msg"
}

fail() {
  local msg="$*"
  printf '%s\n' "[$(_ts)] [FAIL] $msg" >>"$INSTALL_LOG" 2>/dev/null || true
  printf '\n%s[ERROR]%s %s\n' "$C_RED$C_BOLD" "$C_RESET" "$msg" >&2
  printf '%s        See log: %s%s\n' "$C_DIM" "$INSTALL_LOG" "$C_RESET" >&2
  exit 1
}

on_err() {
  local line="${1:-?}"
  fail "Installation failed on line ${line}. Check $INSTALL_LOG"
}
trap 'on_err $LINENO' ERR

# ── Banner ───────────────────────────────────────────────────────────────────
print_banner() {
  printf '%s\n' "${C_ORANGE}${C_BOLD}"
  cat <<'BANNER'
   ███████╗██╗   ██╗███╗   ███╗██████╗ ██████╗  ██████╗ ██╗  ██╗███╗   ███╗ ██████╗ ██╗  ██╗
   ██╔════╝██║   ██║████╗ ████║██╔══██╗██╔══██╗██╔═══██╗╚██╗██╔╝████╗ ████║██╔═══██╗╚██╗██╔╝
   ███████╗██║   ██║██╔████╔██║██████╔╝██████╔╝██║   ██║ ╚███╔╝ ██╔████╔██║██║   ██║ ╚███╔╝ 
   ╚════██║╚██╗ ██╔╝██║╚██╔╝██║██╔═══╝ ██╔══██╗██║   ██║ ██╔██╗ ██║╚██╔╝██║██║   ██║ ██╔██╗ 
   ███████║ ╚████╔╝ ██║ ╚═╝ ██║██║     ██║  ██║╚██████╔╝██╔╝ ██╗██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗
   ╚══════╝  ╚═══╝  ╚═╝     ╚═╝╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝
BANNER
  printf '%s\n' "${C_RESET}"
  printf '   %sCommunity Edition Installer%s  ·  %sPowered by AnkitCoder%s  ·  v%s\n\n' \
    "$C_BOLD" "$C_RESET" "$C_CYAN" "$C_RESET" "$PANEL_VERSION"
}

# ── Preflight ────────────────────────────────────────────────────────────────
require_root() {
  [[ "${EUID}" -eq 0 ]] || fail "Run as root or with sudo."
}

require_systemd() {
  command -v systemctl >/dev/null 2>&1 || fail "systemd is required on this host."
  [[ -d /run/systemd/system ]] || warn "systemd runtime dir missing — service enable may fail."
}

detect_os() {
  if [[ -r /etc/os-release ]]; then
    # shellcheck disable=SC1091
    . /etc/os-release
  else
    fail "Cannot detect OS (/etc/os-release missing)."
  fi
  case "${ID:-}" in
    ubuntu|debian) ok "OS detected: ${PRETTY_NAME:-$ID}" ;;
    *) fail "Unsupported OS '${ID:-unknown}'. Ubuntu 22.04/24.04 or Debian 12 required." ;;
  esac
}

check_resources() {
  local ram_kb disk_kb ram_mb disk_mb
  ram_kb="$(awk '/MemTotal/ {print $2}' /proc/meminfo 2>/dev/null || echo 0)"
  ram_mb=$((ram_kb / 1024))
  disk_kb="$(df -k /opt 2>/dev/null | awk 'NR==2{print $4}' || df -k / | awk 'NR==2{print $4}')"
  disk_mb=$((disk_kb / 1024))

  if (( ram_mb < MIN_RAM_MB )); then
    warn "Low RAM: ${ram_mb}MB (recommended ≥ ${MIN_RAM_MB}MB). Continuing anyway."
  else
    ok "Memory: ${ram_mb}MB"
  fi
  if (( disk_mb < MIN_DISK_MB )); then
    warn "Low free disk on install target: ${disk_mb}MB (recommended ≥ ${MIN_DISK_MB}MB)."
  else
    ok "Free disk: ${disk_mb}MB"
  fi
}

check_port() {
  if command -v ss >/dev/null 2>&1; then
    if ss -tln | awk '{print $4}' | grep -Eq "[:.]${PORT}\$"; then
      warn "Port ${PORT} appears already in use. Installer will still configure the service on this port."
    else
      ok "Port ${PORT} looks free"
    fi
  fi
}

wait_for_apt() {
  log "Waiting for package manager locks..."
  local i
  for i in $(seq 1 90); do
    if ! fuser /var/lib/dpkg/lock-frontend /var/lib/apt/lists/lock /var/cache/apt/archives/lock >/dev/null 2>&1; then
      ok "Package manager ready"
      return 0
    fi
    sleep 2
  done
  warn "apt locks still present after wait — attempting to continue"
}

# ── Packages ─────────────────────────────────────────────────────────────────
install_packages() {
  export DEBIAN_FRONTEND=noninteractive
  log "Updating package indexes..."
  apt-get update -y

  log "Installing dependencies..."
  apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    python3 \
    python3-venv \
    python3-pip \
    python3-dev \
    build-essential \
    git \
    unzip \
    tar \
    sqlite3 \
    openssl

  command -v python3 >/dev/null || fail "python3 not available after package install"
  command -v curl >/dev/null || fail "curl not available after package install"
  ok "System packages installed"
}

# ── Download source ──────────────────────────────────────────────────────────
download_source() {
  TMP_DIR="$(mktemp -d)"
  cleanup_tmp() { rm -rf "$TMP_DIR"; }
  trap 'cleanup_tmp; on_err $LINENO' ERR

  local urls=()
  # Prefer GitHub raw / release style locations
  urls+=(
    "https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}/SvmProxmox-Community-Source.tar.gz"
    "https://github.com/${REPO_OWNER}/${REPO_NAME}/releases/latest/download/SvmProxmox-Community-Source.tar.gz"
    "https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}/SvmProxmox-Community-Source.zip"
  )

  local url archive=""
  for url in "${urls[@]}"; do
    log "Trying source: $url"
    if curl --fail --location --retry 3 --retry-delay 2 --connect-timeout 15 \
         --silent --show-error "$url" -o "$TMP_DIR/source.blob"; then
      archive="$TMP_DIR/source.blob"
      ok "Downloaded from $url"
      break
    else
      warn "Download failed: $url"
    fi
  done

  # Local fallback: same directory as this script
  if [[ -z "$archive" || ! -s "$archive" ]]; then
    local script_dir
    script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || true)"
    if [[ -n "$script_dir" && -f "$script_dir/SvmProxmox-Community-Source.tar.gz" ]]; then
      cp -f "$script_dir/SvmProxmox-Community-Source.tar.gz" "$TMP_DIR/source.blob"
      archive="$TMP_DIR/source.blob"
      ok "Using local SvmProxmox-Community-Source.tar.gz"
    elif [[ -n "$script_dir" && -f "$script_dir/SvmProxmox-Community-Source.zip" ]]; then
      cp -f "$script_dir/SvmProxmox-Community-Source.zip" "$TMP_DIR/source.blob"
      archive="$TMP_DIR/source.blob"
      ok "Using local SvmProxmox-Community-Source.zip"
    fi
  fi

  [[ -n "$archive" && -s "$archive" ]] || fail "Could not download or locate SvmProxmox source archive."

  log "Extracting source..."
  mkdir -p "$TMP_DIR/extract"
  if unzip -t "$archive" >/dev/null 2>&1; then
    unzip -q -o "$archive" -d "$TMP_DIR/extract"
  else
    # try tar; if fails, try unzip
    if ! tar -xzf "$archive" -C "$TMP_DIR/extract" 2>/dev/null; then
      unzip -q -o "$archive" -d "$TMP_DIR/extract" || fail "Unable to extract source archive"
    fi
  fi

  SOURCE_DIR="$(dirname "$(find "$TMP_DIR/extract" -type f -name 'svmproxmox.py' -print -quit 2>/dev/null || true)")"
  [[ -n "${SOURCE_DIR}" && -f "${SOURCE_DIR}/svmproxmox.py" ]] \
    || fail "Archive is missing svmproxmox.py (is the GitHub bundle uploaded?)."

  ok "Source located at stage: $SOURCE_DIR"
}

# ── Deploy application ───────────────────────────────────────────────────────
backup_existing() {
  if [[ -d "$APP_DIR" ]]; then
    BACKUP_DIR="${APP_DIR}.backup.$(date -u +%Y%m%d%H%M%S)"
    log "Existing install found — backing up to $BACKUP_DIR"
    systemctl stop "$SERVICE_NAME" 2>/dev/null || true
    mv "$APP_DIR" "$BACKUP_DIR"
    ok "Backup created"
  fi
}

deploy_files() {
  log "Deploying application files to $APP_DIR ..."
  mkdir -p "$APP_DIR" "$ENV_DIR"
  cp -a "$SOURCE_DIR"/. "$APP_DIR/"
  mkdir -p \
    "$APP_DIR/static/uploads/profiles" \
    "$APP_DIR/static/uploads/settings" \
    "$APP_DIR/static/uploads/os_icons" \
    "$APP_DIR/backups"

  # Ensure main entry exists
  [[ -f "$APP_DIR/svmproxmox.py" ]] || fail "Deploy failed: svmproxmox.py missing in $APP_DIR"
  [[ -f "$APP_DIR/requirements.txt" ]] || warn "requirements.txt not found — pip install may fail"

  chown -R root:root "$APP_DIR" "$ENV_DIR"
  chmod 700 "$APP_DIR" "$ENV_DIR"
  ok "Files deployed"
}

# ── Python venv ──────────────────────────────────────────────────────────────
setup_venv() {
  log "Creating Python virtual environment..."
  python3 -m venv "$APP_DIR/.venv"
  # shellcheck disable=SC1091
  source "$APP_DIR/.venv/bin/activate"
  python -m pip install --upgrade pip wheel setuptools
  if [[ -f "$APP_DIR/requirements.txt" ]]; then
    pip install --requirement "$APP_DIR/requirements.txt"
  else
    # Minimal fallback deps commonly needed
    pip install flask werkzeug jinja2 requests
    warn "Installed minimal Flask stack (no requirements.txt)."
  fi
  ok "Virtualenv ready: $APP_DIR/.venv"
}

# ── Environment & credentials ────────────────────────────────────────────────
write_env_and_creds() {
  if [[ -f "$ENV_FILE" ]]; then
    log "Keeping existing environment file: $ENV_FILE"
    # Ensure branding keys exist / updated without clobbering secrets
    grep -q '^PANEL_NAME=' "$ENV_FILE" || echo "PANEL_NAME=$PANEL_NAME" >>"$ENV_FILE"
    grep -q '^PANEL_DEVELOPER=' "$ENV_FILE" || echo "PANEL_DEVELOPER=$PANEL_DEVELOPER" >>"$ENV_FILE"
    ok "Environment preserved"
    return 0
  fi

  log "Generating secrets and admin credentials..."
  local admin_password secret_key
  admin_password="$(python3 - <<'PY'
import secrets
print(secrets.token_urlsafe(18))
PY
)"
  secret_key="$(python3 - <<'PY'
import secrets
print(secrets.token_urlsafe(48))
PY
)"

  cat > "$ENV_FILE" <<EOF
# SvmProxmox Community Edition — generated by installer
# Powered by AnkitCoder
PANEL_NAME=$PANEL_NAME
PANEL_VERSION=$PANEL_VERSION
PANEL_DEVELOPER=$PANEL_DEVELOPER
SECRET_KEY=$secret_key
DATABASE_PATH=$APP_DIR/svmproxmox.db
HOST=0.0.0.0
PORT=$PORT
MAIN_ADMIN_USERNAME=admin
MAIN_ADMIN_PASSWORD=$admin_password
MAIN_ADMIN_EMAIL=admin@localhost
DEBUG_MODE=False
EOF
  chmod 600 "$ENV_FILE"

  local ip_guess
  ip_guess="$(hostname -I 2>/dev/null | awk '{print $1}')"
  [[ -n "$ip_guess" ]] || ip_guess="SERVER_IP"

  cat > "$CREDENTIAL_FILE" <<EOF
═══════════════════════════════════════════════════════════
  SvmProxmox Community Edition — First Login Credentials
  Powered by AnkitCoder
═══════════════════════════════════════════════════════════

  Panel URL : http://${ip_guess}:${PORT}
  Username  : admin
  Password  : ${admin_password}

  IMPORTANT
  ---------
  • Change this password immediately after first login.
  • Put the panel behind HTTPS (Nginx + Let's Encrypt) before public exposure.
  • Restrict firewall access to ports 80/443 in production.

  Useful commands
  ---------------
  sudo systemctl status ${SERVICE_NAME} --no-pager
  sudo journalctl -u ${SERVICE_NAME} -f
  sudo systemctl restart ${SERVICE_NAME}

  Paths
  -----
  App dir   : ${APP_DIR}
  Env file  : ${ENV_FILE}
  Database  : ${APP_DIR}/svmproxmox.db
  Install log: ${INSTALL_LOG}

═══════════════════════════════════════════════════════════
EOF
  chmod 600 "$CREDENTIAL_FILE"
  ok "Credentials written to $CREDENTIAL_FILE"
}

# ── systemd unit ─────────────────────────────────────────────────────────────
install_service() {
  log "Installing systemd unit ${SERVICE_NAME}.service ..."
  cat > "/etc/systemd/system/${SERVICE_NAME}.service" <<EOF
[Unit]
Description=SvmProxmox Community management panel (Powered by AnkitCoder)
Documentation=https://github.com/${REPO_OWNER}/${REPO_NAME}
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=${APP_DIR}
EnvironmentFile=${ENV_FILE}
ExecStart=${APP_DIR}/.venv/bin/python ${APP_DIR}/svmproxmox.py
Restart=always
RestartSec=5
TimeoutStopSec=30
LimitNOFILE=65535
SyslogIdentifier=${SERVICE_NAME}

# Hardening (safe defaults; adjust if your setup needs broader access)
NoNewPrivileges=false
PrivateTmp=true

[Install]
WantedBy=multi-user.target
EOF
  chmod 644 "/etc/systemd/system/${SERVICE_NAME}.service"
  systemctl daemon-reload
  systemctl enable "$SERVICE_NAME"
  systemctl restart "$SERVICE_NAME"
  ok "Service enabled and started"
}

# ── Health check ─────────────────────────────────────────────────────────────
health_check() {
  log "Running post-install health checks..."
  sleep 3

  if systemctl is-active --quiet "$SERVICE_NAME"; then
    ok "Service is active"
  else
    warn "Service not active yet — dumping recent logs"
    journalctl -u "$SERVICE_NAME" -n 40 --no-pager || true
  fi

  local i code
  for i in 1 2 3 4 5 6 7 8 9 10; do
    if command -v curl >/dev/null 2>&1; then
      code="$(curl -s -o /dev/null -w '%{http_code}' --connect-timeout 2 "http://127.0.0.1:${PORT}/" || true)"
      if [[ "$code" =~ ^(200|301|302|303|307|308|401|403)$ ]]; then
        ok "HTTP endpoint responded (status $code) on port ${PORT}"
        return 0
      fi
    fi
    sleep 1
  done
  warn "HTTP check did not get a success-like response yet. Check: journalctl -u ${SERVICE_NAME} -f"
}

# ── Firewall hint ────────────────────────────────────────────────────────────
firewall_hint() {
  if command -v ufw >/dev/null 2>&1; then
    if ufw status 2>/dev/null | grep -qi 'Status: active'; then
      warn "UFW is active. Allow SSH + 80/443; avoid exposing ${PORT} publicly long-term."
      printf '         Example: %ssudo ufw allow OpenSSH && sudo ufw allow 80 && sudo ufw allow 443%s\n' "$C_DIM" "$C_RESET"
    fi
  fi
}

# ── Summary ──────────────────────────────────────────────────────────────────
print_summary() {
  local ip_guess
  ip_guess="$(hostname -I 2>/dev/null | awk '{print $1}')"
  [[ -n "$ip_guess" ]] || ip_guess="YOUR_SERVER_IP"

  printf '\n'
  printf '%s' "$C_GREEN$C_BOLD"
  cat <<'BOX'
╔══════════════════════════════════════════════════════════════════════════════╗
║                     SvmProxmox installation complete                         ║
╚══════════════════════════════════════════════════════════════════════════════╝
BOX
  printf '%s' "$C_RESET"

  cat <<EOF

  ${C_BOLD}Product${C_RESET}     : ${PANEL_NAME} Community Edition
  ${C_BOLD}Developer${C_RESET}   : ${PANEL_DEVELOPER}
  ${C_BOLD}Version${C_RESET}     : ${PANEL_VERSION}

  ${C_BOLD}Panel URL${C_RESET}   : http://${ip_guess}:${PORT}
  ${C_BOLD}Credentials${C_RESET} : ${CREDENTIAL_FILE}
  ${C_BOLD}App dir${C_RESET}     : ${APP_DIR}
  ${C_BOLD}Env file${C_RESET}    : ${ENV_FILE}
  ${C_BOLD}Service${C_RESET}     : ${SERVICE_NAME}
  ${C_BOLD}Install log${C_RESET} : ${INSTALL_LOG}

  ${C_BOLD}Commands${C_RESET}
    sudo systemctl status ${SERVICE_NAME} --no-pager
    sudo journalctl -u ${SERVICE_NAME} -f
    sudo systemctl restart ${SERVICE_NAME}
    sudo cat ${CREDENTIAL_FILE}

  ${C_YELLOW}${C_BOLD}Next steps${C_RESET}
    1. Open the panel and log in
    2. Change the admin password immediately
    3. Configure logo / footer under Admin → Settings
    4. Add a node and install the agent (node.py --install)
    5. Put Nginx + TLS in front before public internet exposure

  ${C_CYAN}Powered by AnkitCoder${C_RESET}

EOF
}

# ── Main ─────────────────────────────────────────────────────────────────────
main() {
  print_banner
  log "Starting advanced installer..."
  printf '%s\n' "[$(_ts)] ===== SvmProxmox install begin =====" >>"$INSTALL_LOG" 2>/dev/null || true

  require_root
  require_systemd
  detect_os
  check_resources
  check_port
  wait_for_apt
  install_packages
  download_source
  backup_existing
  deploy_files
  setup_venv
  write_env_and_creds
  install_service
  health_check
  firewall_hint
  print_summary

  printf '%s\n' "[$(_ts)] ===== SvmProxmox install success =====" >>"$INSTALL_LOG" 2>/dev/null || true
  # Remove ERR trap noise on clean exit; keep tmp cleanup
  trap - ERR
  cleanup_tmp 2>/dev/null || true
}

main "$@"
