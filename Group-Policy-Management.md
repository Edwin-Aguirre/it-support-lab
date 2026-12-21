# How to Configure and Manage Group Policy in Windows Server

## Purpose

This article explains how IT administrators can configure and apply Group Policy Objects (GPOs) in a Windows Server Active Directory environment.

The procedures cover configuring a desktop wallpaper, enforcing password complexity requirements, and restricting access to Control Panel and Windows Settings for specific users.

## When to Use This Procedure

Use these procedures when administrators need to centrally manage Windows user settings, enforce domain password requirements, or restrict access to certain Windows features.

## Requirements

- A Windows Server with Active Directory Domain Services (AD DS) installed.
- A Windows client joined to the Active Directory domain.
- Access to Group Policy Management.
- An administrator account with permission to create and manage GPOs.
- A domain user account for testing.
- A shared network folder for the desktop wallpaper image.

## Environment

| Component | Configuration |
|---|---|
| Domain | lab.local |
| Server | Windows Server |
| Client | Windows 11 |
| Directory Service | Active Directory |
| Management Tool | Group Policy Management |

## Procedure

### Part 1: Configure a Desktop Wallpaper GPO

#### Step 1: Create a Shared Wallpaper Folder

1. Sign in to the Windows Server.
2. Open File Explorer.
3. Navigate to the C: drive.
4. Create a folder named `Wallpapers`.
5. Place the desired wallpaper image inside the folder.
6. Right-click the folder and select Properties.
7. Open the Sharing tab.
8. Select Advanced Sharing.
9. Enable Share this folder and set the share name to `Wallpapers`.
10. Configure the appropriate share and NTFS permissions to allow domain users to read the image.

Wallpaper folder location:

`C:\Wallpapers\lab-wallpaper.jpg`

Network path:

`\\DC01\Wallpapers\lab-wallpaper.jpg`

#### Step 2: Create the Desktop Wallpaper GPO

1. Open Server Manager.
2. Select Tools and open Group Policy Management.
3. Expand the domain.
4. Right-click Group Policy Objects.
5. Select New.
6. Name the GPO `GPO - Desktop Wallpaper`.
7. Select OK.

#### Step 3: Configure the Wallpaper Policy

1. Right-click the newly created GPO.
2. Select Edit.
3. Navigate to:

`User Configuration > Policies > Administrative Templates > Desktop > Desktop`

4. Double-click Desktop Wallpaper.
5. Select Enabled.
6. Enter the shared network path to the wallpaper image.
7. Select the desired wallpaper style.
8. Select Apply and OK.

#### Step 4: Link the GPO to an Organizational Unit

1. Return to Group Policy Management.
2. Locate the `IT` organizational unit.
3. Right-click the OU.
4. Select Link an Existing GPO.
5. Select `GPO - Desktop Wallpaper`.
6. Select OK.

The policy will apply to users within the IT OU, provided they have permission to apply the GPO.

#### Step 5: Apply and Verify the Policy

1. Sign in to the Windows client using a domain user account located in the IT OU.
2. Open Command Prompt.
3. Run the following command:

`gpupdate /force`

4. Sign out and sign back in if necessary.
5. Verify that the desktop wallpaper has changed.

**Desktop Wallpaper Configuration**

<img width="1026" height="768" alt="image" src="https://github.com/user-attachments/assets/2de00c83-2817-46a9-ad39-8d7bbcfecd3c" />

**Applied Desktop Wallpaper on Client**

<img width="1023" height="771" alt="Screenshot 2026-12-20 154959" src="https://github.com/user-attachments/assets/6c8718c0-43f1-4af8-9d0d-25e74067c728" />

---

### Part 2: Configure a Password Complexity GPO

#### Step 1: Create the Password Complexity GPO

1. Open Group Policy Management.
2. Right-click Group Policy Objects.
3. Select New.
4. Name the GPO `GPO - Password Complexity`.
5. Select OK.

#### Step 2: Configure Password Requirements

1. Right-click `GPO - Password Complexity`.
2. Select Edit.
3. Navigate to:

`Computer Configuration > Policies > Windows Settings > Security Settings > Account Policies > Password Policy`

4. Configure the following settings:

| Policy | Configuration |
|---|---|
| Enforce password history | 5 passwords remembered |
| Maximum password age | 90 days |
| Minimum password age | 1 day |
| Minimum password length | 10 characters |
| Password must meet complexity requirements | Enabled |

5. Select Apply and OK after configuring each setting.

#### Step 3: Link the GPO to the Domain

1. Return to Group Policy Management.
2. Right-click the `lab.local` domain.
3. Select Link an Existing GPO.
4. Select `GPO - Password Complexity`.
5. Select OK.

Domain password policies should be configured at the domain level so they apply to domain accounts. Linking this policy to an ordinary user OU will not normally change the domain password requirements.

#### Step 4: Apply and Verify the Policy

1. Open Command Prompt on the Windows Server.
2. Run:

