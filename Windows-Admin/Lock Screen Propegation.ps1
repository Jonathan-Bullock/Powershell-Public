#funtion confirms $directoryPath exists and if it doesn't exist it creates it
function Confirm-Path{
    if (Test-Path $directoryPath -PathType Container) {
        Write-Host "$directoryPath Directory exists."
    } else {
        Write-Host "$directoryPath Directory does not exist."
        Write-Host "Creating: $directoryPath"
        New-Item -Path $directoryPath -ItemType "directory"
    }
}

#Copy file from local working directory to $directoryPath
function Write-file {
write-host "copying $fileName to $directoryPath"
copy-item $fileName "$directoryPath"
}

<#Create and copy file from Datto RMM temporary working directory to C:\Scripts before moving to permanent destination
This step is necessary due to timeouts in the file transfer process and permissions for moving a file from a temporary directory to a Windows directory#>
$directoryPath = "C:\Scripts"
$fileName = "lockcreen.jpg"
sleep 5
Confirm-Path
Write-file
#write-file custom function uses relative location so we need to switch to that as a working directory
Set-Location $directoryPath

#permanant file location destination
$directoryPath = "c:\Windows\web\Screen\LockScreen"
Confirm-Path
Write-file

if (!(Test-Path ($directoryPath+"\"+$fileName))){
Write-Error "Failed to Write File"}
#Made by Hatz.ai
# Define the path to your desired lock screen image
$imagePath = "C:\Scripts\lockcreen.jpg"

# Ensure the image exists
if (!(Test-Path $imagePath)) {
    Write-Host "The specified image does not exist."
    exit
}

# Get the current registry path for the lock screen image
$registryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\PersonalizationCSP"

# Check if the PersonalizationCSP path exists, if not, create it
if (-not (Test-Path $registryPath)) {
    New-Item -Path $registryPath -Force
}

# Set the image as the lock screen background
Set-ItemProperty -Path $registryPath -Name "LockScreenImageStatus" -Value 1
Set-ItemProperty -Path $registryPath -Name "LockScreenImagePath" -Value $imagePath

Write-Host "Lock screen image updated successfully."