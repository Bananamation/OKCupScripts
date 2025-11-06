# --- Enable Windows Defender ---

# Check if Windows Defender service is running
$defenderService = Get-Service -Name "WinDefend" -ErrorAction SilentlyContinue

if ($defenderService -eq $null) {
    Write-Warning "Windows Defender service not found. It may be disabled by Group Policy or replaced by another antivirus."
} elseif ($defenderService.Status -ne 'Running') {
    try {
        Start-Service -Name "WinDefend"
        Write-Host "Windows Defender service started."
    } catch {
        Write-Warning "Failed to start Windows Defender. Error: $_"
    }
} else {
    Write-Host "Windows Defender is already running."
}

# Enable real-time protection
try {
    Set-MpPreference -DisableRealtimeMonitoring $false
    Write-Host "Real-time protection enabled."
} catch {
    Write-Warning "Failed to enable real-time protection. Error: $_"
}

# --- Enable Windows Firewall ---

try {
    Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True
    Write-Host "Windows Firewall has been enabled for all profiles."
} catch {
    Write-Warning "Failed to enable Windows Firewall. Error: $_"
}