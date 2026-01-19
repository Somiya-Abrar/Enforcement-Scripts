Write-Host "=== V-253452/253453/253454/253456: Restrict Anonymous & Null Session access ==="

Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "RestrictAnonymousSAM" -Value 1 -Type DWord -Force
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "restrictanonymous" -Value 1 -Type DWord -Force
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters" -Name "restrictnullsessaccess" -Value 1 -Type DWord -Force

Write-Host "[+] restrictanonymous, RestrictAnonymousSAM, restrictnullsessaccess set to 1."
