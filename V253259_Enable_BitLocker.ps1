Write-Host "=== V-253259: Enable BitLocker (C:) ==="

# Ensure the FVE registry key exists
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Force | Out-Null

# Enforce TPM+PIN and advanced startup policies
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Name "UseTPMPIN" -Value 1 -Type DWord -Force
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Name "UseTPMKeyPIN" -Value 1 -Type DWord -Force
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Name "UseAdvancedStartup" -Value 1 -Type DWord -Force

# Check if BitLocker cmdlets are available
$vol = Get-BitLockerVolume -MountPoint "C:" 2>$null
if ($null -eq $vol) {
    Write-Host "[!] BitLocker cmdlets unavailable. Install RSAT or run on Windows 10/11 with BitLocker feature."
    exit 1
}

# Enable BitLocker if not already enabled
if ($vol.ProtectionStatus -eq "Off") {
    Write-Host "[*] Enabling BitLocker on C: with TPM and Recovery Password..."

    # Add TPM protector
    $tpmProtector = Add-BitLockerKeyProtector -MountPoint "C:" -TpmProtector

    # Add Recovery Password protector
    $recoveryProtector = Add-BitLockerKeyProtector -MountPoint "C:" -RecoveryPasswordProtector

    # Start encryption using the TPM protector
    Enable-BitLocker -MountPoint "C:" -EncryptionMethod XtsAes256 -TpmProtector $tpmProtector -UsedSpaceOnly -Confirm:$false

    Write-Host '[+] BitLocker enable started. Encryption occurs in background. Save recovery keys to AD/Azure or Desktop.'
} else {
    Write-Host "[OK] BitLocker already enabled on C:. ProtectionStatus: $($vol.ProtectionStatus)"
}
