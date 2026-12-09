#!/usr/bin/env bash
# ufw_configuration.sh - applies a basic UFW firewall policy.
# Usage: sudo ./ufw_configuration.sh
# Tested on Ubuntu 22.04/24.04 and Kali Linux.

set -euo pipefail

# --- 0. Must run as root 
if [[ $EUID -ne 0 ]]; then
    echo "[!] Please run as root: sudo $0" >&2
    exit 1
fi

# --- 1. Install UFW if missing 
if ! command -v ufw >/dev/null 2>&1; then
    echo "[*] UFW not found, installing..."
    apt-get update -y
    apt-get install -y ufw
else
    echo "[*] UFW already installed."
fi

# --- 2. Start from a clean slate 
echo "[*] Resetting any existing rules..."
ufw --force reset

# --- 3. Default policies 
# Deny everything inbound unless explicitly allowed; allow all outbound.
ufw default deny incoming
ufw default allow outgoing

# --- 4. Rules -----------
# Rule order matters: UFW evaluates top-down and the first match wins.

# (a) Block a specific IP range FIRST so it can never reach allowed services.
#     203.0.113.0/24 is a reserved documentation range (TEST-NET-3); replace it
#     with a range you actually want to block.
ufw insert 1 deny from 203.0.113.0/24 comment 'Block untrusted IP range'

# (b) Allow SSH (22/tcp) so remote administration keeps working.
#     Added BEFORE enabling the firewall to avoid locking yourself out.
ufw allow ssh comment 'Allow SSH'

# (c) Deny HTTP (80/tcp) - no unencrypted web traffic.
ufw deny http comment 'Deny HTTP'

# (d) Allow HTTPS (443/tcp) - encrypted web traffic only.
ufw allow https comment 'Allow HTTPS'

# (e) Deny Telnet (23/tcp) - legacy, plaintext, and a common attack target.
ufw deny 23/tcp comment 'Deny Telnet'

# --- 5. Logging 
ufw logging low

# --- 6. Enable firewall 
echo "[*] Enabling UFW..."
ufw --force enable

# --- 7. Show result 
echo
echo "[+] Firewall configured. Current status:"
ufw status verbose
echo
ufw status numbered