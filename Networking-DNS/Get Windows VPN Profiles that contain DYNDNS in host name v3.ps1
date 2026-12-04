#Used for Mass check to see if any devices have a VPN profile that uses a DYNDNS address to fix devices impacted by mass outage

if ((Get-VpnConnection).ServerAddress -like "*dyndns*"){
    echo "VPN Uses DYNDNS Address"
}
else {exit 1} #exit with error status

hostname