<#
task
--------
    ask user for adding 5 websites in a newly created text file 
    and then display all the websites and ask if its correct or not. 
    If user says "incorrect", ask user again to enter all 5 websites, 
    else save it in the file.
#>

function add-datatoarray{
    param($ws)
    $ws | Out-File sites.txt -Append
}
function enter-websites{
    for ( $i = 0; $i -lt 5; $i++ ){
        $val = Read-Host "Enter the $($i) website"
        $wsarr += $val
    }
    return $wsarr
}
cls
$wsarr = @()
enter-websites
Write-Host $wsarr
[string]$ans = Read-Host "are you ok with the data?? (y/n)"
Switch($ans){
    y { $wsarr | foreach{
        add-datatoarray $_
     }}
    n { enter-websites }
    default { Write-Warning "Something went wrong" }
}