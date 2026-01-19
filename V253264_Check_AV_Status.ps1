Write-Host "=== V-253264: Check Microsoft Defender / AV Service ==="

try {
    $m = Get-MpComputerStatus -ErrorAction Stop
    $m | Select-Object AMServiceEnabled, AntivirusEnabled, RealTimeProtectionEnabled | Format-List
} catch {
    Write-Host "[!] Get-MpComputerStatus failed; check third-party AV using Get-Service with DisplayName filter"
    Get-Service | Where-Object { $_.DisplayName -like "*Defender*" -or $_.DisplayName -like "*mcafee*" -or $_.DisplayName -like "*symantec*" } |
        Select-Object Status, DisplayName | Format-Table -AutoSize
}
