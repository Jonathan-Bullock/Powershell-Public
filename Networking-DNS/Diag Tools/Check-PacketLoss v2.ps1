#Check for Physical link connection failures
Write-Host "Physical Link Stats: "
$Addapters = Get-NetAdapterStatistics | select Name,OutboundDiscardedPackets,OutboundPacketErrors
#$Addapter = $Addapters | Where-Object -Property Name -EQ "Wi-Fi" #Used for Line by line testing

foreach ($Addapter in $Addapters) {
            $stats = Get-NetAdapterStatistics -Name $adapter.Name

            # Total packets handled (inbound + outbound)
            $totalPackets = $stats.ReceivedUnicastPackets + $stats.SentUnicastPackets +
                            $stats.ReceivedBroadcastPackets + $stats.SentBroadcastPackets +
                            $stats.ReceivedMulticastPackets + $stats.SentMulticastPackets

            # Total errors (discarded/erroneous packets)
            $totalErrors = $stats.InboundPacketErrors + $stats.OutboundPacketErrors +
                           $stats.ReceivedDiscardedPackets + $stats.SentDiscardedPackets

            # Error rate as percentage (proxy for packet loss)
            $errorRatePercent = if ($totalPackets -gt 0) { ($totalErrors / $totalPackets) * 100 } else { 0 }

            # Prepare result object
            $result = [PSCustomObject]@{
                AdapterName      = $adapter.Name
                TotalPackets     = $totalPackets
                TotalErrors      = $totalErrors
                ErrorRatePercent = $errorRatePercent
                Timestamp        = Get-Date
            }

            # Alerts (can be customized)
            if ($errorRatePercent -gt 1) {
                Write-Warning "$($adapter.Name): Error Rate (Packet Loss Proxy) is greater than 1% ($errorRatePercent%)"
            }
            if ($errorRatePercent -gt 4) {
                Write-Error "$($adapter.Name): Error Rate (Packet Loss Proxy) is greater than 4% ($errorRatePercent%)"
            }

            $results}