# Path to the text file containing authorized admin usernames
$authorizedAdminsFile = "C:\Path\To\authorized_admins.txt"

# Read authorized admin usernames from the file
$authorizedAdmins = Get-Content $authorizedAdminsFile | ForEach-Object { $_.Trim() }

# Get current members of the local Administrators group
$adminGroupMembers = Get-LocalGroupMember -Group "Administrators"

foreach ($member in $adminGroupMembers) {
    $username = $member.Name.Split('\')[-1]  # Extract username from DOMAIN\Username or COMPUTERNAME\Username

    # Skip the built-in Administrator account
    if ($username -eq "Administrator") {
        Write-Host "Skipping built-in Administrator account."
        continue
    }

    # Remove user if not in the authorized list
    if ($authorizedAdmins -notcontains $username) {
        try {
            Remove-LocalGroupMember -Group "Administrators" -Member $member.Name
            Write-Host "Removed unauthorized admin: $username"
        } catch {
            Write-Warning "Failed to remove $username. Error: $_"
        }
    }
}
