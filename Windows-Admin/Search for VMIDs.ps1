$VMID = $env:VMID #enter VM serial number here 
If (!(Get-VM).vmId -eq $VMID){Write-error "VMID was not found on this host"}
else {Write-Warning "VMID was found on this host: $($VMID)"}

write-host "All VMs: "
(Get-VM).vmId
