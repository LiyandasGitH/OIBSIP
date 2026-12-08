# Task 2 - Basic Firewall Configuration with UFW

## 1. What is a firewall?

A firewall is a network security control that sits between a machine (or network) and the traffic reaching it. It inspects each packet and decides whether to **allow**, **deny** or **reject** it, based on rules covering source/destination IP, port, and protocol. Its job is to reduce the attack surface: only the services you intend to expose are reachable, and everything else is blocked.

**UFW (Uncomplicated Firewall)** is a friendly front-end for `iptables`/`nftables` on Ubuntu and Debian-based systems (including Kali). It provides short commands such as `ufw allow ssh` instead of long `iptables` chains.

Key concepts:

- **Default policy** - what happens to traffic that matches no rule. Best practice: deny incoming, allow outgoing.
- **Rule order** - rules are evaluated top-down and the **first match wins**, so specific blocks must come before broad allows.
- **Deny vs. reject** - `deny` silently drops packets (the sender sees a timeout / "filtered"); `reject` sends back an error (the sender sees "connection refused").

## 2. Files

| File | Purpose |
|------|---------|
| `ufw_configuration.sh` | Installs UFW if needed and applies all rules in sequence |
| `README.md` | This document |
| `screenshots/ufw_status_verbose.png` | Screenshot of `sudo ufw status verbose` (you add this) |

## 3. Usage

```bash
chmod +x ufw_configuration.sh
sudo ./ufw_configuration.sh
sudo ufw status verbose
```

> **Warning:** if you run this over SSH, the script allows port 22 *before* enabling the firewall so you won't be locked out. If your SSH runs on a different port, change the SSH rule first.

Manual equivalents of the checklist steps:

```bash
sudo apt install ufw
sudo ufw allow ssh
sudo ufw deny http
sudo ufw allow https
sudo ufw deny from 203.0.113.0/24
sudo ufw enable
sudo ufw status verbose
```

## 4. Rules and why they were chosen

| # | Rule | What it does | Why |
|---|------|--------------|-----|
| - | `default deny incoming` | Drops all inbound traffic not explicitly allowed | "Default deny" is the foundation of firewall best practice; new services are never accidentally exposed |
| - | `default allow outgoing` | Lets the machine initiate connections (updates, DNS, browsing) | Keeps the system usable; outbound filtering is an advanced step |
| 1 | `deny from 203.0.113.0/24` | Blocks every packet from that IP range | Demonstrates source-based blocking for known-bad networks. Placed first so no later allow rule can override it. (This is a reserved documentation range; swap in a real one if needed.) |
| 2 | `allow ssh` (22/tcp) | Permits remote administration | Needed to manage the VM remotely; allowed before enabling to prevent lockout |
| 3 | `deny http` (80/tcp) | Blocks unencrypted web traffic | Required by the task; HTTP is plaintext and can be sniffed or tampered with. Also redundant with the default policy but makes the intent explicit and visible in the rule list |
| 4 | `allow https` (443/tcp) | Permits encrypted web traffic | If the host serves web content, only the secure channel is reachable |
| 5 | `deny 23/tcp` | Blocks Telnet | Legacy plaintext remote-login protocol, heavily targeted by scanners and botnets; SSH replaces it |
| - | `logging low` | Logs blocked packets to `/var/log/ufw.log` | Gives evidence for testing and later incident analysis |

## 5. Testing that denied traffic is blocked

**Method:** run a real listener on the denied port, then probe it from a second machine (another VM or the host) before and after the firewall is enabled. A listener is important: otherwise a closed port looks the same whether or not the firewall works.

On the **firewall VM** (replace `<VM_IP>` below with its address from `ip a`):

```bash
# Start throwaway web servers on ports 80 and 443 (443 is plain HTTP here, just to have something listening)
sudo python3 -m http.server 80 &
sudo python3 -m http.server 443 &
sudo ufw disable        # baseline test
```

On the **tester machine**:

```bash
nmap -Pn -p 22,23,80,443 <VM_IP>
curl -m 5 -I http://<VM_IP>:80
nc -zv -w 3 <VM_IP> 80
```

Baseline (UFW disabled): ports 80 and 443 show `open`, `curl` returns headers.

Then on the **firewall VM**: `sudo ufw enable` (or re-run the script) and repeat the probes.

Expected results with UFW enabled:

| Port | Expected `nmap` state | Expected behaviour |
|------|----------------------|--------------------|
| 22 | open | SSH connects (if sshd is running) |
| 23 | filtered | timeout |
| 80 | **filtered** | `curl` times out, `nc` fails; the Python server is still running, so the block is the firewall |
| 443 | open | `curl -k https://...` / `nc` connects |

"filtered" means packets are silently dropped, which is the behaviour of `deny`.

**Verifying via logs** on the firewall VM:

```bash
sudo tail -f /var/log/ufw.log      # or: sudo journalctl -k | grep UFW
```

Each blocked probe appears as `[UFW BLOCK] ... DPT=80`.

**Testing the IP-range rule:** from a host you control, you can temporarily block your tester's own IP (`sudo ufw insert 1 deny from <TESTER_IP>`), confirm all probes fail, then remove it with `sudo ufw delete deny from <TESTER_IP>`.

Record your actual outputs/screenshots here:

- [ ] Screenshot: `sudo ufw status verbose`
- [ ] Screenshot/output: `nmap` before and after enabling UFW
- [ ] Excerpt from `/var/log/ufw.log` showing `UFW BLOCK` on port 80

Clean up afterwards: `sudo pkill -f "http.server"`.

## 6. Expected `ufw status verbose` output (approximate)

```
Status: active
Logging: on (low)
Default: deny (incoming), allow (outgoing), disabled (routed)
New profiles: skip

To                         Action      From
--                         ------      ----
Anywhere                   DENY IN     203.0.113.0/24             # Block untrusted IP range
22/tcp                     ALLOW IN    Anywhere                   # Allow SSH
80/tcp                     DENY IN     Anywhere                   # Deny HTTP
443/tcp                    ALLOW IN    Anywhere                   # Allow HTTPS
23/tcp                     DENY IN     Anywhere                   # Deny Telnet
(plus matching IPv6 "(v6)" entries)
```

## 7. Best-practice notes

- Use **default deny** and open only what is needed (least privilege).
- Put specific deny rules before general allow rules.
- Consider `sudo ufw limit ssh` instead of `allow ssh` to rate-limit brute-force attempts (6+ connections in 30 s get blocked).
- Restrict SSH to trusted IPs where possible: `sudo ufw allow from <your_ip> to any port 22`.
- Review rules periodically with `sudo ufw status numbered` and remove unused ones.
- A host firewall complements, not replaces, patching, strong authentication and disabling unused services.

## 8. References

- Ubuntu community docs: https://help.ubuntu.com/community/UFW
- `man ufw`
- YouTube: "UFW firewall Ubuntu tutorial"
- Search: "Linux firewall rules best practices"