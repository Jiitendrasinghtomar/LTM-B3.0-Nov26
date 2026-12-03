<# try-catch
try{
    # we write the code here, where error is expected.
}catch{
    # if error occurs, then catch will be called.
}
#>

$ErrorActionPreference = "Continue"   # execute it one time only.
cls
try{
    SomeRandomCmd
}catch{
    Write-Warning "Incorrect cmd"
}


cls
$one = 1
$zero = 0

try{
    $one / $zero
}catch [System.DivideByZeroException]{
    Write-Host "You tried performing divide by ZERO!!!!" -ForegroundColor Red
}
catch{
    Write-Warning "Something went wrong!!!"
}



# example

cls
$class = Read-Host "Enter the class you need to check"
try{
    gwmi -Class win32_$($class) -ErrorAction Stop
}catch{
    Write-Warning $_
}