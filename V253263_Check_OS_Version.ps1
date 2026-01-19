Write-Host "=== V-253263: Check OS Version/Build ==="

$kv = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion"

Write-Host "ProductName: $($kv.ProductName)"
Write-Host "CurrentVersion: $($kv.CurrentVersion)"
Write-Host "CurrentBuildNumber: $($kv.CurrentBuildNumber)"

if ([int]$kv.CurrentBuildNumber -ge 22621) { 
    Write-Host "[OK] Build >= 22621 (Compliant)" 
} else { 
    Write-Host "[!] Build < 22621 (Update required)" 
}
