Install-Module -Name SNMP
Get-SnmpData -IP "<PRINTER_IP>" -OID "1.3.6.1.2.1.43.10.2.1.4.1.1" -Community "<SNMP_COMMUNITY>" -UDPport 161 -Version V1 -TimeOut 200
