# Import necessary modules
Import-Module Microsoft.Graph
Import-Module MSOnline

# Authenticate to Microsoft Graph
Connect-MgGraph -Scopes "Directory.Read.All"

# Get the list of tenants
$tenants = Get-MgDirectoryTenant

# Store tenant IDs in a list
$tenantIdsList = @()
foreach ($tenant in $tenants) {
    $tenantIdsList += $tenant.Id
}

# Function to get MFA status of users in a tenant
function Get-MFAStatus {
    $MFAStatus = @()
    $users = Get-MsolUser -All

    foreach ($user in $users) {
        $strongAuthMethods = $user.StrongAuthenticationMethods
        $mfaEnabled = $strongAuthMethods.Count -gt 0

        $MFAStatus += [PSCustomObject]@{
            TenantID          = $currentTenantID
            UserPrincipalName = $user.UserPrincipalName
            DisplayName       = $user.DisplayName
            MFAEnabled        = $mfaEnabled
        }
    }

    return $MFAStatus
}

$allTenantsMFAStatus = @()

foreach ($tenantID in $tenantIdsList) {
    $currentTenantID = $tenantID

    # Connect to the tenant
    Connect-MsolService -TenantId $currentTenantID

    # Get MFA status for the current tenant
    $tenantMFAStatus = Get-MFAStatus

    # Add the tenant's MFA status to the overall list
    $allTenantsMFAStatus += $tenantMFAStatus
}

# Export the combined MFA status report to CSV
$allTenantsMFAStatus | Export-Csv -Path "C:\Path\To\Export\AllTenantsMFAStatusReport.csv" -NoTypeInformation