# Persistent Remoting
# a.k.a 1-to-1 remoting

# cmds for persistent remoting
Get-Command -Noun PSSession

# to list any existing PS session
Get-PSSession

# creating a new secure channel
New-PSSession -ComputerName svr01 -Name cli1 

# enter into the session
Enter-PSSession -Id 17

#########################################################################
########## RUN THE cmdlets given below on remote system #################

# to install IIS
Install-WindowsFeature -Name web-server -Source D:\sources\sxs -IncludeAllSubFeature -IncludeManagementTools 

# to uninstall and restart the remote machine
Uninstall-WindowsFeature -Name web-server -Restart:$true -Verbose

#########################################################################

# to exit the session
Exit-PSSession

# to remove the pssession from the list
Remove-PSSession -Id 17