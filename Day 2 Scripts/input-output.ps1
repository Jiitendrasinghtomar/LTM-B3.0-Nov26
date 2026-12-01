<# Input & Output
    Input = Read-Host
    Output = Write-Host
#>
cls
[int]$a = Read-Host "Enter 1st number"
[int]$b = Read-Host "enter 2nd number"
$c = $a + $b
Write-Host "Total of $($a) & $($b) is $($c)"


# output
Write-Host "This is write host" -ForegroundColor Yellow
Write-Output "this is for displaying plain outputs"
Write-Warning "this is warning."
Write-Error "This is ERROR!!!!"

Out-File  # this is used for storing data in a text/CSV/HTML/JSON/XML file
Out-GridView # this shows output in a different GUI.

