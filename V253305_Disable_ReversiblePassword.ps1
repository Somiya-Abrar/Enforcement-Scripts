Write-Host "=== V-253305: Disable Reversible Passwords ==="

# Create temporary INF file for SecEdit
$inf = "$env:TEMP\disable_reversible.inf"
@"
[Unicode]
Unicode=yes
[System Access]
ClearTextPassword = 0
"@ | Out-File -FilePath $inf -Encoding Unicode

# Apply the security policy
secedit /configure /db secedit.sdb /cfg $inf /areas SECURITYPOLICY

# Remove temporary INF file
Remove-Item $inf -Force

Write-Host "[+] Set reversible password encryption to Disabled (ClearTextPassword=0)."
