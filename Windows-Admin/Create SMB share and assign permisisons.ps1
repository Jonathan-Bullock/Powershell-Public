#new directory
New-Item -Path "C:\SharedFolder" -ItemType Directory

#create the file share
New-SmbShare -Name "MyShare" -Path "C:\SharedFolder" -FullAccess "Everyone"

Grant-SmbShareAccess -Name "MyShare" -AccountName "DOMAIN\User" -AccessRight Full -Force


# Create a new directory
New-Item -Path "C:\SharedFolder" -ItemType Directory

# Create the file share
New-SmbShare -Name "MyShare" -Path "C:\SharedFolder" -FullAccess "Everyone"

# Set specific permissions (optional)
Grant-SmbShareAccess -Name "MyShare" -AccountName "DOMAIN\User" -AccessRight Full -Force

#Belive this was collected from Google AI
