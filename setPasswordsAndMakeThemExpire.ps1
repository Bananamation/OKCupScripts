# Define the new password
$newPassword = "P@ssw0rd123!"  # Change this to a secure password

# Get the currently logged-in user
$currentUser = $env:USERNAME

# Get all local users
$users = Get-LocalUser | Where-Object { $_.Enabled -eq $true -and $_.Name -ne $currentUser }

# Loop through each user and set the password
foreach ($user in $users) {
    try {
        $securePassword = ConvertTo-SecureString $newPassword -AsPlainText -Force
        Set-LocalUser -Name $user.Name -Password $securePassword
        Write-Host "Password set for user: $($user.Name)"
    } catch {
        Write-Warning "Failed to set password for user: $($user.Name). Error: $_"
    }
}

# Loop through each user and set password to expire
foreach ($user in $users) {
    try {
        # Set password to expire
        Set-LocalUser -Name $user.Name -PasswordNeverExpires $false
        Write-Host "Password expiration enabled for user: $($user.Name)"
    } catch {
        Write-Warning "Failed to update user: $($user.Name). Error: $_"
    }
}

Read-Host