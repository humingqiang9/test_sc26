# PowerShell script to get current user information and save to a randomly named .ps1 file

# Function to generate a random filename
function Get-RandomFileName {
    $chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    $randomName = ""
    for ($i = 0; $i -lt 8; $i++) {
        $randomName += $chars[(Get-Random -Maximum $chars.Length)]
    }
    return "$randomName.ps1"
}

# Get current user information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

# Create user info content
$userInfo = @"
# User Information File
# Generated on: $(Get-Date)

Current User Information:
Username: $($currentUser.Name)
User Type: $($currentUser.User)
Is Administrator: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))

Alternative method using environment variables:
Username: $env:USERNAME
User Domain: $env:USERDOMAIN
Computer Name: $env:COMPUTERNAME
"@

# Generate random filename
$randomFileName = Get-RandomFileName
$filePath = Join-Path (Get-Location) $randomFileName

# Write user info to the random-named file
$userInfo | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "User information saved to: $filePath" -ForegroundColor Green