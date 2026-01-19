Write-Host "=== Disable AutoPlay for All Drives ==="

$explorerPolicy = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"

if (-not (Test-Path $explorerPolicy)) {
    New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies" -Name "Explorer" -Force | Out-Null
}

Set-ItemProperty -Path $explorerPolicy -Name "NoDriveTypeAutoRun" -Value 255 -Type DWord -Force

Write-Host "[+] NoDriveTypeAutoRun set to 255 (All Drives). gpupdate /force or reboot may be needed."
