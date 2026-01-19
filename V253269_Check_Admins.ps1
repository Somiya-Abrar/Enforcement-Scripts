Write-Host "=== V-253269: List local Administrators group members ==="
Get-LocalGroupMember -Group "Administrators" | Select-Object Name,PrincipalSource | Format-Table -AutoSize
