copy-Item -path ".\prnms003.inf_x86_83cc8b9203d6d5f2.zip" -Destination "C:\Windows\System32\DriverStore\FileRepository"
cd 'C:\Windows\System32\DriverStore\FileRepository'
Expand-Archive .\prnms003.inf_x86_83cc8b9203d6d5f2.zip

Add-PrinterDriver -Name "HP LaserJet M1530 MFP Series PCL 6"
Add-PrinterPort -Name "<Printer IP>" -PrinterHostAddress "<Printer IP>"
Add-Printer -Name "<Display name>" -DriverName "HP LaserJet M1530 MFP Series PCL 6" -PortName "<Printer IP>"