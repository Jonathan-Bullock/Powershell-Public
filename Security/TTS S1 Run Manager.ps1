#Requires -Version 3
function Install-SentnalOne {
[CmdletBinding()]
    Param ()
        #Main logic
            if(test-path "SentinelOne_windows.exe")
                {
                    Start-Process "SentinelOne_windows.exe" -ArgumentList '/silent /norestart /SITE_TOKEN="$env:usrS1Token"' -Wait
                    Write-Output "SentinelOne Installed Sucessfully"
                    $udf5 = ("S1 installed by Run Manager"| Out-String -Width 250)
                }
            else
                {
                    Write-Output "SentinelOne exe not found"
                }
}

#check if context is server?
if ((Get-CimInstance Win32_OperatingSystem -Property name).name -notlike "*Server*") {
#check if Datto S1 installed?
    if ((Get-CimInstance -Namespace root/SecurityCenter2 -ClassName AntivirusProduct | where {$_.displayname -like 'Sentinel Agent'}).displayname -eq 'Sentinel Agent'){
#check if S1 Running?
        if ((Get-Service -Name SentinelAgent).Status -eq 'Running'){
            $AgentStatus = "running"}
#check if Datto RMM Stopped?
        if ((Get-Service -Name SentinelAgent).Status -eq 'Stopped'){
            $AgentStatus = "stopped"}
            }
#if all else fails assume agent is not installed
        else {$AgentStatus = "notinstalled"}

#Case Options to choose from
        switch($AgentStatus)
        {
            running{"S1 Running"
                    $udf5 = ("S1 Is running"| Out-String -Width 250); break }
            stopped{(start-Service -Name SentinelAgent); break}
            notinstalled{Install-SentnalOne
                        $udf5 = ("S1 Was installed" + (Get-Date)| Out-String -Width 250); break}
            
            Default {"No matches"}
        }
        }
#initial else check to not run on a server to imediatly exit script
else {
    Write-Output "Not able to execute command on a server."
    $udf5 = ("Run MGR skipped since this is a server"| Out-String -Width 250)
     }


Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom5$env:usrUDF5" -Value $udf5