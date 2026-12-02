# task - ping 5 websites

#notepad.exe websites.txt
cls

$websites = Get-Content .\websites.txt

foreach( $w in $websites ){
    
    if( Test-Connection $w -Count 1 -ErrorAction SilentlyContinue ){
        Write-Host "$($w) is pingable" -ForegroundColor Green
    }else{
        Write-Host "$($w) is NOT pingable" -ForegroundColor Red
    }

}

<#  TASKS
-------------
    1. List all the running services in GREEN color and 
        STOPPED services in RED color. Display only DisplayName.

    2. Ask user for a file name (with extension). search this file in all drives, within
        all folders and sub-folders. once the file is found, list the exact path of that file.

    3. List all non-pingable website names in a seperate text file (say unreable.txt), ensure to
        append the data within the file.
#>