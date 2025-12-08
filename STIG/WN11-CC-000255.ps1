<#
.SYNOPSIS
Remediates the STIG finding by requiring a hardware security device (TPM)
for Windows Hello for Business keys.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\PassportForWork\RequireSecurityDevice (REG_DWORD)

The value is set to 1 to enforce the Group Policy:

  Computer Configuration >>
    Administrative Templates >>
      Windows Components >>
        Windows Hello for Business >>
          "Use a hardware security device" = Enabled

Requiring a hardware security device ensures Windows Hello for Business keys
are stored in a Trusted Platform Module (TPM), reducing the risk of key theft
and reuse on other systems.
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000255

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and set RequireSecurityDevice to 1.

Example syntax:
PS C:\> .\Set-WHfBRequireSecurityDevice.ps1
#>

# STIG remediation: Ensure RequireSecurityDevice = 1

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\PassportForWork"

# Ensure registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set RequireSecurityDevice to 1 (REG_DWORD)
New-ItemProperty -Path $regPath -Name "RequireSecurityDevice" -Value 1 -PropertyType DWord -Force | Out-Null
