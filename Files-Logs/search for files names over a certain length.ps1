# Define the root directory to start the search
$rootDirectory = ".\"

# Get all files under the specified directory and its subdirectories
Get-ChildItem -Path $rootDirectory -Recurse -File | Where-Object {
    # Check if the full path of the file exceeds 200 characters
    ($_.FullName.Length -gt 250)
} | ForEach-Object {
    # Output the full path of each file that meets the criteria
    $_.FullName
}
