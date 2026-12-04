#############################################################################
# Capturing a screenshot
#May need to update 2 Directory paths and sleep variables bellow depending on options.
#hope to eventually make these variables 2 user prompts at run time for admin
#script must be run as logged in user since system32 context doesn't have access to display objects for users or is in different context.
#############################################################################
$directoryPath = "C:\Screenlogs"

# Test if the directory exists
if (Test-Path -Path $directoryPath -PathType Container) {
    #Write-Host "The directory $directoryPath already exists."
} else {
    # Create the directory if it doesn't exist
    New-Item -Path $directoryPath -ItemType Directory
    #Write-Host "The directory $directoryPath has been created."
}

$File = "$directoryPath\Powershell.bmp"
Add-Type -AssemblyName System.Windows.Forms
Add-type -AssemblyName System.Drawing
# Gather Screen resolution information
$Screen = [System.Windows.Forms.SystemInformation]::VirtualScreen
$Width = $Screen.Width
$Height = $Screen.Height
$Left = $Screen.Left
$Top = $Screen.Top
while ($true){
  sleep 600
  $File = "C:\temp\$(Get-Date -Format "yyyyMMdd_HHmmss").bmp"
  # Create bitmap using the top-left and bottom-right bounds
  $bitmap = New-Object System.Drawing.Bitmap $Width, $Height
  # Create Graphics object
  $graphic = [System.Drawing.Graphics]::FromImage($bitmap)
  # Capture screen
  $graphic.CopyFromScreen($Left, $Top, 0, 0, $bitmap.Size)
  # Save to file
  $bitmap.Save($File) 
  Write-Output "Screenshot saved to:"
  Write-Output $File
  #############################################################################
}