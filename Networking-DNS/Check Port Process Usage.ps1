$ProcessIDs = (Get-NetTCPConnection -LocalPort 514).OwningProcess
$ProcessIDs

$ProcessNames = foreach ($ProcessID in $ProcessIDs){
(Get-Process -Id $ProcessID).ProcessName}
$ProcessNames

if($ProcessNames -contains "Huntress"){echo $true}
    Else {Echo $false}