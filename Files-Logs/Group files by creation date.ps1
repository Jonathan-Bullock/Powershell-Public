# Define the source directory where the files are located
$sourceDir = "C:\temp"

# Verify if the source directory exists
if (-Not (Test-Path $sourceDir)) {
    Write-Error "Source directory does not exist: $sourceDir"
    exit
}

# Get all files in the source directory
$files = Get-ChildItem -Path $sourceDir -File

# Loop through each file
foreach ($file in $files) {
    # Get the creation date of the file
    $creationDate = $file.CreationTime
    $dateFolderName = $creationDate.ToString("yyyy-MM-dd")
    $file.CreationTime
    
    # Create the destination directory path
    $destDir = Join-Path -Path $sourceDir -ChildPath $dateFolderName
    
    # Create the destination directory if it does not exist
    if (-Not (Test-Path $destDir)) {
        New-Item -Path $destDir -ItemType Directory | Out-Null
    }
    
    # Move the file to the destination directory
    $destFilePath = Join-Path -Path $destDir -ChildPath $file.Name
    Move-Item -Path $file.FullName -Destination $destFilePath
}

Write-Output "Files have been successfully organized by creation date."