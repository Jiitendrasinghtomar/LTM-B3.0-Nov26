# listing psdrives cmdlets
Get-Command *psdrive

Get-PSDrive   # to list all psdrives

# to create a new PSDrive
New-PSDrive -Name "MyPSDrive" -PSProvider "FileSystem" -Root "C:\SharedPSDrive"

# to remove this (MyPSDrive)
Remove-PSDrive -Name MyPSDrive
Get-PSDrive

Get-Help Get-PSDrive


# Error Action

cls
HOSTNAME.EXE
Test-Connection  hahahahahahah12121.com  -ErrorAction SilentlyContinue -Count 1
Test-Connection  hahahahahahah12121.com  -ErrorAction Stop -Count 1
Test-Connection  hahahahahahah12121.com  -ErrorAction Continue -Count 1
Test-Connection  hahahahahahah12121.com  -ErrorAction Inquire -Count 1
Get-Date