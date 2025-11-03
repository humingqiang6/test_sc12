function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-WmiObject -Class Win32_OperatingSystem).Caption
        OSVersion = (Get-WmiObject -Class Win32_OperatingSystem).Version
        Architecture = (Get-WmiObject -Class Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = (Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-WmiObject -Class Win32_Processor).Name -join ", "
        TotalVisibleMemorySize = (Get-WmiObject -Class Win32_OperatingSystem).TotalVisibleMemorySize
        FreeSpace = (Get-WmiObject -Class Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace
        TotalSpace = (Get-WmiObject -Class Win32_LogicalDisk -Filter "DeviceID='C:'").Size
        LastBootTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_$(Get-Random -Maximum 99999).txt"
    
    # Converte as informações para string e salva no arquivo
    $output = "System Information Report`n"
    $output += "=" * 30 + "`n"
    foreach ($key in $systemInfo.Keys) {
        $output += "$key`: $($systemInfo[$key])`n"
    }
    
    # Salva no arquivo
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "System information saved to: $randomFileName"
    
    # Retorna o nome do arquivo para referência
    return $randomFileName
}

# Chama a função
Get-SystemInfo