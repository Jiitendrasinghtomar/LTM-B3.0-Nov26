cls

$website = Read-Host  "Enter the website to ping: "

if(Test-Connection $website -Count 1 -ErrorAction SilentlyContinue){
    Write-Host "$($website) is pinging" -ForegroundColor Green
}else{
    Write-Host "$($website) is NOT pinging" -ForegroundColor Red
}