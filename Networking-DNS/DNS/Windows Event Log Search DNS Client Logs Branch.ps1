<#
Requires that DNS Client Event logging has previously been enabled.

###Enable Windows Client DNS Logging
wevtutil set-log "Microsoft-Windows-DNS-Client/Operational" /e:true
wevtutil get-log 'Microsoft-Windows-DNS-Client/Operational'
sleep 5
Get-WinEvent -ListLog 'Microsoft-Windows-DNS-Client/Operational'
#>
if ((Get-WinEvent -ListLog 'Microsoft-Windows-DNS-Client/Operational').RecordCount -eq 0) {Write-Error "DNS Logging is disabled"}

# Define the domain to search for
$domain = $env:DomainDNS
Write-host "Starting Windows DNS Event search for:"
$env:DomainDNS
# Get Current Date
$currentDate = Get-Date
$formattedDate = $currentDate.ToString("yyyy-MM-dd-HH-mm-ss")

# Get the hostname and IP address of the current device
$hostname = $env:COMPUTERNAME
$ipAddress = (Get-NetIPAddress -AddressFamily IPv4 |
    Where-Object { $_.InterfaceAlias -notlike "*Loopback*" -and $_.IPAddress -notlike "169.*" }
).IPAddress | Select-Object -First 1

# Collect events of interest
$eventIDs = @(3006, 3009, 3018)
$events = Get-WinEvent -LogName "Microsoft-Windows-DNS-Client/Operational" -FilterXPath "*[System[EventID=3006 or EventID=3009 or EventID=3018]]"

# Filter for the specified domain
$filteredEvents = $events | Where-Object { $_.Message -like "*$domain*" }

# Parse events into structured data
$parsedEvents = $filteredEvents | ForEach-Object {
    $eventType = switch ($_.Id) {
        3006 { "Query Issued" }
        3009 { "Query Completed" }
        3018 { "Resolution Info" }
        default { "Other" }
    }

    [PSCustomObject]@{
        TimeCreated = $_.TimeCreated
        EventID     = $_.Id
        EventType   = $eventType
        Domain      = $domain
        Message     = $_.Message
        Hostname    = $hostname
        IPAddress   = $ipAddress
    }
}

if ($parsedEvents.Count -gt 0){Write-Error "event count is greater than Zero" -}

# Export to CSV
$csvFilePath = "dns_events_$formattedDate.csv"
$parsedEvents | Export-Csv -Path $csvFilePath -NoTypeInformation

Write-Output "Filtered DNS client events have been exported to $csvFilePath."
