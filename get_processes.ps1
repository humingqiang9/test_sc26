# PowerShell script to get list of processes and save to a file with random name

# Generate a random file name
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"

# Get the list of processes and export to the file with the random name
Get-Process | Out-File -FilePath $randomFileName

Write-Output "Process list saved to: $randomFileName"