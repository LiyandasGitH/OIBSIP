# Task 1 · Basic Network Scanning with Nmap

## Overview
This project documents a basic network scan of a **local virtual machine that I own**, using Nmap to identify open ports, running services, and the operating system, followed by a security analysis of each finding.

## What is Nmap?
Nmap ("Network Mapper") is a free, open-source tool for network discovery and security auditing. It sends specially crafted packets to a target and analyses the responses to determine:

- which hosts are up
- which ports are open, closed, or filtered
- what services and versions are listening on those ports
- which operating system the host is likely running

## Why Network Scanning Matters
- **Visibility:** you can't protect services you don't know are running.
- **Attack surface reduction:** every open port is a potential entry point. Finding unneeded ones lets you close them.
- **Vulnerability management:** version detection reveals outdated software that may have known CVEs.
- **Compliance and auditing:** regular scans verify that firewall rules and configurations match policy.
- **Attacker's-eye view:** attackers scan first. Defenders should see what they see.

## Ethical Use Guidelines
- Only scan systems **you own** or have **explicit written permission** to scan.
- Unauthorised scanning may violate laws (e.g. the Computer Fraud and Abuse Act in the US, the Computer Misuse Act in the UK, and equivalent laws elsewhere, including South Africa's Cybercrimes Act).
- Use an isolated lab (a local VM on a host-only or NAT network) for practice.
- Never scan production, school, workplace, ISP, or third-party systems without authorisation.
- Scan responsibly: avoid aggressive timing options that could disrupt services.
- Report any vulnerabilities you discover responsibly.

**This project scanned only my own VM on a private virtual network.**

## Lab Setup
| Item | Value |
|------|-------|
| Scanner | Kali Linux VM (Nmap pre-installed) or host machine |
| Target | `<Ubuntu/Metasploitable/other VM>` |
| Target IP | `<fill in, e.g. 192.168.56.101>` |
| Network mode | Host-only / NAT Network (isolated) |
| Date of scan | `<fill in>` |

Find the target IP by running `ip a` (Linux) or `ipconfig` (Windows) inside the target VM.

## Installing Nmap

### Kali Linux
Nmap is pre-installed. Verify with:
```bash
nmap --version
```

### Ubuntu / Debian
```bash
sudo apt update
sudo apt install nmap -y
nmap --version
```

### Fedora / RHEL
```bash
sudo dnf install nmap -y
```

### macOS (Homebrew)
```bash
brew install nmap
```

### Windows
1. Download the installer from https://nmap.org/download.html
2. Run the `.exe` installer (it also installs Npcap, which is required).
3. Open PowerShell and run `nmap --version`.

### Setting up the VM
1. Install VirtualBox: https://www.virtualbox.org
2. Download the Kali VirtualBox image from https://www.kali.org/get-kali/
3. Import it (File → Import Appliance), then start it.
4. Set the network adapter to Host-only or NAT Network so the lab stays isolated.

## Commands Run
```bash
nmap <target-ip>          # 1. Basic scan (top 1000 TCP ports)
nmap -sV <target-ip>      # 2. Service/version detection
sudo nmap -O <target-ip>  # 3. OS detection (needs root)
```

| Flag | Meaning |
|------|---------|
| *(none)* | Default scan of the 1000 most common TCP ports |
| `-sV` | Probe open ports to determine service name and version |
| `-O` | Attempt OS fingerprinting via TCP/IP stack behaviour |


## Findings
Full results and per-port security analysis will be in [`nmap_scan_results.txt`](nmap_scan_results.txt).

## Repository Structure
```
├── README.md
```

## References
- Nmap documentation: https://nmap.org/docs.html
- Nmap reference guide: https://nmap.org/book/man.html
- Kali Linux: https://www.kali.org/get-kali/