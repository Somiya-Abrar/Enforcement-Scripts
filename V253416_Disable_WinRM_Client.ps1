Write-Host "=== V-253416: Disable WinRM Client Basic Authentication ==="

$winrmClientPolicy = "HKLM:\Software\Policies\Microsoft\Windows\WinRM\Client"

# Create the registry key if it does not exist
if (-not (Test-Path $winrmClientPolicy)) {
    New-Item -Path "HKLM:\Software\Policies\Microsoft\Windows\WinRM" -Name "Client" -Force | Out-Null
}

# Disable Basic authentication for WinRM client
Set-ItemProperty -Path $winrmClientPolicy -Name "AllowBasic" -Value 0 -Type DWord -Force

Write-Host "[+] WinRM Client AllowBasic=0 set."
