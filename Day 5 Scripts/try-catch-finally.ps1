<# try-catch-finally
try{
    # we write the code here, where error is expected.
}catch{
    # if error occurs, then catch will be called.
}finally{
    # finally is optional.
    # if FINALLY is written, then it WILL be executed.
}
#>

cls
try{
    SomeRandomCmd
}catch{
    Write-Warning "Incorrect cmd"
}finally{
    Write-Host "This is finally block"
}