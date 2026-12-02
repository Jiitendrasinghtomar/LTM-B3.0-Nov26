# to add 2 numbers


function  add-nums{

[int]$num1 = Read-Host "Enter 1st number "
[int]$num2 = Read-Host "Enter 2nd number "


$num3 = $num1 + $num2

Write-Host "total of $($num1) & $($num2) is $($num3)"

}

cls
# add-nums 20 10   # Positional arguments
# add-nums -num1 30 -num2 40
# add-nums -num2 40 -num1 30 

add-nums