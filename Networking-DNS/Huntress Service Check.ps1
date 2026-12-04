$ProcessIDs = (Get-NetUDPEndpoint -LocalPort 514).OwningProcess


if ($ProcessIDs -eq $null) {
    Write-Error "Port not Found. Exiting with error..."
    #exit 3
}
Write-Host "Process ID('s):"
$ProcessIDs


$Process = foreach ($ProcessID in $ProcessIDs) {
    Get-Process -Id $ProcessID
}
$Process

if ($ProcessNames -like "Rio") {
    Write-Output $true
} else {
    Write-Output $false
    Write-Error "Couldn't find Huntress RIO Process that is using port 514"
    if ($ProcessNames -ne $null) {
        Write-Host "514 in use by $($ProcessNames -join ', ')"
    }
}