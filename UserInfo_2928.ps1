# User Information Script
# Generated on: $current_date

$userInfo = @{
    UserName = "$(whoami)"
    Hostname = "$(hostname)"
    WindowsProduct = "Simulated Windows Info"
    WindowsVersion = "Simulated Version"
}

Write-Host "Current User Information:"
Write-Host "Username: $userInfo.UserName"
Write-Host "Hostname: $userInfo.Hostname"
Write-Host "Windows Product: $userInfo.WindowsProduct"
Write-Host "Windows Version: $userInfo.WindowsVersion"

# Return the user info object
$userInfo
