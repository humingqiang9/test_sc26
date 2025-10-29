#!/bin/bash

# Get current user information (simulating PowerShell's Get-ComputerInfo)
username=$(whoami)
hostname=$(hostname)
current_date=$(date)
random_number=$((RANDOM % 10000))
random_name="UserInfo_$random_number.ps1"

# Create content for the PowerShell script
cat > "$random_name" << 'EOF'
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
EOF

echo "User information saved to: $random_name"