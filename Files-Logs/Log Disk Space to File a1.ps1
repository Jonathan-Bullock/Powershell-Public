<#------------------Change Log-------------------
 -------------------2024\07\07------------------- 
Created by Jonathan Bullock and Erik Sullivan 
#>
 

$directoryPath = "C:\Logs"
#confirm Log location Exists
if (!(Test-Path ($directoryPath+"\"+$fileName))){
    New-Item $directoryPath -itemtype Directory}


$Disks = Get-WmiObject -class win32_logicaldisk

foreach ($Disk in $Disks){
    (Get-Date).ToString() + ', ' +($Disk.DeviceID) + ', ' + (($Disk.FreeSpace)/(1024 * 1024 * 1024)).ToString() + ', ' + $Disk.VolumeName >> 'C:\Logs\FreeDiskSpaceLog.csv'
    }