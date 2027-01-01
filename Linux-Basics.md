# Linux Basics – Ubuntu Desktop

## Overview

Installed Ubuntu Desktop LTS in VirtualBox to practice Linux fundamentals and basic system administration.

## Virtual Machine Configuration

| Setting | Configuration |
|---|---|
| Operating System | Ubuntu Desktop LTS |
| RAM | 8 GB |
| CPUs | 4 |
| Storage | 30 GB |
| Virtualization | Oracle VirtualBox |

<img width="1274" height="885" alt="Screenshot 2026-12-31 150147" src="https://github.com/user-attachments/assets/e9c6754d-7c96-49db-a738-661c20885b02" />

## Commands Practiced

| Command | Purpose |
|---|---|
| `ls` | List files and directories |
| `cd` | Navigate directories |
| `grep` | Search for text |
| `chmod` | Modify file permissions |
| `apt` | Install and manage software |
| `ip a` | View network configuration |
| `systemctl` | Manage system services |

## Troubleshooting Exercises

### 1. File Permissions

- Created a test shell script.
- Identified that the script lacked execution permissions.
- Used `chmod +x` to resolve the issue.
- Verified that the script executed successfully.

<img width="1282" height="213" alt="Screenshot 2026-12-31 160701" src="https://github.com/user-attachments/assets/5d2c5044-e603-4ac8-aece-2b5a1bc50c63" />

### 2. Software Installation

- Used APT to install htop.
- Verified the installation.
- Launched htop to inspect system resources.

<img width="1282" height="802" alt="Screenshot 2026-12-31 160953" src="https://github.com/user-attachments/assets/65b1a075-0023-4b04-815e-bf67c341a3f5" />

### 3. Service Management

- Checked the SSH service status.
- Stopped and restarted the service.
- Enabled SSH to start automatically.
- Verified that the service was active.

<img width="1282" height="803" alt="Screenshot 2026-12-31 160912" src="https://github.com/user-attachments/assets/308dbe0e-5aca-48d5-9f20-f00c4822cd69" />

### Skills Practiced

- Linux command-line navigation
- File and directory management
- Linux file permissions
- Package management with APT
- Network configuration troubleshooting
- Linux service management
- Basic SSH administration
