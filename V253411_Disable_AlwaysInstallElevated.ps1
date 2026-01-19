Write-Host "=== V-253411: Disable AlwaysInstallElevated ==="

$installerPolicy = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Installer"

# Create HKLM key if it does not exist
if (-not (Test-Path $installerPolicy)) {
    New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows" -Name "Installer" -Force | Out-Null
}

# Set AlwaysInstallElevated = 0 in HKLM
Set-ItemProperty -Path $installerPolicy -Name "AlwaysInstallElevated" -Value 0 -Type DWord -Force

# Try setting HKCU key as well
try {
    New-Item -Path "HKCU:\SOFTWARE\Policies\Microsoft\Windows" -Name "Installer" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\SOFTWARE\Policies\Microsoft\Windows\Installer" -Name "AlwaysInstallElevated" -Value 0 -Type DWord -Force
} catch {
    Write-Host "[!] Could not set HKCU (session may not have access)."
}

Write-Host "[+] AlwaysInstallElevated set to 0 in HKLM (and attempted HKCU)."
