# 获取当前用户信息的PowerShell脚本
Write-Output "当前用户信息："
Write-Output "用户名: $env:USERNAME"
Write-Output "用户域: $env:USERDOMAIN"
Write-Output "用户全名: $([System.Security.Principal.WindowsIdentity]::GetCurrent().Name)"
Write-Output "用户SID: $([System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value)"
Write-Output "当前工作目录: $(Get-Location)"
Write-Output "执行时间: $(Get-Date)"