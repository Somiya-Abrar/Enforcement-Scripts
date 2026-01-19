# v-253481_486_490_user_rights.ps1
# Set user rights:
# - SeTcbPrivilege (Act as part of OS) -> NONE
# - SeCreateTokenPrivilege (Create a token object) -> NONE
# - SeDebugPrivilege (Debug programs) -> BUILTIN\Administrators (SID S-1-5-32-544)
#
# Uses secedit export/modify/configure for USER_RIGHTS area.

$LogDir="C:\Compliance\logs"; New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
$Log=Join-Path $LogDir "v-253481_486_490.log"
Function Log{ param($m) "$((Get-Date).ToString('u'))  $m" | Out-File -FilePath $Log -Append }

$export = "$env:TEMP\secrights_export.inf"
$config = "$env:TEMP\secrights_config.inf"
$db = "$env:TEMP\secedit.sdb"

# Export current user rights
secedit /export /cfg $export /areas USER_RIGHTS | Out-Null
$content = Get-Content -Path $export -Raw -ErrorAction Stop

# Ensure [Privilege Rights] section exists
if ($content -notmatch '\[Privilege Rights\]') {
    $content += "`r`n[Privilege Rights]`r`n"
}

# Helper to set a right (replace or add)
function Set-Right($text, $right, $value) {
    if ($text -match "(?ms)^\s*$right\s*=.*$") {
        return ($text -replace "(?ms)^\s*$right\s*=.*$","$right = $value")
    } else {
        return ($text -replace "(?ms)(\[Privilege Rights\])", "`$1`r`n$right = $value")
    }
}

# Apply required rights:
# SeTcbPrivilege -> blank (none)
# SeCreateTokenPrivilege -> blank (none)
# SeDebugPrivilege -> *S-1-5-32-544

$content = Set-Right $content "SeTcbPrivilege" ""
$content = Set-Right $content "SeCreateTokenPrivilege" ""
$content = Set-Right $content "SeDebugPrivilege" "*S-1-5-32-544"

# Write out modified config and apply
Set-Content -Path $config -Value $content -Encoding ASCII
secedit /configure /db $db /cfg $config /areas USER_RIGHTS | Out-Null

# Cleanup
Remove-Item $export -Force -ErrorAction SilentlyContinue
Remove-Item $config -Force -ErrorAction SilentlyContinue
Remove-Item $db -Force -ErrorAction SilentlyContinue

Log "Applied user rights changes via secedit."
Write-Output "User rights updated (SeTcbPrivilege & SeCreateTokenPrivilege cleared; SeDebugPrivilege assigned to Administrators). Reboot recommended."
