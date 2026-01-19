# -------- Python code stored as plain text --------
$pyCode = @"
import subprocess

ps = r'''
Write-Host "=== V-253265: Check local volumes filesystem ==="
Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" | Select-Object DeviceID,FileSystem | Format-Table -AutoSize
'''

subprocess.run(["powershell", "-NoProfile", "-Command", ps], check=True)
"@

# -------- Create a temporary Python file ----------
$tempPy = "$env:TEMP\temp_check_ntfs.py"
Set-Content -Path $tempPy -Value $pyCode

# -------- Run the Python file --------
python $tempPy

# -------- Delete the temporary file (optional) ----
Remove-Item $tempPy -Force
