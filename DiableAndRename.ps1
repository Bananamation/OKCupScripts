# New names for the accounts
$newAdminName = "Admin_Disabled"
$newGuestName = "Guest_Disabled"

# Disable and rename Administrator account
try {
    Disable-LocalUser -Name "Administrator"
    Rename-LocalUser -Name "Administrator" -NewName $newAdminName
    Write-Host "Administrator account disabled and renamed to '$newAdminName'"
} catch {
    Write-Warning "Failed to update Administrator account. Error: $_"
}

# Disable and rename Guest account
try {
    Disable-LocalUser -Name "Guest"
    Rename-LocalUser -Name "Guest" -NewName $newGuestName
    Write-Host "Guest account disabled and renamed to '$newGuestName'"
} catch {
    Write-Warning "Failed to update Guest account. Error: $_"
}
