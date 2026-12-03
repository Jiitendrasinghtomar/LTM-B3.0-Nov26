cls

[int]$ans = Read-Host "Enter the number between 1 & 3: "

switch( $ans ){
    1 { Write-Host "One" }
    2 { Write-Host "Two" }
    3 { Write-Host "Three" }
    default {Write-Warning "Invalid Input!!!!"}
}