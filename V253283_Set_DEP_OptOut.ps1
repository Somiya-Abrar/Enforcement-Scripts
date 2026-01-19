Write-Host "=== V-253283: Configure DEP to OptOut ==="

# Set Data Execution Prevention (DEP) policy to OptOut
bcdedit /set {current} nx OptOut

Write-Host "[+] bcdedit set to OptOut. Reboot required."
