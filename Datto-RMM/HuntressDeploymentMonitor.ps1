<#Monitor built off SentinelOne Override Script by Jon North, Datto, October 2019 :: sgl/build 3
updated By Jonathan Bullock @ JO-LABS 2023/11/20

Addapted to use for monitoring Huntress Deployment By Jonathan Bullock @ JO-LABS 2025/01/09#>


$ChkSvc = (Get-service -name "HuntressAgent" -ErrorAction SilentlyContinue)

If ($ChkSvc.status -eq "Running") 
    {$SvcRunning="true"
    write-host '<-Start Result->'
 	write-host "STATUS=Huntress Service Running"
 	write-host '<-End Result->'
 	exit 0
    }else{
        #checking install status takes some time so it's only done if the agent is detected to not be running.
        $InstallStatus = Get-WmiObject -Class Win32_Product | Where-Object Name -like "Huntress Rio"
        if ($InstallStatus -eq $null){
              write-host '<-Start Result->'
              write-host "Status=Huntress is not Installed"
              write-host '<-End Result->'
              exit 1
        }Else {
            write-host '<-Start Result->'
            write-host "Status=Huntress is Installed but but the service is not running" #only would have gotten to this branch if agent wasn't running
            write-host '<-End Result->'
            exit 1
        }
    }