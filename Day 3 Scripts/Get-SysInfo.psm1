function Get-SysInfo{

    # listing logged in username
    Write-Host "Loggedin username    : " -NoNewline
    Write-Host $env:USERNAME -ForegroundColor Cyan

    # IP Address
    Write-Host "IP Address           : " -NoNewline
    $ip = (Get-NetIPAddress | Where-Object {($_.ifindex -eq "4") -and ($_.PrefixOrigin -eq  "Manual")}).IPAddress
    Write-Host $ip -ForegroundColor Cyan

    # Hostname of the working machine
    Write-Host "Hostname             : " -NoNewline
    Write-Host $(hostname.exe) -ForegroundColor Cyan

    # Current date in format - yyyy/mm/dd
    Write-Host "Date                 : " -NoNewline
    Write-Host $(Get-Date -UFormat "%Y-%m-%d") -ForegroundColor Cyan

    # Current time - hh:mm
    Write-Host "Time                 : " -NoNewline
    Write-Host $(Get-Date -Format HH:mm) -ForegroundColor Cyan

}