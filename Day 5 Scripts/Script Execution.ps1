<#
    Script Execution
        - is a policy that is applied on a window machine (server/client).
        - this policy will either ALLOW or DENY you to run script(s) on a machine.
        
        - types of script execution policies:
            1. Unrestricted - any or all scripts will be ALLOWED to get executed.
            2. Restricted - NO scripts will be allowed to get executed.
            3. RemoteSigned - local users are not required to have a digital signature,
                                but remote users script must be digitally signed.
            4. AllSigned - Local or remote users, both MUST have a digitally signed script.
            5. Bypass - it is used for bypassing the script execution policy ona script.
        
        - cmdlets for the script execution
            1. Get-executionPolicy - list the current execution policy
            2. Set-executionPolicy - set/change the execution policy, must run PS as admin.


#>
# to list the current exec policy:
Get-ExecutionPolicy

# to change the current exec policy to unrestricted.:
Set-ExecutionPolicy Unrestricted
