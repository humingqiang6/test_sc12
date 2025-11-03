# PowerShell script to get a list of processes and save to a file with a random name

# Generate a random file name
$randomFileName = "processes_" + (Get-Random -Maximum 100000) + ".csv"

# Get the list of processes and export to CSV with the random file name
Get-Process | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Host "Process list saved to $randomFileName"