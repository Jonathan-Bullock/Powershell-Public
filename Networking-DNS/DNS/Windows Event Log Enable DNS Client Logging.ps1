wevtutil set-log "Microsoft-Windows-DNS-Client/Operational" /e:true
wevtutil get-log 'Microsoft-Windows-DNS-Client/Operational'
sleep 5
if ((Get-WinEvent -ListLog 'Microsoft-Windows-DNS-Client/Operational').RecordCount -eq 0) {Write-Error "DNS Logging is disabled"}


wevtutil set-log "Microsoft-Windows-DNS-Client/Operational" /e:true /ms:104857600