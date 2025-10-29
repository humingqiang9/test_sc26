# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$currentDate = Get-Date
$randomName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Create content to save
$content = @"
# User Information Script
# Generated on: $currentDate

`$userInfo = @{
    UserName = "$($userInfo.CsUserName)"
    Domain = "$($userInfo.CsDomain)"
    WindowsProduct = "$($userInfo.WindowsProductName)"
    WindowsVersion = "$($userInfo.WindowsVersion)"
}

Write-Host "Current User Information:"
Write-Host "Username: `$userInfo.UserName"
Write-Host "Domain: `$userInfo.Domain"
Write-Host "Windows Product: `$userInfo.WindowsProduct"
Write-Host "Windows Version: `$userInfo.WindowsVersion"

# Return the user info object
`$userInfo
"@

# Save to a randomly named ps1 file
$content | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "User information saved to: $randomName"