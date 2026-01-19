Write-Host "=== V-253418: Disable WinRM Service Basic Authentication ==="

$winrmServicePolicy = "HKLM:\Software\Policies\Microsoft\Windows\WinRM\Service"

# Create the registry key if it does not exist
if (-not (Test-Path $winrmServicePolicy)) {
    New-Item -Path "HKLM:\Software\Policies\Microsoft\Windows\WinRM" -Name "Service" -Force | Out-Null
}

# Disable Basic authentication for WinRM service
Set-ItemProperty -Path $winrmServicePolicy -Name "AllowBasic" -Value 0 -Type DWord -Force

Write-Host "[+] WinRM Service AllowBasic=0 set."
