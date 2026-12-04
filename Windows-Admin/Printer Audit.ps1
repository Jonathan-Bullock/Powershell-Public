
$filter =   'Fax', 
            'Microsoft XPS Document Writer',
            'Microsoft Print to PDF',
            'OneNote (Desktop)'
$printer = get-printer *
$FilteredPrinters = $printer | where-object  {$_.Name -notin $filter}
$mappedPrinters = $FilteredPrinters | ft Printers, name -HideTableHeaders
###################Get ports with TCP IP TYPE######################
$printer = Get-PrinterPort *
$FilteredPrinters = $printer | where-object -Property Description -Like *TCP* #Note Only ports that are of the Typc TCP
$printerAddresses = $FilteredPrinters | ft printerhostaddress -HideTableHeaders
##################Get Drivers############################
$filter =   'Fax', 
            'Microsoft XPS Document Writer',
            'Microsoft Print to PDF',
            'OneNote (Desktop)'
$printer = Get-PrinterDriver *
$FilteredPrinters = $printer | where-object  -Property Manufacturer -NotLike Microsoft
$installedPrintDrivers = $FilteredPrinters | ft Drivers, name -HideTableHeaders
cls
$udf9 = ($mappedPrinters + $printerAddresses + $installedPrintDrivers) | out-string
Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom9$env:usrUDF9" -Value $udf9