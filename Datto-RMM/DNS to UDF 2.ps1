$udf2 = ((Get-DnsClientServerAddress | Where-Object {$_.ServerAddresses -notlike "fec0:0:0:ffff::*"}).serveraddresses| Out-String -Width 250)
Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom2$env:usrUDF2" -Value $udf2
$udf2