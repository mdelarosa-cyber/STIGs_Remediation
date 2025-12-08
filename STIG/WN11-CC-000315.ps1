<#
.SYNOPSIS
Remediates the STIG finding by disabling Windows Installer elevated privileges
through the AlwaysInstallElevated registry value.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer\AlwaysInstallElevated (REG_DWORD)

The value is set to 0 to ensure Windows Installer does not allow standard users
to install applications with elevated privileges. This corresponds to setting the
Group Policy:

  Computer Configuration >>
    Administrative Templates >>
      Windows Components >>
        Windows Installer >>
          "Always install with elevated privileges" = Disabled
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000315

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and set AlwaysInstallElevated to 0.

Example syntax:
PS C:\> .\Set-AlwaysInstallElevated.ps1
#>

# STIG remediation: AlwaysInstallElevated = 0

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Installer"

# Ensure the registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set AlwaysInstallElevated to 0 (Disabled)
New-ItemProperty -Path $regPath -Name "AlwaysInstallElevated" -Value 0 -PropertyType DWord -Force | Out-Null
