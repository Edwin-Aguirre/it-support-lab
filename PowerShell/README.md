# Bulk Active Directory User Creation

## Overview

This lab demonstrates how to create multiple Active Directory user accounts with PowerShell. The script imports employee information from a CSV file and creates accounts with `New-ADUser`.

The script also checks whether a username already exists, so running it again will skip existing accounts instead of trying to create duplicates.

## Files

- `Create-ADUsers.ps1` — imports the CSV and creates the Active Directory accounts.
- `users.csv` — sample employee information for five lab users.

## Requirements

- Windows Server 2025 domain controller or a domain-joined Windows computer.
- Active Directory Domain Services.
- Active Directory PowerShell module.
- Permission to create users in the target OUs.
- The `IT`, `Sales`, and `HR` OUs directly under `lab.local`.

## Run the script

1. Put both files in the same folder on `DC01`, for example `C:\ADUserCreation`.
2. Open PowerShell with an account that has permission to create users.
3. Change to the folder:

   ```powershell
   cd C:\ADUserCreation
   ```

4. Run the script:

   ```powershell
   .\Create-ADUsers.ps1
   ```

5. Enter a temporary password when prompted.

The script enables each new account and requires the user to change the password at their next logon. For this isolated lab, all five users share the same initial password. Do not use this approach for real employee accounts.

## Verify the accounts

Run:

```powershell
$Usernames = @(
    "alex.johnson",
    "sarah.smith",
    "michael.brown",
    "emily.davis",
    "daniel.wilson"
)

foreach ($Username in $Usernames) {
    Get-ADUser -Identity $Username -Properties Enabled |
        Select-Object Name, SamAccountName, Enabled, DistinguishedName
}
```

You should see five accounts, each enabled and located in the intended OU.

## Skills practiced

- PowerShell variables and `foreach` loops
- Importing CSV data with `Import-Csv`
- Creating accounts with `New-ADUser`
- Checking existing accounts with `Get-ADUser`
- Validating OUs and handling errors with `try`/`catch`
- Verifying account creation

## Lab evidence

Consider adding screenshots showing:

1. The five rows in `users.csv`.
2. The PowerShell output showing accounts created or skipped.
3. The verification output showing the five accounts and their OUs.
