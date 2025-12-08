<#
.SYNOPSIS
Remediates the STIG finding by enabling secure RPC communication for Remote
Desktop Services through the fEncryptRPCTraffic registry value.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\fEncryptRPCTraffic (REG_DWORD)

The value is set to 1 to enforce the Group Policy requirement:

  Computer Configuration >>
    Administrative Templates >>
      Windows Components >>
        Remote Desktop Services >>
          Remote Desktop Session Host >>
            Security >>
              "Require secure RPC communication" = Enabled

Enabling this setting protects against man-in-the-middle and data disclosure
attacks by ensuring RPC traffic between RDS clients and servers is encrypted.
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000285
.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and will set fEncryptRPCTraffic to 1.

Example syntax:
PS C:\> .\Set-SecureRPC.ps1
#>

# STIG remediation: Ensure fEncryptRPCTraffic = 1

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services"

# Ensure registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set fEncryptRPCTraffic to 1 (REG_DWORD)
New-ItemProperty -Path $regPath -Name "fEncryptRPCTraffic" -Value 1 -PropertyType DWord -Force | Out-Null
