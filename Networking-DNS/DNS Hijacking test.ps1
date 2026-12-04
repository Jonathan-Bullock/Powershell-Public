$fakeserver = '5.5.5.5' #This should be NOT valid DNS server
$validhost = 'google.com' #This should be a valid domain for DNS lookup
Write-Host 'Testing for DNS hijacking' 
Try { 
    #attempt to resolve google.com using a known invalid dns server, which should timeout
    Resolve-DnsName -Server $fakeserver -QuickTimeout -DnsOnly -Name $validhost -ErrorAction Stop
    write-host '<-Start Result->' 
    Write-Host "DNS Hijacking detected -- Xfinity SecurityEdge or similar"
    write-host '<-End Result->' 
    $exitcode = 1
} Catch [System.ComponentModel.Win32Exception] { 
    #timeout occurred, this is good 
    If ($Error[0].FullyQualifiedErrorId.Substring(0,13) -eq "ERROR_TIMEOUT") {
        write-host '<-Start Result->'
        Write-Host "DNS Hijacking NOT detected"
        write-host '<-End Result->'  
        $exitcode = 0
    } Else { 
        write-host '<-Start Result->'
        Write-Host $Error[0].FullyQualifiedErrorId
        write-host '<-End Result->'  
        $exitcode = 2
    }
} Catch { 
    write-host '<-Start Result->'
    Write-Host $Error[0].Exception.GetType().FullName 
    Write-Warning "An unknown error occurred"
    write-host '<-End Result->'  
    $exitcode = 2
} Finally { 
    Write-Host 'Done detecting hijacking' 
    Exit $exitcode 
}