# Path to the text file containing authorized usernames
$authorizedUsersFile = "C:\Users\link\Desktop\authorized_users.txt"

# Read the authorized users from the file
$authorizedUsers = Get-Content $authorizedUsersFile | ForEach-Object { $_.Trim() }

# Get all enabled local users on the system
$localUsers = Get-LocalUser | Where-Object { $_.Enabled -eq $true } | Select-Object -ExpandProperty Name

# Find unauthorized users
$unauthorizedUsers = $localUsers | Where-Object { $authorizedUsers -notcontains $_ }

# Output and disable unauthorized users
if ($unauthorizedUsers.Count -gt 0) {
    Write-Host "Unauthorized users found and will be disabled:"
    foreach ($user in $unauthorizedUsers) {
        Write-Host "Disabling user: $user"
        try {
            Disable-LocalUser -Name $user
        } catch {
            Write-Warning "Failed to disable user: $user. Error: $_"
        }
    }
} else {
    Write-Host "All users are authorized."
}

# Optional: Export unauthorized users to a report file
$unauthorizedUsers | Out-File "C:\Users\link\Desktop\findings.txt"