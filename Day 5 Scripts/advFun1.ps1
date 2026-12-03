function Add-Nums{
[cmdletbinding()]
param(
    [Parameter(Mandatory=$true, HelpMessage="Enter an integer")][int]$num1,
    [Parameter(Mandatory=$true, HelpMessage="Enter an integer")][int]$num2
)
$num3 = $num1 + $num2
Write-Host "total of $($num1) and $($num2) is $($num3)"
}

cls
# Add-Nums -num1 10 -num2 20
Add-Nums