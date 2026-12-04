$AddressArray = "google.com",
"fox.com"


$result = foreach($address in $AddressArray) {Test-NetConnection $address -Port 443}
$result| Format-Table -AutoSize