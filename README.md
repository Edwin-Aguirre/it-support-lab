
# How to Reset a Domain User Password

## Purpose

This article explains how IT support technicians can
reset a domain user's password using Active Directory
Users and Computers (ADUC).

## When to Use This Procedure

Use this procedure when an employee has forgotten
their password or needs an administrator-assisted
password reset.

## Requirements

- Access to Active Directory Users and Computers.
- An administrator account with permission to reset
  domain user passwords.
- The correct username or employee account information.
- An approved support request.

## Procedure

### Step 1: Open Active Directory Users and Computers

1. Sign in to an authorized administrative workstation.
2. Press Windows + R.
3. Enter `dsa.msc`.
4. Press Enter.

Active Directory Users and Computers
<img width="1026" height="769" alt="Screenshot 2026-12-18 154020" src="https://github.com/user-attachments/assets/37e2f17d-9e83-401c-83cb-fa727a46d295" />



### Step 2: Locate the User Account

1. Expand the domain.
2. Navigate to the organizational unit containing
   the employee's account.
3. Locate and verify the correct user.

Locate the user account
<img width="1026" height="768" alt="Screenshot 2026-12-18 153355" src="https://github.com/user-attachments/assets/cc3127e1-c4d9-4f67-9908-a5c287fb192f" />

### Step 3: Reset the Password

1. Right-click the user's account.
2. Select Reset Password.
3. Enter the temporary password.
4. Confirm the temporary password.
5. Check "User must change password at next logon".
6. Select OK.

Reset password dialog
<img width="1026" height="769" alt="Screenshot 2026-12-18 154201" src="https://github.com/user-attachments/assets/cf6a6865-0d95-42d5-9d12-a2334f8c398b" />


### Step 4: Confirm the Password Reset

1. Verify that Active Directory confirms the reset.
2. Notify the user through an approved communication
   channel.
3. Provide the temporary password securely.

Password reset confirmation
<img width="1026" height="769" alt="Screenshot 2026-12-18 154352" src="https://github.com/user-attachments/assets/5df59187-4fe1-411e-bbd1-a3a4aada262e" />


## Verification

Confirm that:
- The correct user account was modified.
- The password reset completed successfully.
- The user is required to change their password
  at the next logon.

## Troubleshooting

**Unable to locate the user:**
- Verify the username.
- Check the correct organizational unit.

**Access denied:**
- Verify that your administrative account has
  permission to reset user passwords.

**Password does not meet requirements:**
- Check the organization's password policy.

## Security Notes

- Verify the user's identity according to company policy.
- Never ask users to disclose their current password.
- Never include passwords in tickets or documentation.
- Deliver temporary passwords through approved
  secure communication methods.

## Revision History

- Version 1.0 - Initial article created.
