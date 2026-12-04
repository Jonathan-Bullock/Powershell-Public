echo "before job"
ipconfig /all
$netAdapters = (Get-NetAdapter).Name

foreach ($adapter in $netAdapters) {
netsh interface ip add dns name="$adapter" addr=103.247.36.9 index=1
netsh interface ip add dns name="$adapter" addr=103.247.37.9 index=2
}
echo "after job"
ipconfig /all