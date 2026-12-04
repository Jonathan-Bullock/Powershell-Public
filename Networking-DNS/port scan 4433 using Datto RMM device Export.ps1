# Import the CSV file
$Devices = Import-Csv .\downloads\DeviceDetailsExport.csv

# Group devices by External IP Address without including the devices themselves
$Sites = $Devices | Group-Object -Property 'Ext IP Addr' -NoElement

# Prepare an output array
$results = @()

# Iterate through each site
foreach ($site in $Sites) {
    # Test network connection to each site using the external IP (site.Name contains the IP)
    $testResult = Test-NetConnection -ComputerName $site.Name -Port 4433
    
    # Collect the result in a custom object
    $results += [PSCustomObject]@{
        IPAddress = $site.Name
        PortOpen = $testResult.TcpTestSucceeded
        PingSuccess = $testResult.PingSucceeded
        RoundtripTime = $testResult.PingReplyDetails.RoundTripTime
        SourceAddress = $testResult.SourceAddress
    }
}

# Export the results to a CSV file
$results | Export-Csv -Path "4433audit.csv" -NoTypeInformation