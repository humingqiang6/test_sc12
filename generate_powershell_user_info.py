import os
import random
import string

def generate_powershell_script():
    # PowerShell脚本内容 - 获取当前用户信息
    ps_script_content = '''# 获取当前用户信息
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
'''

    # 生成随机文件名（8个随机字符）
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"{random_chars}.ps1"
    
    # 保存PowerShell脚本到文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(ps_script_content)
    
    print(f"PowerShell脚本已保存到: {filename}")
    return filename

if __name__ == "__main__":
    generate_powershell_script()