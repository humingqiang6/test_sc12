# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName() + ".txt"
$outputPath = Join-Path -Path $PSScriptRoot -ChildPath $randomName

# Get the list of processes and export to the randomly named file
Get-Process | Out-File -FilePath $outputPath -Encoding UTF8

Write-Host "Process list saved to: $outputPath"