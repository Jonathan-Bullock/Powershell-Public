"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*" > eicar_test_trigger.txt
curl https://secure.eicar.org/eicar.com > eicar_test_trigger.txt



$i=0
while ($true){sleep .05
(New-Object System.Net.WebClient).DownloadFile("https://secure.eicar.org/eicar.com", "C:\eicar.txt")
$i ++
$i
}