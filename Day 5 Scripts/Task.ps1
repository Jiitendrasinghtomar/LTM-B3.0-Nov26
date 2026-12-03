cls
function Get-Hostname{
    Write-Host "$(hostname.exe)"
}
function Get-MyIPAddress{
    $ip = (Get-NetIPAddress | Where-Object PrefixLength -eq "24").IPAddress
    Write-Host "$($ip)"
}
function Get-CDriveUsage{
    gwmi -Class win32_LogicalDisk | `
        Where-Object DeviceID -EQ "C:" | `
        select PSComputerName, DeviceID, `
        @{l="Freespace (inGBs)" ; e = {[math]::Round(($_.Freespace/1GB),2)}}, `
        @{l="Size (inGBs)" ; e = {[math]::Round(($_.Size/1GB),2)}}
}
$response = Read-Host "
Select the option from the menu
    1. List host name
    2. List IP address
    3. List current C drive usage
    4. Exit
"
switch( $response ){
    1{ Get-Hostname }
    2{ Get-MyIPAddress }
    3{ Get-CDriveUsage }
    4{ 
    Write-Host "Quitting the console" -ForegroundColor Cyan
    exit }
    default { Write-Warning "Invalid Input." }
}