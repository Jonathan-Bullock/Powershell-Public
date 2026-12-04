Get-WmiObject -Class Win32_DiskDrive | Select-Object DeviceID, Model, Manufacturer, MediaType, Size

Get-WmiObject -Class Win32_LogicalDisk | Select-Object DeviceID, VolumeName, Size, FreeSpace, @{Label="UsedSpace(GB)";Expression={[math]::round(($_.Size - $_.FreeSpace) / 1GB, 2)}}

Get-Counter -Counter '\PhysicalDisk(*)\% Disk Time'


(Get-Disk).HealthStatus