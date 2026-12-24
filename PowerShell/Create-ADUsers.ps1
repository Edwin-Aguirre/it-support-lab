# Bulk-create Active Directory users from users.csv
# Run on a domain-joined machine with the Active Directory PowerShell module
# and sufficient permissions to create users in the target OUs.

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory -ErrorAction Stop
}
catch {
    Write-Error "Could not load the Active Directory module. Install RSAT/AD DS tools or run this on DC01."
    return
}

# Locate users.csv in the same folder as this script.
$CsvPath = Join-Path -Path $PSScriptRoot -ChildPath "users.csv"

if (-not (Test-Path -Path $CsvPath)) {
    Write-Error "Could not find users.csv at: $CsvPath"
    return
}

$Users = Import-Csv -Path $CsvPath

if (-not $Users -or $Users.Count -eq 0) {
    Write-Error "The CSV file is empty or contains no user records."
    return
}

# Use one temporary password for this isolated lab exercise.
# Do not store real passwords in the CSV or commit them to GitHub.
$Password = Read-Host "Enter the temporary password for the new lab users" -AsSecureString

$CreatedCount = 0
$SkippedCount = 0
$FailedCount = 0

foreach ($User in $Users) {
    try {
        # Check whether this SamAccountName already exists.
        $ExistingUser = Get-ADUser -Identity $User.SamAccountName -ErrorAction SilentlyContinue

        if ($ExistingUser) {
            Write-Host "SKIPPED: $($User.SamAccountName) already exists." -ForegroundColor Yellow
            $SkippedCount++
            continue
        }

        # Confirm that the destination OU exists before attempting creation.
        Get-ADOrganizationalUnit -Identity $User.OU -ErrorAction Stop | Out-Null

        New-ADUser `
            -Name "$($User.GivenName) $($User.Surname)" `
            -GivenName $User.GivenName `
            -Surname $User.Surname `
            -SamAccountName $User.SamAccountName `
            -UserPrincipalName $User.UserPrincipalName `
            -Path $User.OU `
            -AccountPassword $Password `
            -Enabled $true `
            -ChangePasswordAtLogon $true `
            -ErrorAction Stop

        Write-Host "CREATED: $($User.SamAccountName)" -ForegroundColor Green
        $CreatedCount++
    }
    catch {
        Write-Host "FAILED: $($User.SamAccountName) - $($_.Exception.Message)" -ForegroundColor Red
        $FailedCount++
    }
}

Write-Host ""
Write-Host "===== SUMMARY ====="
Write-Host "Created: $CreatedCount"
Write-Host "Skipped (already existed): $SkippedCount"
Write-Host "Failed: $FailedCount"
