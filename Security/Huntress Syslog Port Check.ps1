$ProcessIDs = (Get-NetUDPEndpoint -LocalPort 514).OwningProcess

if ($ProcessIDs -eq $null) {
    Write-Error "Port use not Found. Exiting with error..."
    #exit 1 
}

$Process = foreach ($ProcessID in $ProcessIDs) {
    Get-Process -Id $ProcessID
}

#Write Process information
$Process

$RioStatus = if ($Process.ProcessName -like "Rio") {
    return $true
} else {
        Write-Error "Couldn't find Huntress RIO Process that is using port 514"
    if ($ProcessNames -ne $null) {
        Write-Host "514 in use by $($ProcessNames -join ', ')"
    }
    return $false
}
Write-Host "Rio Port status: "
$RioStatus

#Remaining is Datto Specific
   If ($RioStatus) {
        write-host '<-Start Result->'
        Write-Host "Huntress Rio Agent statis is good. Agent is listening on UDP port 514"
        write-host '<-End Result->'  
        $exitcode = 0
    } Else { 
        write-host '<-Start Result->'
        Write-Host $RioStatus
        write-host '<-End Result->'  
        $exitcode = 1
    }