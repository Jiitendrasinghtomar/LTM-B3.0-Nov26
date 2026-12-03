<#
    WMI
        - Windows Management Instrumentation
        - it is used for fetching the information of local as well as remote computers
        - information like:
            - software
            - hardware
            - service
            - process
            - firmware
            - network
            - users
            - installed applications
            - etc....
        - WMI is the Microsoft implementation of CIM (Common Information Model)

#>


# Alias - gwmi

# WMI cmdlet
Get-WmiObject  -List 
Get-WmiObject  -List | Measure-Object

Get-WmiObject  -List | Where-Object { $_.Name -like "*bios*"}
Get-WmiObject  -List | Where-Object { $_.Name -match "^Win32_*network*"}
Get-WmiObject  -List | Where-Object { $_.Name -match "bios$"}

gwmi -Class win32_bios
gwmi -Class win32_computersystem
gwmi -Class win32_operatingsystem
gwmi -Class win32_Physicalmemory
gwmi -Class win32_LogicalDisk | ft
gwmi -Class Win32_NetworkAdapter | ft
gwmi -Class Win32_Product
gwmi -Class Win32_Product | Select-Object Name, Version


# to fetch the info of a remote system
$sys = @("dc","svr01")
gwmi -Class win32_operatingsystem -ComputerName $sys | ft


# working with the Logical Disk (HDD)
cls
gwmi -Class win32_LogicalDisk | `
Where-Object DeviceID -EQ "C:" | `
select PSComputerName, DeviceID, `
@{l="Freespace (inGBs)" ; e = {[math]::Round(($_.Freespace/1GB),2)}}, `
@{l="Size (inGBs)" ; e = {[math]::Round(($_.Size/1GB),2)}}


cls
$sys = @("192.168.10.10","192.168.10.20")
gwmi -Class win32_LogicalDisk -ComputerName $sys | `
Where-Object DeviceID -EQ "C:" | `
select PSComputerName, DeviceID, `
@{l="Freespace (inGBs)" ; e = {[math]::Round(($_.Freespace/1GB),2)}}, `
@{l="Size (inGBs)" ; e = {[math]::Round(($_.Size/1GB),2)}}