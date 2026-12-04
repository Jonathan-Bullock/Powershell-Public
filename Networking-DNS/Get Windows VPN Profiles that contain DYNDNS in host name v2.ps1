if ((Get-VpnConnection).ServerAddress -contains "dyndns"){
    Write-Error "VPN Uses DYNDNS Address"
    #exit 1 #exit with error status
}

hostname