<#Monitor built off SentinelOne Override Script by Jon North, Datto, October 2019 :: sgl/build 3
updated By Jonathan Bullock @ JO-LABS 2023/11/20

Updated to qualify that the agent is installed but not running By Jonathan Bullock @ JO-LABS 2025/01/09
Made a fork of this scirpt to addapt for Huntress
#>


$ChkSvc = (Get-service -name "Sentinel Agent" -ErrorAction SilentlyContinue)

If ($ChkSvc.status -eq "Running") 
    {$SvcRunning="true"
    write-host '<-Start Result->'
 	write-host "STATUS=Sentinel Agent Service Running"
 	write-host '<-End Result->'
 	exit 0
    }else{
        #checking install status takes some time so it's only done if the agent is detected to not be running.
        $InstallStatus = Get-WmiObject -Class Win32_Product | Where-Object Name -like "Sentinel Agent"
        if ($InstallStatus -eq $null){
              write-host '<-Start Result->'
              write-host "Status=Sentinel Agent is not Installed"
              write-host '<-End Result->'
              exit 1
        }Else {
            write-host '<-Start Result->'
            write-host "Status=Sentinel Agent is Installed but but the service is not running" #only would have gotten to this branch if agent wasn't running
            write-host '<-End Result->'
            exit 1
        }
    }