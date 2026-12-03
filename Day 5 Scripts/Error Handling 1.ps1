#Error Handling

# to list errors with one PS session
$Error

# to count total errors within a session
$Error.Count

# to send error permanently to a text file
$Error | Out-File ErrorLogs.txt

# ErrorActionPreference
$ErrorActionPreference   # default value = Continue


# ErrorActionPreference = stop
$ErrorActionPreference = "stop"
cls
HOSTNAME.EXE
hahahahahaha
Get-Date

$ErrorActionPreference = "silentlycontinue"
cls
HOSTNAME.EXE
hahahahahaha
Get-Date

$ErrorActionPreference = "inquire"
cls
HOSTNAME.EXE
hahahahahaha
Get-Date