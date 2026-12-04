$targets = @("192.168.1.1", "google.com", "example.org")

foreach ($target in $targets) {
    # Test the connection using Test-NetConnection
    $testResult = Test-NetConnection -ComputerName $target
    #$testResult
    if ($testResult.PingSucceeded -eq $false) {Write-Host $testResult | FT}
}