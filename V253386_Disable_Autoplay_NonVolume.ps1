Write-Host "=== V-253386: Disable Autoplay for non-volume devices ==="

$explorerPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer"

# Create the Explorer key if it does not exist
if (-not (Test-Path $explorerPath)) {
    New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows" -Name "Explorer" -Force | Out-Null
}

# Disable Autoplay for non-volume devices
Set-ItemProperty -Path $explorerPath -Name "NoAutoplayfornonVolume" -Value 1 -Type DWord -Force

Write-Host "[+] NoAutoplayfornonVolume=1 set."
