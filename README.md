# OpenHiringChallenge-EY-DSCI-CyberSecurity

## 1. Project Overview
This repository documents my independent work for **Challenge 23 – Cyber Security Hackathon** as part of the **BIT Open Hiring Challenges** organized by Bannari Amman Institute of Technology.

## 2. Challenge Information
- **Challenge:** Challenge 23 – Cyber Security Hackathon
- **Organizer:** EY + DSCI
- **Domain:** Domain 3 – Emerging Technologies
- **Current Phase:** Week 1 (Days 1–5)

## 3. Challenge Objectives (Week 1)
- Complete a baseline assessment in computing fundamentals and digital safety.
- Verify approved local tools and document strict cybersecurity lab safety rules.
- Learn computer hardware, operating system architecture, and file-system basics.
- Practise safe command-line navigation, file management, and SHA-256 file integrity checks in PowerShell.
- Maintain a structured project log and record Week 1 baseline results.

## 4. Technologies and Tools Used
- **Operating System:** Windows (NTFS file system)
- **Shell / Scripting:** Windows PowerShell 5.1
- **Version Control:** Git 2.53.0 & GitHub
- **Editor:** Visual Studio Code

## 5. Repository Directory Structure
```text
OpenHiringChallenge-EY-DSCI-CyberSecurity/
├── .gitignore
├── README.md
└── Week-1/
    ├── README.md
    ├── Day-1/
    │   ├── computing_and_safety_baseline.md
    │   └── digital_safety_checklist.md
    ├── Day-2/
    │   ├── approved_tools_setup.md
    │   └── lab_safety_rules.md
    ├── Day-3/
    │   ├── hardware_and_os_basics.md
    │   └── system_inventory.ps1
    ├── Day-4/
    │   └── cli_file_navigation.ps1
    ├── Day-5/
    │   └── project_log.md
    └── evidence/
```

## 6. Implemented Week 1 Activities
- **Day 1:** Completed computing & digital safety baseline notes (`computing_and_safety_baseline.md`) and a practical `digital_safety_checklist.md`.
- **Day 2:** Documented approved tools (`approved_tools_setup.md`) and ethical lab safety rules (`lab_safety_rules.md`).
- **Day 3:** Documented hardware/OS/file-system concepts (`hardware_and_os_basics.md`) and created a read-only `system_inventory.ps1` script.
- **Day 4:** Implemented `cli_file_navigation.ps1` to practise PowerShell directory traversal, file operations, and SHA-256 hashing inside an isolated temporary sandbox.
- **Day 5:** Consolidated Week 1 progress, baseline results, and reflections in `project_log.md`.

## 7. Installation and Setup Instructions
1. Use Windows PowerShell 5.1+ (pre-installed on Windows) and Git.
2. Clone this repository:
   ```bash
   git clone https://github.com/srisatish-dev/OpenHiringChallenge-EY-DSCI-CyberSecurity.git
   cd OpenHiringChallenge-EY-DSCI-CyberSecurity
   ```

## 8. Execution Instructions
Run the safe, read-only/sandboxed PowerShell scripts from the repository root:
```powershell
powershell -ExecutionPolicy Bypass -File "Week-1/Day-3/system_inventory.ps1"
powershell -ExecutionPolicy Bypass -File "Week-1/Day-4/cli_file_navigation.ps1"
```

## 9. Baseline Assessment and Results
Both Week 1 PowerShell scripts execute cleanly, and all Day 1–Day 5 documentation is complete. Detailed baseline records and reflections are in [Week-1/Day-5/project_log.md](Week-1/Day-5/project_log.md).

## 10. Learning Outcomes
- Reinforced the CIA triad (Confidentiality, Integrity, Availability) and personal digital hygiene.
- Practised safe PowerShell CLI file navigation and cryptographic hash verification (`Get-FileHash`).
- Established strict ethical boundaries for cybersecurity lab exercises.

## 11. Supporting Evidence
Execution logs and terminal screenshots are stored under `Week-1/evidence/`.

## 12. Current Progress and Upcoming Activities
- **Week 1:** Completed and verified.
- **Week 2 (Upcoming):** IP addressing, DNS, ports, HTTP/HTTPS fundamentals, and network diagrams.
