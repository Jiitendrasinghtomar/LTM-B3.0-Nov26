<# loops
    - loops are used for performing repeatative jobs
    - supported loops in PS:
        - While loop
        - Do-while loop
        - for loop
        - foreach loop
#>
cls
$arr1 = @(1..39)
foreach( $a  in   $arr1){
    Write-Output $a
}