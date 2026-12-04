function Is-Server {
    $isServer = (Get-CimInstance -ClassName Win32_OperatingSystem).Name.ToString().ToLower() -match "Server"
    if($isServer){Write-Error "Host OS is a server"}
    else {Write-Host "Os is not a Server"}
    }
Is-Server