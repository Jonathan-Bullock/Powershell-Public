if (Get-Module -ListAvailable -Name Hyper-V){
    $udf29 = ((Get-VM).count | Out-String -Width 250)
    Set-ItemProperty "HKLM:\Software\CentraStage" -Name "Custom29$env:usrUDF29" -Value $udf29
    $udf29
    }

