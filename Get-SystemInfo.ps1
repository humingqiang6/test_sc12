function Get-SystemInfo {
    <#
    .SYNOPSIS
        Obtém informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função coleta várias informações do sistema como nome do computador, 
        sistema operacional, processador, memória RAM, entre outros, e as salva 
        em um arquivo de texto com um nome aleatório.
    
    .EXAMPLE
        Get-SystemInfo
        # Executa a função e salva as informações em um arquivo com nome aleatório.
    #>
    
    # Coleta informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OperatingSystem = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = [math]::Round(((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory) / 1GB, 2)
        FreePhysicalMemory = [math]::Round(((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory * 1KB) / 1GB, 2)
        Processor = (Get-CimInstance Win32_Processor).Name
        TotalVisibleMemorySize = [math]::Round(((Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize * 1KB) / 1GB, 2)
        LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalDateTime = Get-Date
    }
    
    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_$(Get-Random -Maximum 99999999).txt"
    
    # Caminho completo do arquivo
    $filePath = Join-Path -Path $PWD -ChildPath $randomFileName
    
    # Cria o conteúdo do arquivo
    $content = "Informações do Sistema - $(Get-Date)`n"
    $content += "=" * 50 + "`n"
    
    foreach ($key in $systemInfo.Keys) {
        $content += "$key`: $($systemInfo[$key])`n"
    }
    
    # Salva as informações no arquivo
    $content | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $filePath"
    
    # Retorna o caminho do arquivo
    return $filePath
}

# Executa a função
Get-SystemInfo