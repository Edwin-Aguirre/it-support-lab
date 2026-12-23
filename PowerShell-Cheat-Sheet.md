# PowerShell Cheat Sheet

A reference guide for basic PowerShell commands and Windows network troubleshooting.

## 1. PowerShell Commands

| Command | Description |
|---|---|
| `Get-Command` | Lists available PowerShell commands. |
| `Get-Command *process*` | Searches for commands containing "process". |
| `Get-Help Get-Process` | Displays help documentation for a command. |
| `Get-Help Get-Process -Examples` | Displays usage examples. |
| `Get-Help Get-Process -Online` | Opens online documentation. |
| `Get-Process` | Lists currently running processes. |
| `Get-Process chrome` | Displays Chrome processes. |
| `Get-Process \| Sort-Object CPU -Descending` | Sorts processes by CPU usage. |
| `Get-Process \| Sort-Object WorkingSet64 -Descending` | Sorts processes by memory usage. |
| `Get-Service` | Lists Windows services. |
| `Get-Service -Name Spooler` | Checks the Print Spooler service. |
| `Get-Service \| Where-Object Status -eq "Running"` | Lists running services. |
| `Get-Service \| Where-Object Status -eq "Stopped"` | Lists stopped services. |
| `Restart-Service -Name Spooler` | Restarts the Print Spooler service. |

## 2. Network Troubleshooting Commands

| Command | Description |
|---|---|
| `ipconfig` | Displays basic IP configuration. |
| `ipconfig /all` | Displays detailed network configuration. |
| `ipconfig /release` | Releases the current DHCP address. |
| `ipconfig /renew` | Requests a new DHCP address. |
| `ipconfig /flushdns` | Clears the local DNS cache. |
| `ping 192.168.50.10` | Tests connectivity to the domain controller. |
| `ping google.com` | Tests connectivity using a hostname. |
| `ping 8.8.8.8` | Tests connectivity using an IP address. |
| `nslookup google.com` | Looks up a hostname using DNS. |
| `nslookup lab.local` | Checks DNS resolution for the lab domain. |
| `nslookup DC01` | Looks up the domain controller. |
| `tracert google.com` | Displays the network route to a destination. |
| `tracert 8.8.8.8` | Traces the route to an IP address. |

## 3. Common IT Support Scenarios

| Issue | Commands to Use |
|---|---|
| Computer running slowly | `Get-Process` |
| High CPU usage | `Get-Process \| Sort-Object CPU -Descending` |
| High memory usage | `Get-Process \| Sort-Object WorkingSet64 -Descending` |
| Printer not responding | `Get-Service -Name Spooler` |
| Computer has no IP address | `ipconfig /all` |
| Computer cannot reach another device | `ping` |
| Website cannot be accessed by name | `nslookup` |
| Suspected DNS cache issue | `ipconfig /flushdns` |
| DHCP address issue | `ipconfig /release` and `ipconfig /renew` |
| Network route problem | `tracert` |

## Useful Notes

- PowerShell cmdlets generally follow a `Verb-Noun` naming convention.
- `Get-` commands retrieve information without modifying the system.
- The pipe operator (`|`) passes command output to another command.
- `Where-Object` filters command output.
- `Sort-Object` sorts command output.
- Some commands require administrator privileges.
- Always investigate before stopping or restarting Windows services.