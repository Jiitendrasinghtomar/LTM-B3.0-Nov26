
cls

$svc = Read-Host "Enter service name"

Write-Host "$($svc) is: $((Get-Service $svc).Status)"

<#
    if status is stopped, print STOPPED in RED color 
    else GREEN color.
#>