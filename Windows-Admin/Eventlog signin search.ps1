startDate = (Get-Date).AddHours(-5)
$filterHashTable = @{
    LogName = 'Security'
    Id = 4624, 4634
    StartTime = $startDate
}
$events = Get-WinEvent -FilterHashtable $filterHashTable 


$events | Where-Object -Property Message -Like "*<USERNAME>*" | Export-Csv C:\Logs\signin-audit.csv

$events | Where-Object -Property Message -Like "*<USERNAME>*" | fl *