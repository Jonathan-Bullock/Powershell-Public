#Get Upload Speeds
$output = & cmd /c '.\iperf3.exe -c jolab-iperf.ddns.net -J'
$results = $output | ConvertFrom-Json  
$Sent = [Math]::Round(($results.end.sum_sent.bits_per_second / 1000000), 0)

#Get Download Speeds
$output = & cmd /c '.\iperf3.exe -c jolab-iperf.ddns.net -J --reverse'
$results = $output | ConvertFrom-Json  
$Recieved = [Math]::Round(($results.end.sum_received.bits_per_second / 1000000), 0)

#concat and output the results
$udf = " $($Recieved) / $($Sent) Mbps, Last Test: $(get-date). Fix units" #I don't think the unit conversion is correct
$udf
Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom16$env:usrUDF16" -Value $udf