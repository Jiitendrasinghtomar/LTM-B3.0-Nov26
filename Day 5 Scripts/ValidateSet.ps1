function Print-Message{
[cmdletbinding()]
    param([ValidateSet("LTM","LTIMindtree")]$company)
    Write-Host "Welcome to $($company)!!!"
}

cls
Print-Message -company LTM
Print-Message -company LTIMindtree
Print-Message -company Microsoft