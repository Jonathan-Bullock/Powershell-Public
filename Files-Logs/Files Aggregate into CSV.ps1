#Set path for working directory
$path = "$env:USERPROFILE\Downloads\SMTP_Logs"
#output file
$fileName = 'Aggregate.csv'

#Recusrive search for all file names
cd $path
$files = dir -Path $path -Filter *.txt -Recurse | %{$_.FullName}
$fileName = 'Aggregate.csv'


foreach ($file in $files){
    Get-Content -Path $file >> 'Aggregate.csv'
}
