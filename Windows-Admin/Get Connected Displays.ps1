#this primarly work for HP screens since not all devices report hardware information the same.

$screens = Get-WmiObject WmiMonitorID -Namespace root\wmi | Select-Object @{
    l="Manufacturer";e={[System.Text.Encoding]::ASCII.GetString($_.ManufacturerName)}
}, @{
    l="Model";e={[System.Text.Encoding]::ASCII.GetString($_.UserFriendlyName)}
}, @{
    l="SerialNumber";e={[System.Text.Encoding]::ASCII.GetString($_.SerialNumberID)}
}

($screens | ft model -HideTableHeaders | Sort-Object -Unique).ToString() -join ", "