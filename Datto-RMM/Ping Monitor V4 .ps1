# Initialize the result as an empty array
$testResults = @()

# List of devices to test connectivity
$Devices = @("192.168.1.1", "google.com", "example.org")

# Iterate over each device
foreach ($Device in $Devices) {
    # Perform the network connection test
    $result = Test-NetConnection -ComputerName $Device | Select-Object -Property ComputerName, PingSucceeded
    # Append the result to the array
    $testResults += $result
}

# Convert the results to a string for display
$formattedResults = $testResults | ForEach-Object { "$($_.ComputerName): $($_.PingSucceeded)" }

# Join the results with commas and print
$finalResult = [string]::Join(", ", $formattedResults)

if($finalResult -contains "False") {
    write-host '<-Start Result->' #Error Status
 	  write-host "One of The IPS marked to be monitored at this site is showing as down. Monitored IP Status: "
    write-host $finalResult
 	  write-host '<-End Result->'
 	#exit 0
        } 
  else {
	write-host '<-Start Result->'#success Status
    write-host "All Host status is showing as good:"
 	write-host $finalResult
 	write-host '<-End Result->'
 	#exit 1
        }
