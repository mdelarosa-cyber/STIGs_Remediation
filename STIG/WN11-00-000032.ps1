<#
.SYNOPSIS
.SYNOPSIS
Remediates the BitLocker STIG requirement for minimum startup PIN length by
ensuring the "MinimumPIN" registry value is configured to 6 or greater.

.DESCRIPTION
This script checks for the existence of the BitLocker policy registry path:
HKLM\SOFTWARE\Policies\Microsoft\FVE
If the path does not exist, it is created. The script then sets the
"MinimumPIN" REG_DWORD value to 6, satisfying the DISA STIG requirement
for "Configure minimum PIN length for startup".

This corresponds to the Group Policy setting:
Computer Configuration >> Administrative Templates >> Windows Components >>
BitLocker Drive Encryption >> Operating System Drives >>
"Configure minimum PIN length for startup".
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-00-000032

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if missing
and set the MinimumPIN value to 6.
    Example syntax:
    PS C:\> .\Set-MinimumPIN.ps1
#>

# Simple STIG remediation for BitLocker Minimum PIN length

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\FVE"

# Ensure registry path exists
If (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set MinimumPIN to 6
Set-ItemProperty -Path $regPath -Name "MinimumPIN" -Value 6 -Type DWord
