# Retrieve the last boot-up time
$os = Get-CimInstance -ClassName Win32_OperatingSystem
$Threashold = [convert]::ToInt32($env:UptimeThreshold)
# Calculate the uptime in days
$uptime = (Get-Date) - $os.LastBootUpTime
$uptime.Days

    #write status
    write-host '<-Start Result->' 
    Write-Host "System uptime is $($uptime.Days) days"
    write-host '<-End Result->' 

#Determine Exite code status
if ($uptime.Days -ge $Threashold)
    {
    #error
    #$exitcode = 1
    Echo "Exit 1"
    }
    else
    {
    #Exit Normal
    #$exitcode = 0
    echo "exit 0"
    }