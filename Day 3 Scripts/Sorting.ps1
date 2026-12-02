Get-Command -Noun object


Get-Process | `
Sort-Object CPU -Descending | `
Select-Object -First 10


Get-Process | `
Sort-Object CPU -Descending | `
Select-Object -First 10 | `
Select-Object Processname, CPU

# Hash table = @{}
# Array      = @()

cls
Get-Process | `
Sort-Object CPU -Descending | `
Select-Object -First 10 | `
Select-Object Processname,  `
@{l="CPU(2Digits)"; e = {[math]::Round(($_.CPU), 2)}}

# task 1 - list top 10 UNIQUE processes with high CPU usage.