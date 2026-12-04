SentinelOneInstaller_windows_64bit_v22_1_5_11025.exe -c -t $env:usrS1Token

while ((Get-Process cwcef).count){
sleep 10
echo 10
}