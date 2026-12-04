#list of Folder Paths to cleanup
$folders = @("E:\SonicLogs\RCRanson\logs"<#, "E:\SonicLogs\TTSOffice\logs", "E:\SonicLogs\RCWinch\logs"#>)

foreach ($folder in $folders) {
    Get-ChildItem -Path $folder -Recurse | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-90) } | Remove-Item -Force
}
