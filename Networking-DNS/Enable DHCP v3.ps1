ipconfig /all | Out-File ("c:\DHCPenabled$(get-date -Format yyyyMMdd-HH-mm).txt")
ipconfig /all

foreach ($adapter in (Get-NetAdapter).Name) {
    netsh interface ip set address name="$adapter" source=dhcp
    netsh interface ip set dns name="$adapter" source=dhcp
}
