<#

Why this script?
----------------

In a course preview for PowerShell scripting a CmdLet was discussed that reads log file updates in realtime and
prints them to the terminal.

This current script below simulates the logging of any process and adds new lines to a file over time.
To check the logging in real time, open up a terminal in the current directory and type 'pwsh' to start Core PowerShell.

Start the script below and type the following CmdLet into your recently opened external powershell to see the script working:

Get-Content .\testLog.log -Tail 5 -Wait

The output in the external powershell gets updated as the powershell below does. It always should just print the last few lines.

INFO:
The testLog.log file should not be tracked on git. It will get permanently updated just with numbered lines 
while testing, so it won't make sense.

#>

# +-------------+
# | TEST-LOGGER |
# +-------------+

# Cleans the terminal
Clear-Host

# Setting log path variable
$logPath = ".\testLog.log"

#  If log file already exists --> remove
if (Test-Path $logPath) {
  Remove-Item $logPath -Force
}

# Delay to see file deletion if exists already
Start-Sleep -Seconds 2

# Creates log file silently
New-Item -Path $logPath -ItemType File | Out-Null

# Inform user about log file
Write-Host "Log file created/cleared successfully." -ForegroundColor Green

# Just for spawning terminal messages clearly one after another
Start-Sleep -Seconds 2

# Informing any watching user about upcoming action
Write-Host "Logging starts now..." -ForegroundColor Cyan
Add-Content -Path $logPath -Value "Logging starts now..."

# Setting the maximum line count
$maxCount = 300

# Add lines to fake log
for ($i = 0; $i -lt $maxCount; $i++) {
  # Create time stamp in 24h format
  $timeStamp = $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

  # Adding formatted line with line number and leading zeros
  Add-Content -Path $logPath -Value ("[LOG] {0} Line {1:D3} was added to log" -f $timeStamp, ($i + 1)) -PassThru

  # Feels more natural like a real log
  $randomMiliSecs = Get-Random -Minimum 10 -Maximum 2000

  # Pausing line addition 
  Start-Sleep -Milliseconds $randomMiliSecs
}

# Inform user about end of action
Write-Host "Finished logging" -ForegroundColor Cyan
Add-Content -Path $logPath -Value "Finished logging"