#need this error action behavior to supress errors for non authoritivate responses for DNS which should not impact Exit Codes
#trying to redirect/Pipe to $Null instead
#$ErrorActionPreference= 'silentlycontinue'
$DNSProviders = (nslookup myip.dnsfilter.com 2>$null | Select-String "Server:").tostring().substring(9)

if ($DNSProviders -like '*dnsfilter*') {
    $udf16 = "DNS Filter"
    write-host '<-Start Result->'
 		write-host "STATUS=DNS provider is DNS Filter. Using Server: $DNSProviders"
 	write-host '<-End Result->'
	Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom16$env:usrUDF16" -Value $udf16
 	exit 0
} else {
    $udf16 = $DNSProviders
    write-host '<-Start Result->'
 		write-host "STATUS=DNS Provider is not DNS Filter. Current Provider: $DNSProviders"
 	write-host '<-End Result->'
	Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom16$env:usrUDF16" -Value $udf16
 	exit 1
}
