<#
.SYNOPSIS
Remediates the STIG finding by enabling the use of protected (non-exportable)
credentials for remote sessions through the AllowProtectedCreds registry value.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation\AllowProtectedCreds (REG_DWORD)

Setting the value to 1 enforces the Group Policy:

  Computer Configuration >>
    Administrative Templates >>
      System >>
        Credentials Delegation >>
          "Remote host allows delegation of non-exportable credentials" = Enabled

This protects credential material by ensuring that only non-exportable
credentials (used by Restricted Admin mode or Remote Credential Guard)
are delegated to remote hosts, reducing credential theft risk.
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000068 

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and set AllowProtectedCreds to 1.

Example syntax:
PS C:\> .\Set-AllowProtectedCreds.ps1
#>

# STIG remediation: Ensure AllowProtectedCreds = 1

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation"

# Ensure registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set AllowProtectedCreds to 1 (REG_DWORD)
New-ItemProperty -Path $regPath -Name "AllowProtectedCreds" -Value 1 -PropertyType DWord -Force | Out-Null
