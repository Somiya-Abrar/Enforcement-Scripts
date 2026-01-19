Write-Host "=== V-253382: Disable Solicited Remote Assistance ==="

# Ensure the registry path exists
$tsPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services"
if (-not (Test-Path $tsPath)) {
    New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT" -Name "Terminal Services" -Force | Out-Null
}

# Disable Solicited Remote Assistance
Set-ItemProperty -Path $tsPath -Name "fAllowToGetHelp" -Value 0 -Type DWord -Force

Write-Host "[+] fAllowToGetHelp=0 set (Solicited Remote Assistance disabled)."
