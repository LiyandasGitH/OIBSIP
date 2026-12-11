# Security Analyst Internship Project

> **Oasis Infobyte** · Security Analyst Internship Programme

![Status](https://img.shields.io/badge/status-in%20progress-blue)
![Internship](https://img.shields.io/badge/internship-Oasis%20Infobyte-4A90D9)
![Duration](https://img.shields.io/badge/duration-1%20month-lightgrey)

---

## Table of Contents

- [Overview](#overview)
- [Internship Details](#internship-details)
- [Objectives](#objectives)
- [Tasks](#tasks)
- [Tools & Technologies](#tools--technologies)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Deliverables](#deliverables)
- [Acknowledgements](#acknowledgements)
- [Author](#author)
- [Disclaimer](#disclaimer)

---

## Overview

This repository contains the work completed as part of my **Security Analyst Internship** with **Oasis Infobyte**. The internship is a one-month learning opportunity focused on orientation, building new skills, and deepening conceptual understanding through hands-on application.

Each task in this project is documented, reproducible, and aligned with the learning goals of the programme.

---

## Internship Details

| Field                  | Details                                      |
| ---------------------- | -------------------------------------------- |
| **Intern**             | Liyanda Tonisi                               |
| **Organisation**       | Oasis Infobyte                               |
| **Role**               | Security Analyst Intern                      |
| **Duration**           | 1 Month                                      |
| **Offer Letter Date**  | 05 November 2026                             |
| **Reference Number**   | OIB/N2/IP4987                                |
| **Website**            | [www.oasisinfobyte.com](https://www.oasisinfobyte.com) |
| **Contact**            | contact@oasisinfobyte.in                     |

---

## Objectives

- Apply cybersecurity concepts through practical, hands-on work.
- Develop professional skills in security analysis and assessment.
- Document findings clearly, accurately, and professionally.
- Complete all assigned work to the best of my ability, within lawful and reasonable direction.

---

## Tasks

The following tasks will be accomplished during the internship. Progress is tracked below.

- [ ] **Task 1: [Basic Network Scanning with Nmap]**
  Objective: Use Nmap to discover live hosts, open ports, running services, and version information on a target machine or lab network (e.g., a local VM or an authorized test host).
  Expected outcome: A documented scan report (host discovery, port/service enumeration, OS detection) with screenshots or output logs, plus a short analysis of which exposed services could pose security risks.

- [ ] **Task 2: [Basic Firewall Configuration with UFW]**
  Objective: Install, enable, and configure Uncomplicated Firewall (UFW) on a Linux system, setting default policies and creating rules to allow or deny specific ports and services (e.g., allow SSH, block HTTP).
  Expected outcome: A working firewall with documented rules, verified by re-scanning the system with Nmap or testing connections before and after the rules are applied.

- **Task 3: [SQL Injection on DVWA (Low Security)]**
  Objective: Set up the Damn Vulnerable Web Application (DVWA) in an isolated lab environment at the Low security level, and practice identifying and exploiting SQL injection vulnerabilities to understand how they work.
  Expected outcome: A write-up showing the payloads used, the data exposed (such as user records), and an explanation of the root cause (unsanitized input), along with recommended mitigations like parameterized queries and input validation.

- [ ] **Task 4: [Research Report: Common Network Security Threats]**
  Objective: Research and summarize prevalent network security threats such as phishing, malware, DDoS attacks, man-in-the-middle attacks, and password attacks.
  Expected outcome: A structured report covering how each threat works, real-world examples, potential impact, and practical countermeasures, supported by credible references.


---

## Tools & Technologies

| Category              | Tools                         |
| --------------------- | ----------------------------- |
| Languages             | [e.g. Python, Bash]           |
| Security Tools        | [e.g. Nmap, Wireshark]        |
| Operating Systems     | [e.g. Kali Linux, Windows]    |
| Documentation         | Markdown, Git, GitHub         |

---

## Project Structure

```
.
├── README.md
├── task-1/
│   ├── README.md
│   └── ...
├── task-2/
│   ├── README.md
│   └── ...
├── task-3/
├── task-4/
└── reports/
```

---

## Getting Started

### Prerequisites

- **Virtualization software:** VirtualBox or VMware to run an isolated lab
- **Operating system:** Kali Linux or Ubuntu (20.04+) VM, with network mode set to Host-Only or NAT Network so testing stays contained
- **Nmap** (Task 1): network scanning
- **UFW** (Task 2): firewall management (preinstalled on Ubuntu)
- **DVWA stack** (Task 3): Apache2, MariaDB/MySQL, PHP, and Git
- **Web browser** (Task 3): Firefox or Chromium
- **Documentation tools** (Task 4): a markdown or word editor, a screenshot tool, and access to credible sources (e.g., NIST, OWASP, CISA)
- **Basic knowledge:** Linux command line, TCP/IP fundamentals, and HTTP basics
- **Authorization:** Scan and test only systems you own or have written permission to test


### Installation

```bash
# Clone the repository
git clone https://github.com/<your-username>/<repository-name>.git

# Navigate into the project directory
cd <repository-name>
```

### Usage

Each task folder contains its own documentation with instructions for running or reproducing the work.

---

## Deliverables

- Source code and scripts for each task
- Written reports and findings
- Supporting documentation and screenshots
- Final internship summary

---

## Acknowledgements

Sincere thanks to **Oasis Infobyte** and the Program Coordinator for the opportunity to take part in this internship and for the guidance provided throughout the programme.

---

## Author

**Liyanda Tonisi**
Security Analyst Intern, Oasis Infobyte

- GitHub: [@LiyandasGitH](https://github.com/LiyandasGitH)
- LinkedIn: [Liyanda Tonisi](https://linkedin.com/in/liyanda-tonisi-926862291)

---

## Disclaimer

This project was produced for educational purposes as part of an internship programme. All security testing was, and must be, performed only in authorised, lawful environments. The author accepts no responsibility for misuse of the information or tools contained in this repository.