<#
.SYNOPSIS
Remediates the STIG finding by disabling Microsoft consumer experiences through
the DisableWindowsConsumerFeatures registry value.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent\DisableWindowsConsumerFeatures (REG_DWORD)

The value is set to 1 to enforce the Group Policy:

  Computer Configuration >>
    Administrative Templates >>
      Windows Components >>
        Cloud Content >>
          "Turn off Microsoft consumer experiences" = Enabled

This prevents Windows from installing consumer applications and suggestions,
reducing the risk of unapproved or unmanaged software entering the environment.
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000197

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and set DisableWindowsConsumerFeatures to 1.

Example syntax:
PS C:\> .\Set-DisableConsumerFeatures.ps1
#>

# STIG remediation: Ensure DisableWindowsConsumerFeatures = 1

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent"

# Ensure registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set DisableWindowsConsumerFeatures to 1 (REG_DWORD)
New-ItemProperty -Path $regPath -Name "DisableWindowsConsumerFeatures" -Value 1 -PropertyType DWord -Force | Out-Null
