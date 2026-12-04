Install-Module -Name Pscx

# Replace the values below with your printer's IP address and SNMP community string
$printerIP = "<PRINTER_IP>"
$communityString = "<SNMP_COMMUNITY>"

# The SNMP OID for the page count of a printer
$oidPageCount = "1.3.6.1.2.1.43.10.2.1.4"

# Use the Get-SNMPObject function to retrieve the page count
$pageCount = (Get-SNMPObject -ip $printerIP -community $communityString -OID $oidPageCount).Value

# Output the page count
Write-Output "Page count: $pageCount"