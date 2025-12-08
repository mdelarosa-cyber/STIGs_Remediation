
<#
.SYNOPSIS
Remediates the STIG finding by ensuring Group Policy registry processing
is configured to reprocess even if GPOs have not changed.

.DESCRIPTION
This script configures the following registry value:

  HKLM\SOFTWARE\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}\NoGPOListChanges (REG_DWORD)

The value is set to 0 to match the behavior of enabling the Group Policy:

  Computer Configuration >>
    Administrative Templates >>
      System >>
        Group Policy >>
          "Configure registry policy processing" = Enabled
            with "Process even if the Group Policy objects have not changed" checked.

This ensures registry policy processing is re-applied even when no GPO changes
are detected, helping to revert unauthorized local changes.
.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa/
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000090

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
Run this script from an elevated PowerShell session (Run as Administrator).
No parameters are required. The script will create the registry path if it does
not exist and set NoGPOListChanges to 0.

Example syntax:
PS C:\> .\Set-GPRegistryPolicyProcessing.ps1
#>

# STIG remediation: Ensure NoGPOListChanges = 0

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}"

# Ensure the registry path exists
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set NoGPOListChanges to 0 (REG_DWORD)
New-ItemProperty -Path $regPath -Name "NoGPOListChanges" -Value 0 -PropertyType DWord -Force | Out-Null
