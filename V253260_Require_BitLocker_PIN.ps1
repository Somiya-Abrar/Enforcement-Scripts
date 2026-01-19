Write-Host "=== V-253260: Require TPM+PIN for BitLocker ==="

# Ensure the FVE registry key exists
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Force | Out-Null

# Set TPM+PIN policy values
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Name "UseTPMPIN" -Value 1 -Type DWord -Force
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\FVE" -Name "UseTPMKeyPIN" -Value 1 -Type DWord -Force

Write-Host "[+] Policy values set. Next: create TPM PIN protector per-user with 'manage-bde -protectors -add C: -TPMAndPin'"
