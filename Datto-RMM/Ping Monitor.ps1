if (Test-NetConnection "<NVR_IP_OR_HOST>"){
    #Echo No-Error
    write-host '<-Start Result->'
 	write-host "STATUS=Ping to NVR is good"
 	write-host '<-End Result->'
 	#exit 1
 }else{
    #echo Error
    write-host '<-Start Result->'
 	write-host "STATUS=Not able to Ping NVR from $(hostname)"
 	write-host '<-End Result->'
	#exit 0
}