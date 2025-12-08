<#
.SYNOPSIS
    Remediates BitLocker "Require additional authentication at startup" STIG settings.
- HKLM\SOFTWARE\Policies\Microsoft\FVE\UseAdvancedStartup  = 1
- HKLM\SOFTWARE\Policies\Microsoft\FVE\UseTPMPIN           = 1 (or 2 with -UseNetworkUnlock)
- HKLM\SOFTWARE\Policies\Microsoft\FVE\UseTPMKeyPIN        = 1 (or 2 with -UseNetworkUnlock)

.NOTES
    Author          : Marcos De La Rosa
    LinkedIn        : linkedin.com/in/marcos-de-la-rosa
    GitHub          : github.com/mdelarosa-cyber
    Date Created    : 2025-12-08
    Last Modified   : 2025-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-00-000031

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(Set-BitLockerStartupPolicy.ps1)
#>
<#
.SYNOPSIS
Remediates BitLocker "Require additional authentication at startup" STIG settings.

- HKLM\SOFTWARE\Policies\Microsoft\FVE\UseAdvancedStartup  = 1
- HKLM\SOFTWARE\Policies\Microsoft\FVE\UseTPMPIN           = 1 (or 2 with -UseNetworkUnlock)
- HKLM\SOFTWARE\Policies\Microsoft\FVE\UseTPMKeyPIN        = 1 (or 2 with -UseNetworkUnlock)

Run this script in an elevated PowerShell session (Run as Administrator).
#>

param(
    [switch]$UseNetworkUnlock  # If set, UseTPMPIN and UseTPMKeyPIN will be 2 instead of 1
)

# Ensure script is running elevated
$windowsIdentity  = [Security.Principal.WindowsIdentity]::GetCurrent()
$windowsPrincipal = New-Object Security.Principal.WindowsPrincipal($windowsIdentity)
if (-not $windowsPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Error "This script must be run as Administrator."
    exit 1
}

$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\FVE"

# Ensure the FVE key exists
if (-not (Test-Path -Path $regPath)) {
    Write-Host "Creating registry key: $regPath"
    New-Item -Path $regPath -Force | Out-Null
}

# Determine values based on whether Network Unlock is used
if ($UseNetworkUnlock) {
    $tpmPinValue      = 2
    $tpmKeyPinValue   = 2
    Write-Host "Configuring values for BitLocker Network Unlock (TPM PIN & TPM key PIN = 2)..."
} else {
    $tpmPinValue      = 1
    $tpmKeyPinValue   = 1
    Write-Host "Configuring standard TPM + PIN settings (TPM PIN & TPM key PIN = 1)..."
}

# Values to set
$settings = @{
    "UseAdvancedStartup" = 1
    "UseTPMPIN"          = $tpmPinValue
    "UseTPMKeyPIN"       = $tpmKeyPinValue
}

foreach ($name in $settings.Keys) {
    $value = $settings[$name]

    try {
        Write-Host "Setting $regPath\$name to $value (REG_DWORD)..."
        New-ItemProperty -Path $regPath -Name $name -Value $value -PropertyType DWord -Force | Out-Null
    }
    catch {
        Write-Error "Failed to set $name at $regPath. Error: $($_.Exception.Message)"
    }
}

Write-Host "BitLocker registry remediation complete." -ForegroundColor Green
