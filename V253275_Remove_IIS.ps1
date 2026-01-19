Write-Host "=== V-253275: Remove IIS optional features if installed ==="

$features = @(
    "IIS-WebServerRole",
    "IIS-HostableWebCore"
)

foreach ($feature in $features) {
    $status = Get-WindowsOptionalFeature -Online -FeatureName $feature -ErrorAction SilentlyContinue

    if ($status -and $status.State -ne "Disabled") {
        Write-Host "[*] Disabling $feature ..."
        Disable-WindowsOptionalFeature -Online -FeatureName $feature -NoRestart -ErrorAction SilentlyContinue
    } else {
        Write-Host "[ ] $feature not installed or already disabled."
    }
}

Write-Host "[+] IIS removal attempted. Reboot if prompted."
