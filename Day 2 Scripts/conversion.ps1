cls

# to convert it into an HTML format.
Get-Service | `
Where-Object Status -eq "Running" | `
Select-Object Name, DisplayName, StartType | `
ConvertTo-Html | `
Out-File RunningSvcs.html

# to open in respective application, in this case a web browser.
.\RunningSvcs.html


# to convert it into an CSV format.
Get-Service | `
Where-Object Status -eq "Running" | `
Select-Object Name, DisplayName, StartType | `
ConvertTo-Csv | `
Out-File RunningSvcs.csv

.\RunningSvcs.csv

# to convert it into an JSON format.
Get-Service | `
Where-Object Status -eq "Running" | `
Select-Object Name, DisplayName, StartType | `
ConvertTo-Json | `
Out-File RunningSvcs.json

.\RunningSvcs.json

# to convert it into an XML format.
Get-Service | `
Where-Object Status -eq "Running" | `
Select-Object Name, DisplayName, StartType | `
Export-Clixml RunningSvcs.xml

.\RunningSvcs.xml

# Task
# ----------------
# Ask user for the password (any) and convert that into
# "securestring" using appropriate cmdlet(s).
cls
# Method 1
$unsecpwd = Read-Host "Enter your password" 
$secpwd = ConvertTo-SecureString -String $unsecpwd -AsPlainText -Force
Write-Host "ur encrypted pwd is: $($secpwd)"

# Method 2
$unsecpwd = Read-Host "Enter your password" -AsSecureString
$secpwd = ConvertTo-SecureString -String $unsecpwd -AsPlainText -Force
Write-Host "ur encrypted pwd is: $($secpwd)"

# Method 3
$unsecpwd2 = Get-Credential -Message "Enter ur pwd"
$secpwd2 = ConvertTo-SecureString -String $unsecpwd -AsPlainText -Force
Write-Host "ur encrypted pwd is: $($secpwd)"


# asking user for email id and pwd
cls
$email = Read-Host "Enter ur Email ID"
$pwd = Get-Credential -Message "Enter ur pwd" -UserName $email

