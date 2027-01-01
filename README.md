# IT Support Home Lab

Welcome to my IT Support Home Lab documentation. This repository contains hands-on labs, troubleshooting procedures, PowerShell automation projects, and knowledge base articles documenting my experience with Windows Server, Active Directory, networking, security, Linux, and IT support tasks.

This project simulates a small business IT environment using virtual machines to practice system administration, troubleshoot common technical issues, and develop practical help desk skills.

## Lab Environment

| Component | Configuration |
|---|---|
| Virtualization | Oracle VirtualBox |
| Server Operating System | Windows Server 2025 |
| Client Operating System | Windows 11 Enterprise |
| Linux Operating System | Ubuntu Desktop LTS |
| Domain | lab.local |
| Domain Controller | DC01 |
| Ticket Management | Jira Service Management |

## Knowledge Base

| Article | Description |
|---|---|
| [Reset a Domain User Password](Reset-Password.md) | Step-by-step instructions for resetting a domain user's password using Active Directory Users and Computers. |
| [Group Policy Management](Group-Policy-Management.md) | Configure desktop wallpaper, password complexity, and Control Panel restrictions using Group Policy. |
| [File Share Permissions](File-Share-Permissions.md) | Create network shared folders and configure share and NTFS permissions using Active Directory security groups. |
| [PowerShell Cheat Sheet](PowerShell-Cheat-Sheet.md) | Basic PowerShell and Windows networking commands for IT troubleshooting. |
| [Printer Setup](Printer-Setup.md) | Instructions for configuring and connecting a shared network printer using Windows Server 2025. |
| [Security Basics](Security-Basics.md) | Windows Defender malware scans, Windows Firewall rules, and investigating failed login attempts using Event Viewer. |
| [Linux Basics](Linux-Basics.md) | Ubuntu Linux command-line fundamentals, file permissions, software installation, networking, and service management. |

## PowerShell Projects

| Project | Description |
|---|---|
| [Bulk Active Directory User Creation](PowerShell/README.md) | Automate the creation of multiple Active Directory user accounts using PowerShell, CSV files, and `New-ADUser`. |

## Skills Demonstrated

### Windows Server & Active Directory
- Windows Server administration
- Active Directory and user management
- Active Directory security groups
- Domain user onboarding and account management
- Password resets and account unlocking
- Group Policy configuration and troubleshooting
- DNS and DHCP administration

### Networking & Troubleshooting
- IP addressing and network configuration
- DNS resolution troubleshooting
- Network connectivity troubleshooting
- Windows networking commands (`ipconfig`, `ping`, `nslookup`, `tracert`)
- File sharing and folder permissions
- NTFS and share permission configuration
- Network printer configuration and troubleshooting

### PowerShell & Automation
- PowerShell scripting and automation
- Bulk Active Directory user creation using CSV files
- `New-ADUser` and Active Directory administration
- PowerShell commands for system administration and troubleshooting

### Security & System Administration
- Windows Defender and malware scanning
- Windows Defender Firewall configuration
- Windows Security event log analysis
- Failed login investigation (Event ID 4625)
- Windows account and permission management

### Help Desk & Linux Support
- Jira Service Management ticket creation and resolution
- Help desk troubleshooting documentation
- Remote support using Quick Assist and Remote Desktop
- Basic Ubuntu Linux administration
- Linux file and directory navigation
- Linux file permissions using `chmod`
- Linux package management using APT
- Linux network troubleshooting using `ip a`
- Linux service management using `systemctl`

## Ticket Management

Used Jira Service Management to simulate real-world help desk support scenarios.

Completed and documented 10 simulated tickets involving:
- Password resets and locked accounts
- Shared folder access issues
- Account and Group Policy problems
- Network connectivity issues
- Slow computer performance
- Software installation failures
- Printer connectivity problems
- Incorrect user permissions

## Tools & Technologies

- Oracle VirtualBox
- Windows Server 2025
- Windows 11 Enterprise
- Ubuntu Desktop LTS
- Active Directory Domain Services
- DNS and DHCP
- Group Policy Management
- PowerShell
- Jira Service Management
- Windows Defender
- Windows Firewall
- Event Viewer
- Quick Assist
- Remote Desktop
- Linux Terminal

## Project Goals

The goal of this home lab is to develop practical IT support and system administration skills through hands-on exercises, troubleshooting scenarios, and technical documentation.

This is an ongoing learning project as I continue expanding my knowledge of IT infrastructure, networking, operating systems, and technical support.
