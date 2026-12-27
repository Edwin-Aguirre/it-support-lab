# How to Set Up a Shared Network Printer

## Objective

Configure a shared printer on Windows Server 2025 and connect a Windows 11 client to it through the network.

This lab demonstrates basic printer administration, printer sharing, client connectivity, and printer troubleshooting.

## Lab Environment

| Component | Configuration |
|---|---|
| Server | Windows Server 2025 (DC01) |
| Client | Windows 11 |
| Domain | lab.local |
| Server IP | 192.168.50.10 |
| Network | labnet (Internal Network) |
| Printer Name | LabPrinter |
| Share Name | LabPrinter |

## Part 1: Verify Network Connectivity

Before configuring the printer, verify that the server and client can communicate.

1. Start the DC01 and Windows 11 virtual machines.
2. Log into the Windows 11 client using a domain account.
3. Open Command Prompt.
4. Run the following command to check the client's IP configuration:

```cmd
ipconfig
```

5. Verify that the client received an IP address from the DHCP scope (192.168.50.100–150).
6. Test connectivity to the server:

```cmd
ping 192.168.50.10
```

**Expected Result:** The server responds to the ping requests.

**Screenshot 1: Network Connectivity**

_Insert a screenshot showing the Windows 11 client's `ipconfig` output and successful ping to DC01._

![Screenshot 1 - Network Connectivity](screenshots/printer-network-connectivity.png)

## Part 2: Install a Printer on Windows Server

1. Log into DC01.
2. Open **Server Manager**.
3. Select **Tools → Print Management**.
4. Expand **Print Servers**.
5. Expand the DC01 server.
6. Right-click **Printers** and select **Add Printer**.
7. In the Add Printer Wizard, select the appropriate installation method.

For a virtual printer exercise, you can use a compatible printer driver such as **Generic / Text Only** if Microsoft Print to PDF cannot be shared.

8. Select or create the appropriate printer port.
9. Select the printer manufacturer and driver.
10. Enter the printer name:

```text
LabPrinter
```

11. Continue through the wizard and complete the installation.

**Note:** Microsoft Print to PDF is a virtual printer and may not support normal network sharing. If it does not work with this exercise, use a compatible printer driver instead.

**Screenshot 2: Printer Installation**

_Insert a screenshot of Print Management showing LabPrinter listed under DC01 → Printers._

![Screenshot 2 - Installed Printer](screenshots/printer-installed.png)

## Part 3: Enable Printer Sharing

1. In Print Management, right-click LabPrinter.
2. Select **Properties**.
3. Open the **Sharing** tab.
4. Select **Share this printer**.
5. Enter the share name:

```text
LabPrinter
```

6. Click **Apply**, then **OK**.

The printer can now be accessed through the following network path:

```text
\\DC01\LabPrinter
```

This is a UNC (Universal Naming Convention) path used to access shared network resources.

**Screenshot 3: Printer Sharing Configuration**

_Insert a screenshot of the printer's Sharing tab showing Share this printer enabled and the share name LabPrinter._

![Screenshot 3 - Printer Sharing](screenshots/printer-sharing.png)

## Part 4: Connect the Windows 11 Client

1. Switch to the Windows 11 client.
2. Log in using a domain account.
3. Open File Explorer.
4. Enter the following path in the address bar:

```text
\\DC01
```

5. Press Enter.
6. Locate LabPrinter in the list of shared resources.
7. Double-click LabPrinter.
8. Allow Windows to install the printer connection and driver if prompted.

Alternatively, the shared printer can be added manually:

1. Open **Settings → Bluetooth & devices → Printers & scanners**.
2. Select **Add device**.
3. If the printer does not appear, select **Add manually**.
4. Choose **Select a shared printer by name**.
5. Enter:

```text
\\DC01\LabPrinter
```

6. Follow the prompts to finish installation.

**Screenshot 4: Connecting to the Shared Printer**

_Insert a screenshot of File Explorer showing the shared LabPrinter on DC01, or the Windows printer connection process._

![Screenshot 4 - Shared Printer](screenshots/printer-client-connection.png)

## Part 5: Verify the Printer Connection

1. On Windows 11, open **Settings → Bluetooth & devices → Printers & scanners**.
2. Verify that LabPrinter appears in the list.
3. Open the printer settings and check its status.
4. If supported by the printer and driver, print a test page.
5. Check the printer queue to verify that print jobs are being received.

**Expected Result:** The Windows 11 client successfully connects to the shared printer hosted on DC01.

**Screenshot 5: Client Printer Configuration**

_Insert a screenshot showing LabPrinter installed under Windows 11 Printers & scanners._

![Screenshot 5 - Client Printer](screenshots/printer-client-installed.png)

**Optional Screenshot 6: Successful Test Print**

_Insert a screenshot showing a successful test page or completed print job, if supported._

![Screenshot 6 - Test Print](screenshots/printer-test-page.png)

## Part 6: Printer Troubleshooting

The following table covers common printer problems and troubleshooting steps.

| Problem | Possible Cause | Troubleshooting |
|---|---|---|
| Printer not appearing | Sharing or network discovery issue | Verify printer sharing and network connectivity. |
| Cannot connect to DC01 | Network or DNS issue | Test connectivity using ping and verify DNS settings. |
| Access denied | Incorrect printer permissions | Check printer security permissions and domain credentials. |
| Driver unavailable | Missing or incompatible driver | Install a compatible printer driver. |
| Printer offline | Server or printer connection issue | Check printer status and server availability. |
| Print jobs stuck | Print Spooler issue | Restart the Print Spooler service. |

### Restarting the Print Spooler

The Print Spooler is a Windows service responsible for managing print jobs.

To restart it:

1. Press `Win + R`.
2. Enter `services.msc`.
3. Locate **Print Spooler**.
4. Right-click the service.
5. Select **Restart**.

Alternatively, use PowerShell:

```powershell
Get-Service Spooler
Restart-Service Spooler
```

Verify that the service is running:

```powershell
Get-Service Spooler
```

## Skills Practiced

- Windows Server printer administration.
- Network printer sharing.
- UNC paths and shared resources.
- Windows 11 printer configuration.
- Printer drivers and permissions.
- Print Spooler troubleshooting.
- Basic network connectivity troubleshooting.