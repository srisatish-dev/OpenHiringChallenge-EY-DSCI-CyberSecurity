# Day 3: Computer Hardware, Operating System, and File Basics

## 1. Hardware Components
- **CPU (Central Processing Unit):** Executes instructions; enforces privilege rings (Kernel Mode vs. User Mode) for process isolation.
- **RAM (Random Access Memory):** Volatile working memory for active processes; OS virtual memory isolates each process's address space.
- **Storage (SSD/HDD):** Persistent block storage formatted with a file system (e.g., NTFS on Windows, ext4 on Linux).
- **NIC (Network Interface Card):** Hardware interface for network communication, identified by a MAC address.

## 2. Operating System Fundamentals
- **Kernel vs. User Space:** The OS kernel manages hardware, memory, and scheduling; user applications request resources via system calls.
- **Processes & Services:** Running instances of programs, each with a Process ID (PID) and security token.

## 3. File System Basics (NTFS)
- **Hierarchical Paths:** Drive root (`C:\` or `D:\`), directories, and files.
- **Metadata & Permissions:** File attributes (Read-only, Hidden), timestamps (`CreationTime`, `LastWriteTime`), and Access Control Lists (ACLs).
- **Integrity:** Cryptographic hashes (`SHA-256`) detect even a 1-bit change in a file.
