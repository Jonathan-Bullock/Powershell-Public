# Define the length of the random string
$length = 12

# Function to generate a random character
function Get-RandomCharacter {
    $characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()'
    $randomIndex = Get-Random -Minimum 0 -Maximum $characters.Length
    return $characters[$randomIndex]
}

# Generate a random string
$randomString = -join (1..$length | ForEach-Object { Get-RandomCharacter })

# Convert the random string to a secure string
$secureString = ConvertTo-SecureString -String $randomString -AsPlainText -Force

# Display the random string (for demonstration purposes)
Write-Host "Random String: $randomString"

# Display the secure string (for demonstration purposes)
Write-Host "Secure String: $secureString"


function Get-RandomString {
    # Define the length of the random string
    $length = (Get-Random -Minimum 8 -Maximum 21)

    # Function to generate a random character
    function Get-RandomCharacter {
        $characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()'
        $randomIndex = Get-Random -Minimum 0 -Maximum $characters.Length
        return $characters[$randomIndex]
    }
    # Generate a random string
    $randomString = -join (1..$length | ForEach-Object { Get-RandomCharacter })
return $randomString
}


for($i=1; $i -le 10000; $i++){
net user support (Get-RandomString)
}