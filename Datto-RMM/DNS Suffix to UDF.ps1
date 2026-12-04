$string = (Get-DnsClient)
$string = (($string.ConnectionSpecificSuffix) -join , "").Trim(" ")
$string
Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom20$env:usrUDF20" -Value $string