# Social Engineering Attacks: Phishing, Pretexting and Baiting

**Task 5 – Research Report**
**Format:** Markdown | **Scope:** Attack types, real-world case studies, prevention and organisational controls

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Phishing](#2-phishing)
3. [Pretexting](#3-pretexting)
4. [Baiting](#4-baiting)
5. [Quid Pro Quo (Bonus)](#5-quid-pro-quo-bonus)
6. [Comparison Table](#6-comparison-table)
7. [Organisational Recommendations](#7-organisational-recommendations)
8. [Conclusion](#8-conclusion)
9. [References](#9-references)

---

## 1. Introduction

**Social engineering** is the use of psychological manipulation to trick people into disclosing confidential information, granting access, or performing actions that compromise security. 

Instead of exploiting a software flaw, the attacker exploits human traits such as trust, helpfulness, fear, curiosity and respect for authority. CISA describes these attacks as attempts to deceive people into revealing sensitive information or taking actions that benefit the attacker [4].

### Why it is one of the most effective attack vectors

- **People are cheaper to compromise than systems.** A convincing email or phone call costs far less than developing a zero-day exploit, and it bypasses firewalls, patching and encryption entirely.
- **It scales.** One phishing template can be sent to millions of people, and only a tiny success rate is needed to be profitable.
- **It is often the first step of larger attacks.** Stolen credentials, malware delivery and fraudulent payments frequently begin with a manipulated person.
- **Technical controls cannot fully fix it.** An authorised user who is tricked into acting looks like legitimate activity to most security tools.

### Statistics

According to the **2025 Verizon Data Breach Investigations Report (DBIR)**, which analysed over 22,000 incidents and roughly 12,000 confirmed breaches [1]:

| Finding | Figure |
|---|---|
| Breaches involving the human element (errors, social actions, misuse) | ~60% (down from 68% in the 2024 report) |
| Human-element breaches broken down: credential abuse / social actions | 32% / 23% |
| Share of social engineering incidents that were phishing | 57% |
| Share of social engineering incidents that were pretexting | 30% |
| Social engineering incidents involving MFA "prompt bombing" | 14% |

> **Note:** DBIR figures change each year. Check the most recent edition before reusing these numbers.

---

## 2. Phishing

### 2.1 Definition

Phishing is a fraudulent communication that impersonates a trusted entity (a bank, a colleague, a software vendor) to trick the recipient into clicking a malicious link, opening an infected attachment, or surrendering credentials or money.

### 2.2 How it works

1. **Reconnaissance:** the attacker chooses a target and, for targeted attacks, researches it via LinkedIn, company websites and leaked data.
2. **Lure creation:** a message is crafted that creates urgency or curiosity (invoice overdue, password expires, security alert).
3. **Delivery:** email, SMS, voice call or messaging apps.
4. **Exploitation:** the victim enters credentials on a fake login page, opens malware, or authorises a payment.
5. **Monetisation or pivot:** credentials are sold or used for lateral movement, ransomware, or fraud.

### 2.3 Types

| Type | Description | Example |
|---|---|---|
| **Bulk phishing** | Generic mass emails sent to a very large audience | Fake "your parcel is held" notice |
| **Spear phishing** | Targeted at a specific person or small group, using personal or company details | Email to a finance employee that references a real project and manager |
| **Whaling** | Spear phishing aimed at senior executives (the "big fish") | Fake legal subpoena sent to a CEO |
| **Vishing** (voice phishing) | Phone calls, often with spoofed caller ID, impersonating IT, banks or authorities | "This is your bank's fraud team. Read me the code we just texted you." |
| **Smishing** (SMS phishing) | Text messages with malicious links or requests | "Your account is locked, verify at [link]" |

Related variants include **business email compromise (BEC)**, where an attacker impersonates an executive or supplier to redirect payments, and **MFA prompt bombing**, where the attacker floods a victim with approval requests until they accept one.

### 2.4 Case Study: RSA SecurID Breach (2011)

**What happened:** In March 2011, security company RSA disclosed that attackers had breached its network and stolen information related to its SecurID two-factor authentication products [2].

**Attack method:**
- The attackers sent spear phishing emails to small groups of RSA employees. The emails carried an Excel spreadsheet titled "2011 Recruitment plan".
- At least one employee retrieved the message from their junk folder and opened the attachment.
- The spreadsheet contained an embedded Flash object that exploited a then-unknown (zero-day) vulnerability and installed a backdoor (a remote access tool known as Poison Ivy).
- From that foothold the attackers moved through the network, harvested credentials, and exfiltrated data [2].

**Impact:** The stolen data related to SecurID, which protected many government and corporate networks. RSA later offered to replace tokens for many customers, and the breach cost the company tens of millions of dollars in remediation. Defence contractor Lockheed Martin reported an attack in May 2011 that was widely linked in press coverage to the RSA compromise, although the extent of the connection has been debated.

**Lessons:** A single employee action on a believable, targeted email can undermine a security vendor. Technical defences (email filtering, patching) and human awareness both have to work.

### 2.5 Four Prevention Recommendations

1. **Verify before you act.** For any unexpected request involving money, credentials or sensitive data, confirm through a separate, known-good channel (call a number from the company directory, not the one in the message).
2. **Use phishing-resistant multi-factor authentication.** Hardware security keys or passkeys (FIDO2/WebAuthn) cannot be replayed on a fake site. Where push-based MFA is used, enable number matching and rate limiting to counter prompt bombing.
3. **Deploy technical email controls.** Enforce SPF, DKIM and DMARC, use secure email gateways with attachment sandboxing and link rewriting, and flag external senders clearly.
4. **Train and test regularly, and make reporting easy.** Run simulated phishing exercises and provide a one-click "Report phishing" button, rewarding reports rather than punishing mistakes.

---

## 3. Pretexting

### 3.1 Definition

Pretexting is the creation of a fabricated scenario (the *pretext*) in which the attacker adopts a believable identity or role to persuade a victim to hand over information or perform an action. Unlike phishing, which often relies on a rushed click, pretexting relies on a **plausible story and sustained interaction**. In the DBIR, pretexting is most commonly seen in BEC-style fraud [1].

### 3.2 How an attacker builds a false scenario

1. **Choose a persona:** IT help desk technician, auditor, new employee, vendor, executive's assistant, bank investigator or government official.
2. **Gather background intelligence:** names of managers, internal jargon, org charts, vendor relationships and recent events, gathered from social media, press releases and data leaks.
3. **Establish credibility:** quote real names and reference genuine events, and use spoofed numbers or look-alike email domains.
4. **Create a reason for the request:** a deadline, an audit, an outage or a confidential deal that explains why normal procedure should be skipped.
5. **Make small requests first:** start with harmless information (an employee ID, a system name) and escalate, using consistency and commitment.
6. **Close and disengage:** obtain the data or action, then vanish or maintain access for later.

### 3.3 Case Study: Hewlett-Packard Board Leak Investigation (2005–2006)

**What happened:** HP's chairwoman, Patricia Dunn, ordered an investigation into leaks of boardroom discussions to journalists. Investigators hired by HP obtained private phone records of board members, employees and several journalists. The technique used was pretexting: investigators **impersonated the account holders** when contacting telephone carriers to get call records.

**Consequences:**
- The scandal became public in September 2006. Dunn resigned as chair.
- California's Attorney General filed criminal charges against Dunn and others in October 2006. The charges against Dunn were later dismissed, and some others pleaded no contest or guilty to related offences.
- HP agreed to a settlement of $14.5 million with the State of California.
- Congress passed the **Telephone Records and Privacy Protection Act of 2006**, which made pretexting to obtain phone records a federal crime.

**Lessons:** Pretexting works even against large, established organisations (the phone carriers' identity verification was defeated by a spoken story). It also shows that the legal and reputational fallout can land on the organisation that commissions it.

**Modern parallel:** In 2013–2015 a Lithuanian man, Evaldas Rimasauskas, impersonated a genuine hardware supplier (Quanta Computer) with fake invoices and email accounts, and defrauded Google and Facebook of over $100 million in total. He was extradited and pleaded guilty in the US.

### 3.4 Three Prevention Measures

1. **Strict identity verification procedures.** Help desks, HR and finance should use call-back verification, challenge questions that are not publicly discoverable, and manager approval for password resets or payment changes.
2. **Separation of duties and out-of-band approval for payments.** Changes to bank details or high-value transfers must require two approvers and verification via a known phone number.
3. **Limit public exposure of information.** Train staff to be careful about what they post online (org charts, project names, travel plans) and minimise the data attackers can use to build a convincing story.

---

## 4. Baiting

### 4.1 Definition

Baiting lures victims with the promise of something attractive (free media, software, a prize, or a curious-looking device) to deliver malware or steal credentials. It exploits **curiosity and greed**.

### 4.2 Physical baiting

- **Infected USB drives** left in car parks, lobbies, conferences or mailed to targets, sometimes labelled "Payroll", "Confidential" or "Q4 layoffs" to trigger curiosity.
- **Malicious USB devices** (such as keystroke-injecting "BadUSB" devices) that pose as keyboards and type commands automatically.
- Branded gifts or devices mailed to a company that contain malicious hardware.

### 4.3 Digital baiting

- **Fake downloads:** cracked software, pirated films, fake "free" tools, or counterfeit installers of popular applications (frequently promoted through malicious search ads, known as malvertising).
- **Fake browser or app updates** that install malware.
- **Free offers and giveaways** that lead to credential-harvesting pages.
- **Malicious QR codes** placed on posters or sent in documents.

### 4.4 Case Study: Operation Buckshot Yankee (2008) and the "Dropped USB" Experiment

**Operation Buckshot Yankee.** In 2008, a USB flash drive infected with malware (later identified as *agent.btz*) was inserted into a US military laptop at a base in the Middle East. The malware spread onto classified and unclassified US military networks. Then-Deputy Secretary of Defense William Lynn described it as the most significant breach of US military computers, and it prompted the creation of US Cyber Command and a temporary ban on removable media across the Department of Defense [5]. (Public reporting describes the drive as having been "left", but the precise delivery method has not been fully documented in open sources, so treat the exact origin story with some caution.)

**Academic evidence for why baiting works.** Researchers at the University of Illinois dropped **297 USB drives** around the campus. About **98%** were picked up, and around **45%** of drives had a file opened. Many users said they were trying to find the owner [3].

**Lessons:** Even well-intentioned behaviour (returning a lost drive) can be an exploit path, and one infected removable device can compromise a highly secured environment.

### 4.5 Three Prevention Measures

1. **Control removable media technically.** Disable autorun, block or restrict USB mass storage via endpoint policy, and allow only approved, encrypted devices.
2. **Restrict software installation and downloads.** Use application allow-listing and managed software catalogues. Block known-malicious domains using DNS filtering and keep endpoint detection and response (EDR) active.
3. **Establish a "found device" policy.** Staff must never plug in unknown devices. They should hand them to IT/security, who will analyse them in an isolated sandbox.

---

## 5. Quid Pro Quo (Bonus)

### 5.1 Explanation

In a **quid pro quo** attack, the attacker offers a **service or benefit in exchange for information or access** ("something for something"). The victim feels they are receiving help or a reward, so they cooperate. It exploits **reciprocity** and the desire for assistance.

**Common examples:**
- **Fake IT support:** an attacker phones numerous employees pretending to be from the help desk until they reach someone who really has a problem, then "helps" by asking them to disable antivirus, install remote access software or share a password.
- **Fake tech support scams** aimed at consumers, where a pop-up or call offers to fix a "virus" in exchange for remote access and payment.
- **Survey or prize offers** that reward people for providing credentials or personal details.

### 5.2 Prevention

- Staff should only accept IT support through **official channels** (the ticketing system, internal chat), and should be taught that IT will never ask for a password.
- Require that any remote-access session be **initiated by the employee through the approved tool** and tied to an existing ticket.
- Block unapproved remote-access software and log its use.
- Encourage employees to hang up and call back using the internal directory whenever a "helpful" caller reaches out unprompted.

---

## 6. Comparison Table

| Attack Type | Primary Target | Psychological Lever Exploited | Best Countermeasure |
|---|---|---|---|
| **Phishing (bulk)** | General users / customers | Urgency, fear, curiosity | Email filtering plus user reporting culture and phishing-resistant MFA |
| **Spear phishing** | Specific employees | Trust, familiarity, authority | Out-of-band verification and targeted awareness training |
| **Whaling** | Executives, finance leaders | Authority, time pressure, secrecy | Dual-approval for payments, executive-specific training |
| **Vishing** | Help desk, finance, general staff | Authority, fear, helpfulness | Call-back verification, strict help desk identity checks |
| **Smishing** | Mobile users | Urgency, convenience | Do not click links in texts, use official apps, mobile threat defence |
| **Pretexting** | Help desk, HR, finance, telecom/bank staff | Trust, authority, consistency | Formal identity verification procedures and separation of duties |
| **Baiting** | Curious or opportunistic users | Curiosity, greed | Removable media controls, application allow-listing |
| **Quid pro quo** | Employees needing assistance | Reciprocity, desire for help | Official support channels only, employee-initiated remote sessions |

---

## 7. Organisational Recommendations

### 5-Point Employee Security Awareness Training Checklist

- [ ] **1. Onboarding and annual training on core threats.** Every employee completes training covering phishing, pretexting, baiting and quid pro quo with real examples (such as those in this report). Refresh at least annually, with short micro-learning sessions throughout the year.
- [ ] **2. Realistic phishing simulations with constructive feedback.** Run regular simulated phishing, vishing and smishing campaigns of varying difficulty. Provide immediate, non-punitive coaching to those who click, and track trends over time.
- [ ] **3. Clear verification and escalation procedures.** Document and teach "verify before you trust" steps: call-back verification, dual approval for payments and credential resets, and a defined list of things IT and finance will never ask for.
- [ ] **4. A simple, blame-free reporting channel.** Provide a one-click "report phishing" button and a hotline or chat channel for suspicious calls and found devices. Acknowledge every report quickly and celebrate good catches.
- [ ] **5. Role-based and ongoing measurement.** Give extra, tailored training to high-risk roles (executives, finance, HR, help desk, executive assistants). Measure click rates, report rates and time-to-report, and update the programme based on results and new threats (such as AI-generated lures and deepfake voice).

---

## 8. Conclusion

Social engineering persists because it targets the one component that cannot be patched: human psychology. Phishing dominates in volume, pretexting is the engine behind many high-value fraud cases, and baiting shows how curiosity can bypass even high-security networks. The case studies (RSA 2011, HP 2006, Operation Buckshot Yankee and the Illinois USB experiment) show that attackers succeed against sophisticated organisations too. Defence requires layered controls: technical safeguards (MFA, email authentication, device control), clear processes (verification and dual approval), and a security culture where employees feel empowered to question and report.

---

## 9. References

[1] Verizon. *2025 Data Breach Investigations Report (DBIR)*. April 2025. https://www.verizon.com/business/resources/reports/dbir/

[2] Rivner, U. (RSA). "Anatomy of an Attack." RSA Blog, April 1, 2011. (Describes the "2011 Recruitment plan" spear phishing email and Poison Ivy backdoor.) Also see RSA open letter to customers, March 17, 2011.

[3] Tischer, M., Durumeric, Z., Foster, S., et al. "Users Really Do Plug in USB Drives They Find." *IEEE Symposium on Security and Privacy*, 2016. https://ieeexplore.ieee.org/document/7546508

[4] Cybersecurity and Infrastructure Security Agency (CISA). "Avoiding Social Engineering and Phishing Attacks." https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks

[5] Lynn, W. J. III. "Defending a New Domain: The Pentagon's Cyberstrategy." *Foreign Affairs*, September/October 2010. https://www.foreignaffairs.com/articles/united-states/2010-09-01/defending-new-domain

[6] New York State Department of Financial Services. *Report on Investigation of Twitter's July 15, 2020 Cybersecurity Incident and the Ensuing Investigation* (October 2020). *(Suggested further reading on vishing: the 2020 Twitter breach, in which attackers phoned employees posing as internal IT.)*

[7] SANS Institute Reading Room. Papers on social engineering. https://www.sans.org/white-papers/

