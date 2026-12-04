# Set the target host for the traceroute
$targetHost = "google.com"  # Replace with your desired target

# Set the output directory (modify this path as needed)
$outputDir = "C:\TracerouteLogs"  # Ensure this directory exists

# Create the output directory if it doesn't exist
if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir
}

# Run tracert continuously in a loop
while ($true) {
    # Get the current date and time for the filename
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $outputFile = Join-Path $outputDir "tracert_$timestamp.txt"
    
    # Write a timestamp header to the output file
    $header = "Traceroute to $targetHost at $(Get-Date)"
    $header | Out-File -FilePath $outputFile
    
    # Run tracert and append the output to the file
    tracert $targetHost | Out-File -FilePath $outputFile -Append
    
    # Write a separator for readability
    "`n------------------------`n" | Out-File -FilePath $outputFile -Append
    
    # Output to console to show the script is running
    Write-Host "Traceroute completed at $(Get-Date) - Output saved to $outputFile"
    
    # Wait for a specified interval before running again (e.g., 300 seconds = 5 minutes)
    Start-Sleep -Seconds 30
}