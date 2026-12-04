$directoryPath = "C:\Scripts"

function Confirm-Path{
    if (Test-Path $directoryPath -PathType Container) {
        Write-Host "$directoryPath Directory exists."
    } else {
        Write-Host "$directoryPath Directory does not exist."
        Write-Host "Creating: $directoryPath"
        New-Item -Path $directoryPath -ItemType "directory"
    }
}
cd $directoryPath
