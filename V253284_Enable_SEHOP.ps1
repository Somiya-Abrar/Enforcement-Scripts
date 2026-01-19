Write-Host "=== V-253284: Enable SEHOP ==="

$regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\kernel"

# Create the 'kernel' key if it does not exist
if (-not (Test-Path $regPath)) {
    New-Item -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager" -Name "kernel" -Force | Out-Null
}

# Enable SEHOP by setting DisableExceptionChainValidation to 0
Set-ItemProperty -Path $regPath -Name "DisableExceptionChainValidation" -Value 0 -Type DWord -Force

Write-Host "[+] SEHOP enabled (DisableExceptionChainValidation=0). Reboot recommended."
