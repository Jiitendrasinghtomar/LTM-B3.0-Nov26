<#
    $profile
        - stores the path of a specific file.
        - its not manadatory to have a file in the actual directory.
        - this file (if present), it will be called everytime you open powershell.
        - powershell and powershell ISE, both have different file path 
        - if any code is written in this file, will be automatically executed.

#>
cls
if( Test-Path $profile ){
    Write-Host "Profile is present" -ForegroundColor White -BackgroundColor Red
}else{
    Write-Host "Profile is not present, Creating it now..." -ForegroundColor Yellow
    sleep 2
    New-Item -ItemType File -Path $profile -Force

}

<#
    write PS code to print to the following when PS ISE is called.
        1. Logged in username
        2. IP Address
        3. Hostname of the working machine.
        4. Current date in format - yyyy/mm/dd
        5. Current time - hh:mm
        --------------------------------------------------------
#>