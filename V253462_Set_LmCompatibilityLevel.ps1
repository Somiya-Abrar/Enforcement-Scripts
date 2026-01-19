Write-Host "=== V-253462: Set LmCompatibilityLevel = 5 ==="

# Set LmCompatibilityLevel to 5 (Send NTLMv2 response only; refuse LM & NTLM)
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LmCompatibilityLevel" -Value 5 -Type DWord -Force

Write-Host "[+] LmCompatibilityLevel set to 5 (Send NTLMv2 response only; refuse LM & NTLM)."
