Get-ChildItem -Path 'Computer\HKEY_LOCAL_MACHINE\SOFTWARE\SonicWall\SSL-VPN NetExtender\Standalone' -Recurse | ForEach-Object {
    Write-Host "Key: $($PSItem.Name)"
    Get-ItemProperty -Path $PSItem.PSPath | ForEach-Object {
        Write-Host "    $_"
    }
}

\Computer\HKEY_LOCAL_MACHINE\SOFTWARE\SonicWall\SSL-VPN NetExtender\Standalone\Profiles