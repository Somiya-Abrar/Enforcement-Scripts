Write-Host "=== V-253388: Turn off AutoPlay for All Drives ==="

$explorerPolicy = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"

# Create the Explorer key if it does not exist
if (-not (Test-Path $explorerPolicy)) {
    New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies" -Name "Explorer" -Force | Out-Null
}

# Disable AutoPlay on all drive types (255 / 0xFF)
Set-ItemProperty -Path $explorerPolicy -Name "NoDriveTypeAutoRun" -Value 255 -Type DWord -Force

Write-Host "[+] NoDriveTypeAutoRun set to 255 (All Drives). gpupdate /force or reboot may be needed."
