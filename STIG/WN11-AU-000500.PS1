<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-06
    Last Modified   : 2025-12-06
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN10-AU-000500).ps1 
#>
# ==========================================
# Set Application Event Log MaxSize via Policy
# ==========================================

# Registry path
$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"

# Create the key if it doesn't exist
if (-not (Test-Path -Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set MaxSize DWORD
# 0x00032768 (hex) = 207,872 bytes (~203 KB)
Set-ItemProperty -Path $regPath -Name "MaxSize" -Value 0x00032768 -Type DWord

Write-Host "Registry updated successfully at $regPath (MaxSize = 0x00032768)" 
