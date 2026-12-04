ipconfig /all | Out-File ("c:\DHCPenabled$(get-date -Format yyyyMMdd-HH-mm).txt")
ipconfig /all
$netAdapters = (Get-NetAdapter).Name

foreach ($adapter in $netAdapters) {
    netsh interface ip set address name="$adapter" source=dhcp
    netsh interface ip set dns name="$adapter" source=dhcp
}
