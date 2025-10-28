# 获取当前用户信息
Write-Host "当前用户信息："
Write-Host "------------------------"

# 获取用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取用户域
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
Write-Host "全名: $fullname"

# 获取用户主目录
$userprofile = $env:USERPROFILE
Write-Host "用户主目录: $userprofile"

# 获取计算机名
$computername = $env:COMPUTERNAME
Write-Host "计算机名: $computername"

# 获取系统驱动器
$systemdrive = $env:SYSTEMDRIVE
Write-Host "系统驱动器: $systemdrive"

Write-Host "------------------------"
Write-Host "用户信息获取完成"
