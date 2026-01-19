Write-Host "=== V-253481/253486/253490: Restrict risky user rights (apply via secedit) ==="

# Create INF file in TEMP
$inf = "$env:TEMP\user_rights.inf"

@"
[Unicode]
Unicode=yes
[Privilege Rights]
SeTcbPrivilege =
SeAssignPrimaryTokenPrivilege =
SeCreateTokenPrivilege =
SeDebugPrivilege = *S-1-5-32-544
"@ | Out-File -FilePath $inf -Encoding Unicode

# Apply INF via secedit
secedit /configure /db secedit.sdb /cfg $inf /areas USER_RIGHTS

# Remove temporary INF file
Remove-Item $inf -Force

Write-Host "[+] User rights updated: SeDebugPrivilege -> Administrators only; sensitive rights cleared."
