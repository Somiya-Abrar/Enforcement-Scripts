# V253461_NoLMHash.py
import subprocess

ps = r'''
Write-Host "=== V-253461: Prevent storing LM hash on next password change ==="
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "NoLMHash" -Value 1 -Type DWord -Force
Write-Host "[+] NoLMHash=1 set. Users should change passwords to remove existing LM hashes."
'''

subprocess.run(["powershell", "-NoProfile", "-Command", ps], check=True)
