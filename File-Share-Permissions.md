# How to Configure File Shares and Permissions

## Overview

This guide covers how to create a shared folder on Windows Server 2025 and configure access using Active Directory security groups.

Share permissions and NTFS permissions are used together to control which users can access shared files and what actions they can perform.

**Lab Environment:**
- **Server:** Windows Server 2025 (DC01)
- **Client:** Windows 11 Enterprise
- **Domain:** lab.local
- **Tools:** Active Directory Users and Computers, File Explorer

**Objective:** Create a shared folder that allows Sales department users to access files while preventing HR department users from accessing them.

## 1. Create Security Groups in Active Directory

Before configuring folder permissions, create security groups to manage access.

1. Log in to the domain controller (DC01).
2. Open **Server Manager**.
3. Select **Tools → Active Directory Users and Computers**.
4. Navigate to the Sales OU.
5. Right-click the OU and select **New → Group**.
6. Create a group with the following settings:
   - Group name: `Sales_Folder_Access`
   - Group scope: Global
   - Group type: Security
7. Repeat these steps in the HR OU and create `HR_Folder_Access`.

### Add Users to the Security Groups

1. Open the Sales OU and double-click `Sales_Folder_Access`.
2. Select the **Members** tab.
3. Click **Add** and enter the username of a Sales department user.
4. Click **Check Names**, then **OK**.
5. Repeat these steps for `HR_Folder_Access`, adding an HR department user.

**Active Directory Security Groups**

<img width="1026" height="769" alt="Screenshot 2026-12-21 160702" src="https://github.com/user-attachments/assets/66f950b3-1881-47e6-ba6d-711642c4e4ed" />

## 2. Create the Shared Folder

1. Log in to DC01.
2. Open File Explorer and navigate to the C: drive.
3. Create a folder named `CompanyShares`.
4. Open the folder and create another folder named `Sales`.
5. Inside the Sales folder, create a text document named `Sales-Confidential.txt`.

The folder structure should look like this:

```text
C:\
└── CompanyShares
    └── Sales
        └── Sales-Confidential.txt
```

**Shared Folder Structure**

<img width="1026" height="769" alt="Screenshot 2026-12-21 160823" src="https://github.com/user-attachments/assets/d91f3eae-d181-41f0-83d8-038d9ed4c2f2" />

## 3. Configure Share Permissions

Share permissions control access when users connect to a folder over the network.

1. Right-click the `Sales` folder and select **Properties**.
2. Open the **Sharing** tab.
3. Click **Advanced Sharing**.
4. Check **Share this folder**.
5. Set the share name to `Sales`.
6. Click **Permissions**.
7. Remove the `Everyone` entry if present.
8. Click **Add** and enter `Sales_Folder_Access`.
9. Click **Check Names**, then **OK**.
10. Select `Sales_Folder_Access` and configure the following:
    - Allow: Read
    - Allow: Change
    - Full Control: Leave unchecked
11. Click **Apply**, then **OK**.

Only members of the Sales security group should receive access through these share permissions.

**Advanced Sharing Permissions**

<img width="1026" height="768" alt="Screenshot 2026-12-21 160949" src="https://github.com/user-attachments/assets/777bb127-dcbd-4f77-8a9d-433df7016f99" />

## 4. Configure NTFS Permissions

NTFS permissions control access to files and folders on the server, including local access and network access.

1. Right-click the `Sales` folder and select **Properties**.
2. Open the **Security** tab.
3. Click **Edit**.
4. Click **Add**.
5. Enter `Sales_Folder_Access`.
6. Click **Check Names**, then **OK**.
7. Select the group and allow the following permissions:
   - Read & execute
   - List folder contents
   - Read
   - Write
8. Click **Apply**, then **OK**.

Keep the existing SYSTEM and Administrators entries, as these are important for normal Windows operation and server administration.

Do not add an explicit Deny entry for the HR group. The HR group simply does not receive permission to access the folder.

**NTFS Security Permissions**

<img width="1026" height="768" alt="Screenshot 2026-12-21 161127" src="https://github.com/user-attachments/assets/7fd45718-32e5-49d0-b929-f72039c1f545" />

## 5. Access the Shared Folder from Windows 11

After configuring the permissions, test the shared folder from the Windows 11 client.

### Find the Server IP Address

1. On DC01, open Command Prompt.
2. Run the following command:

```cmd
ipconfig
```

3. Identify the IP address assigned to the labnet network adapter.

The server's expected labnet IP address is `192.168.50.10`.

### Connect Using the Sales Account

1. Log in to the Windows 11 VM.
2. Open File Explorer.
3. Enter the following network path in the address bar:

```text
\\192.168.50.10\Sales
```

4. If prompted, enter the Sales domain account credentials.
5. Open `Sales-Confidential.txt` to verify that the file is accessible.
6. Create a new text document to confirm that write access is working.

**Expected Result:** The Sales user can open the shared folder, read the existing document, and create new files.

**Successful Sales User Access**

<img width="1023" height="763" alt="Screenshot 2026-12-21 161558" src="https://github.com/user-attachments/assets/3acca3ca-c5f2-49dd-9c82-54b24665930a" />

### Test Using the HR Account

1. Sign out of Windows 11.
2. Sign in using the HR domain account.
3. Open File Explorer.
4. Enter the same network path:

```text
\\192.168.50.10\Sales
```

5. Attempt to access the shared folder.

If Windows reuses the previous user's network credentials, disconnect existing network connections first:

```cmd
net use * /delete
```

Then reconnect using the HR account.

**Expected Result:** The HR user receives an Access Denied message because the account does not have permission to access the shared folder.

**Access Denied for HR User**

<img width="1023" height="770" alt="Screenshot 2026-12-21 161352" src="https://github.com/user-attachments/assets/befcf3ce-b440-4d3c-beba-44c527c1d0d5" />

## 6. Share Permissions vs. NTFS Permissions

Windows uses both share permissions and NTFS permissions to control access to shared folders.

| Share Permissions | NTFS Permissions |
|---|---|
| Control access over the network. | Control local and network access. |
| Configured through the Sharing tab. | Configured through the Security tab. |
| Include Read, Change, and Full Control. | Include Read, Write, Modify, and Full Control. |
| Apply when accessing a folder through a network share. | Apply to the folder and its contents. |

When accessing a folder over the network, Windows evaluates both permission sets. The effective access is determined by the most restrictive combination.

**Example:**

- Share permission: Read
- NTFS permission: Modify
- Effective network permission: Read

Even though NTFS allows the user to modify files, the share permission only allows reading.

## 7. Verification

The following results confirm that the file-sharing configuration is working correctly:

- Sales security group created in Active Directory.
- HR security group created in Active Directory.
- Sales user successfully accessed the shared folder.
- Sales user successfully created a test document.
- HR user was denied access to the shared folder.
- Share and NTFS permissions were configured successfully.

## Conclusion

Successfully created a network shared folder on Windows Server 2025 and configured access using Active Directory security groups.

Configured both share permissions and NTFS permissions to restrict access to the Sales department while preventing unauthorized access from the HR department.

Tested the configuration using two different domain accounts from a Windows 11 client to verify that the permissions were working as intended.
