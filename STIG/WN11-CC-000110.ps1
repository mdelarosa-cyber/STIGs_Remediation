<#
.SYNOPSIS
Remediates the STIG finding by disabling printing over HTTP via the
DisableHTTPPrinting registry value.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\DisableHTTPPrinting (REG_DWORD)

The value is set to 1 to match the Group Policy setting:

  Computer Configuration >>
    Administrative Templates >>
      System >>
        Internet Communication Management >>
          Internet Communication settings >>
            "Turn off printing over HTTP" = Enabled

This prevents the client from printing over HTTP, reducing the risk of
data exposure and uncontrolled communication with external printers.
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000110

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and set DisableHTTPPrinting to 1.

Example syntax:
PS C:\> .\Set-DisableHTTPPrinting.ps1
#>

# STIG remediation: Ensure DisableHTTPPrinting = 1

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Printers"

# Ensure the registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set DisableHTTPPrinting to 1 (REG_DWORD)
New-ItemProperty -Path $regPath -Name "DisableHTTPPrinting" -Value 1 -PropertyType DWord -Force | Out-Null
