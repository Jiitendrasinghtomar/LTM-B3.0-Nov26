<# 
    Remoting
        - Remoting is used for connecting to 1 or more system remotely.
        - to perform some task/job
        - remoting can be done in 2 ways
            1. GUI
                - Remote Desktop Protocol (RDP) - 3389 
            2. CLI
                - PSRemoting (in PowerShell)
                    a. 1-to-1 (PSSession)
                        - HTTP (5985)
                        - HTTPS/Domain (5986)
                    b. 1-to-Many (Invoke-Command)
                        - HTTP (5985)
                        - HTTPS/Domain (5986)
        - there are only 2 commands for PSRemoting
            1. Enable-PSRemoting
            2. Disable-PSRemoting
        - IMP service: WinRM --> Running
#>

# 1-to-Many = Non-Persistent Remoting
# $comp = @("192.168.10.20","192.168.10.21")
# cls

$comp = Get-Content .\comp.txt

# run this cmd - since you are using a NON-Domain environment.
Set-Item WSMan:\localhost\Client\TrustedHosts -Value * 

# in the Get-cred cmdlet, you need to use your "hostname\Administrator" (output of cmd: whoami)
Invoke-Command -ComputerName $comp -Credential Get-Credential -ScriptBlock{
    New-Item -ItemType Directory -Path "c:\" -Name "UniqueHAHAH" -Force
    New-Item -ItemType File -Path "c:\UniqueHAHAH"  -Name "ParisHEHEHE.txt" -Force  
    Set-Content -Path "c:\UniqueHAHAH\ParisHEHEHE.txt" -Value "ALL ARE SLEEPINGGGG!!!!!!!!!!!!!!!!" -Force

# installing IIS webserver using PS (optional)
    Install-WindowsFeature -Name web-server -IncludeAllSubFeature -IncludeManagementTools -Verbose

# uninstalling IIS webserver using PS (optional)
    Uninstall-WindowsFeature -Name web-server -Restart $true -Confirm


}

# to list all roles & features on a win server
Get-WindowsFeature