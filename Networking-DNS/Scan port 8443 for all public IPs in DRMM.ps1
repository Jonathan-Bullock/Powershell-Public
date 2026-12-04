<#
The below imports a CSV and selects the ports for the clients devices then groups them by their public IP 
then Scans port 8443 for all public IPs and outputs a CSV 8443audit.csv to the current working directory.
#>

$Devices = Import-Csv .\downloads\Devices.csv #Default name and location of Datto RMM device export
$Sites = $Devices  | Group-Object -Property 'External IP' -NoElement | Where-Object {$_.Count -gt 1}

foreach ($site in $sites) {
Test-NetConnection -Port 8443 -ComputerName $site.Name | ft >> 8443audit.csv
}


$Sites.externalip