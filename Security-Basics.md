# Security Basics

**Lab:** Windows 11 client VM and Windows Server 2025 domain controller
(`DC01`)\
**Purpose:** Practice basic Windows security checks, firewall
configuration, and investigation of failed logon events.

------------------------------------------------------------------------

## 1. Windows Defender Scan

**Objective:** Run a malware scan and review the result using Microsoft
Defender Antivirus.

### Steps performed

1.  Opened **Windows Security** from the Windows 11 Start menu.
2.  Selected **Virus & threat protection**.
3.  Reviewed the protection status, including real-time protection and
    security warnings.
4.  Started a **Quick scan** and waited for it to finish.
5.  Reviewed the scan result. If needed, opened **Protection history**
    to review detected or remediated items.

### Results

-   **Computer:** Windows 11 client VM
-   **Scan type:** Quick scan
-   **Scan result:** No current threats
-   **Threats detected:** None

<img width="1280" height="1305" alt="Screenshot 2026-12-29 153214" src="https://github.com/user-attachments/assets/97de3d8c-8ef5-4835-af36-386432b6c19e" />

------------------------------------------------------------------------

## 2. Windows Firewall Rule

**Objective:** Create and verify an inbound firewall rule for TCP port
8080.

### Rule configuration

  Setting      Value
  ------------ -----------------------------
  Rule name    `Lab - Allow TCP Port 8080`
  Rule type    Port
  Direction    Inbound
  Protocol     TCP
  Local port   8080
  Action       Allow the connection
  Profile      Domain

### Steps performed

1.  Opened **Windows Defender Firewall with Advanced Security** on the
    Windows 11 client VM.
2.  Selected **Inbound Rules**, then **New Rule**.
3.  Selected **Port**, chose **TCP**, and entered local port `8080`.
4.  Selected **Allow the connection**.
5.  Selected the **Domain** profile only.
6.  Named the rule `Lab - Allow TCP Port 8080` and added a description.
7.  Located the rule in Inbound Rules and checked that it was enabled.
8.  Disabled and re-enabled the rule to practice managing its state.

### Verification

The rule can also be checked in PowerShell:

``` powershell
Get-NetFirewallRule -DisplayName "Lab - Allow TCP Port 8080"
```

<img width="1280" height="1309" alt="Screenshot 2026-12-29 153634" src="https://github.com/user-attachments/assets/9a239cbc-8202-4b3f-a72f-860869b75083" />

------------------------------------------------------------------------

## 3. Failed Login Investigation in Event Viewer

**Objective:** Review Windows security auditing events and identify
information recorded about a failed logon.

### Steps performed

1.  Generated one intentional failed sign-in attempt using an incorrect
    password on the Windows 11 domain-joined client.
2.  Signed in with the correct password afterward.
3.  Opened **Event Viewer** on `DC01`.
4.  Navigated to **Windows Logs → Security**.
5.  Selected **Filter Current Log** and entered event ID `4625`.
6.  Opened a matching event, if one was present, and reviewed its
    details.

### Event information reviewed

  Account Name                        The account name associated with
                                      the failed attempt

  Account Domain                      The domain associated with the
                                      account

  Logon Type                          The type of logon that was
                                      attempted

  Failure Reason / Status             Why Windows rejected the logon

  Workstation Name                    The workstation associated with the
                                      attempt, when available

  Source Network Address              The source IP address, when
                                      available

  Time Created                        When the event was recorded
  -----------------------------------------------------------------------

**Event ID 4625** represents a failed logon. A single failure may simply
be a user mistyping a password. Repeated or unexpected failures may need
further investigation.

### Results

-   **Computer checked:** Windows 11 client VM
-   **Event ID searched:** 4625
-   **Matching event found:** Yes
-   **Account name shown:** alex.rivera@lab.local
-   **Failure reason / status:** Unknown user name or bad password.
-   **Logon type:** 2
-   **Source workstation / IP:** CLIENT01
-   **Notes:** This event is generated when a logon request fails. It is generated on the computer where access was attempted.

<img width="1280" height="1309" alt="Screenshot 2026-12-29 160100" src="https://github.com/user-attachments/assets/a831512b-fccb-4292-9d9f-4facce7611fa" />

------------------------------------------------------------------------

## 4. Key Takeaways

-   Microsoft Defender can scan a Windows computer for malware and
    provides Protection history for reviewing detections.
-   Windows Defender Firewall uses rules to control inbound and outbound
    network traffic.
-   Event Viewer Security logs can help technicians investigate failed
    logons and other account-security events.
-   Event ID 4625 records a failed logon, but the technician must
    inspect the event details and consider where authentication was
    processed.
-   Security logs and screenshots should be handled carefully because
    they can contain sensitive information.

------------------------------------------------------------------------