`gpupdate /force`

3. Run the following command to check the domain password settings:

`net accounts /domain`

4. Review the displayed password requirements.
5. Test the policy using a domain account by attempting to change its password to one that does not meet the configured requirements.

Windows should reject a password that does not satisfy the domain password policy.

**Password Policy Configuration**

<img width="1026" height="767" alt="Screenshot 2026-12-20 155442" src="https://github.com/user-attachments/assets/7b6026a3-c863-4af2-ac9f-276917a7c6a9" />

---

### Part 3: Configure a Block Control Panel GPO

#### Step 1: Create a Restricted Users OU

1. Open Server Manager.
2. Select Tools and open Active Directory Users and Computers.
3. Expand the `lab.local` domain.
4. Right-click the domain.
5. Select New > Organizational Unit.
6. Name the OU `Restricted-Users`.
7. Select OK.

#### Step 2: Move a Test User into the OU

1. Locate an existing test domain user.
2. Right-click the account.
3. Select Move.
4. Select the `Restricted-Users` OU.
5. Select OK.

#### Step 3: Create the Block Control Panel GPO

1. Open Group Policy Management.
2. Right-click Group Policy Objects.
3. Select New.
4. Name the GPO `GPO - Block Control Panel`.
5. Select OK.

#### Step 4: Configure the Restriction

1. Right-click `GPO - Block Control Panel`.
2. Select Edit.
3. Navigate to:

`User Configuration > Policies > Administrative Templates > Control Panel`

4. Locate Prohibit access to Control Panel and PC settings.
5. Double-click the policy.
6. Select Enabled.
7. Select Apply and OK.

#### Step 5: Link the GPO to the Restricted-Users OU

1. Return to Group Policy Management.
2. Locate the `Restricted-Users` OU.
3. Right-click the OU.
4. Select Link an Existing GPO.
5. Select `GPO - Block Control Panel`.
6. Select OK.

#### Step 6: Apply and Verify the Policy

1. Sign in to the Windows client using the domain user located in the Restricted-Users OU.
2. Open Command Prompt.
3. Run:

`gpupdate /force`

4. Sign out and sign back in.
5. Press Windows + R.
6. Enter `control` and press Enter.
7. Verify that access to Control Panel is blocked.
8. Attempt to open Windows Settings and verify that access is restricted.

**Block Control Panel GPO Configuration**

<img width="1026" height="765" alt="Screenshot 2026-12-20 155750" src="https://github.com/user-attachments/assets/b10cd78f-eb30-452c-ae41-fa95a8fe8d17" />


**Control Panel Restriction on Client**

<img width="1023" height="768" alt="Screenshot 2026-12-20 155845" src="https://github.com/user-attachments/assets/71733f25-d648-45c1-84c9-e14f91aaa2ef" />

---

## Verification

Use the following commands to verify Group Policy configuration and troubleshoot application issues.

| Command | Purpose |
|---|---|
| `gpupdate /force` | Forces Windows to refresh Group Policy settings. |
| `gpresult /r` | Displays applied and denied Group Policy Objects. |
| `gpresult /h C:\gpresult.html` | Generates a detailed HTML Group Policy report. |
| `net accounts /domain` | Displays domain password and account policy settings. |

Confirm that:

- The Desktop Wallpaper GPO appears under Applied Group Policy Objects for the appropriate user.
- The client displays the configured desktop wallpaper.
- The domain password complexity requirements are enforced.
- The Block Control Panel GPO appears for users in the Restricted-Users OU.
- Control Panel and Windows Settings are restricted for the designated users.

## Troubleshooting

**GPO does not appear in gpresult:**

- Verify that the GPO is linked to the correct domain or OU.
- Confirm that the user or computer account is located in the correct OU.
- Check the GPO's security filtering and permissions.
- Run `gpupdate /force` and sign out and back in if necessary.

**Desktop wallpaper does not appear:**

- Verify that the wallpaper image exists on the server.
- Confirm that the network share is accessible from the client.
- Check the share and NTFS permissions.
- Verify that the correct UNC path is configured in the GPO.

**Password complexity settings are not applied:**

- Verify that the GPO is linked at the domain level.
- Check whether another domain password policy is taking precedence.
- Run `net accounts /domain` to inspect the effective domain password settings.

**Control Panel is still accessible:**

- Verify that the user account is located in the Restricted-Users OU.
- Confirm that the GPO is linked and enabled.
- Run `gpupdate /force`.
- Sign out and back in to refresh user policies.

## Security Notes

- Only authorized administrators should create or modify Group Policy Objects.
- Apply restrictions to the appropriate organizational units.
- Avoid modifying the Default Domain Policy unnecessarily.
- Use appropriate permissions when sharing files across the network.
- Test new policies with designated test accounts before applying them broadly.
- Avoid including passwords, credentials, or sensitive domain information in documentation.

## Revision History

- Version 1.0 - Initial article created.
