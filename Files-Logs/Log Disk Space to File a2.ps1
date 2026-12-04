<#------------------Change Log-------------------
---------------------2024\07\24------------------
Created by Jonathan Bullock and Erik Sullivan 
---------------------2024\07\25------------------
Optimized Code to use Varioables and to write column headers to the file when it is create
Also added the disk size column since this is an indicator if a drive is starting to fail.

 #>

$directoryPath = "C:\Logs"
$fileName = 'FreeDiskSpaceLog.csv'

#confirm Log location Exists
if (!(Test-Path ($directoryPath+"\"+$fileName))){
    New-Item $directoryPath -itemtype Directory
    ('DateTime, Driver Letter, Disk Size GB, FreeSpace GB, Volume Name') > ($directoryPath+"\"+$fileName)}


$Disks = Get-WmiObject -class win32_logicaldisk



foreach ($Disk in $Disks){
    (Get-Date).ToString() + ', ' +($Disk.DeviceID) + ', ' + (($Disk.size)/(1024 * 1024 * 1024)).ToString() + ', ' + (($Disk.FreeSpace)/(1024 * 1024 * 1024)).ToString() + ', ' + $Disk.VolumeName >> ($directoryPath+"\"+$fileName)
    }