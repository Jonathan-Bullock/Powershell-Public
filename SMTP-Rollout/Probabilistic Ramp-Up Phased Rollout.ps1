# --- CONFIGURATION ---
# Set the date when the deployment window OPENS (0% chance at start of this day)
$StartDate = Get-Date -Date "2026-01-01" 

# Set the date when the deployment MUST happen (100% chance by this day)
$DeadlineDate = Get-Date -Date "2026-05-15"

# --- MAIN LOGIC ---
$CurrentDate = Get-Date

# 1. Check if we are already past the deadline
if ($CurrentDate -ge $DeadlineDate) {
    Write-Host "Current date is past the deadline. Forcing install."
    # CALL YOUR INSTALL FUNCTION HERE
    return
}

# 2. Check if we are before the start date
if ($CurrentDate -lt $StartDate) {
    Write-Host "Current date is before the start date. Exiting."
    return
}

# 3. Calculate the Probability
# Calculate total days in the deployment window
$TotalWindowDays = ($DeadlineDate - $StartDate).TotalDays

# Calculate how many days have passed since start
$DaysPassed = ($CurrentDate - $StartDate).TotalDays

# Calculate percentage (0 to 100)
# [math]::Round ensures we have a whole number
$InstallProbabilityThreshold = [math]::Round(($DaysPassed / $TotalWindowDays) * 100)

# 4. The "Dice Roll"
$RandomRoll = Get-Random -Minimum 0 -Maximum 100

Write-Host "Deployment Logic Status:"
Write-Host "------------------------"
Write-Host "Days Passed:       $([math]::Round($DaysPassed, 2)) of $TotalWindowDays"
Write-Host "Current Chance:    $InstallProbabilityThreshold%"
Write-Host "Random Roll:       $RandomRoll"

# 5. Evaluate
# As time goes on, $InstallProbabilityThreshold gets higher, making it easier for $RandomRoll to be lower than it.
if ($RandomRoll -le $InstallProbabilityThreshold) {
    Write-Host "SUCCESS: Random roll ($RandomRoll) is lower than or equal to threshold ($InstallProbabilityThreshold)."
    Write-Host "Proceeding with install..."
    
    # --- INSERT YOUR INSTALL FUNCTION/CODE HERE ---
    
}
else {
    Write-Host "SKIP: Random roll ($RandomRoll) is higher than threshold ($InstallProbabilityThreshold)."
    Write-Host "Probability trigger not met. Not installing app today."
    return
}