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
#>


# Inform user about action
Write-Host "Start logging..." -ForegroundColor Cyan

# Add lines to fake log
for ($i = 0; $i -lt 500; $i++){
  # Create time stamp
  $timeStamp = $(Get-Date -Format 'yyyy-MM-dd hh:mm:ss')

  # Adding formatted line with line number and leading zeros
  Add-Content -Path ".\testLog.log" -Value ("[LOG] {0} Adding line {1:D3} to log" -f $timeStamp, ($i+1)) -PassThru

  # Pausing line addition 
  Start-Sleep -Seconds 2
}

# Inform user about end of action
Write-Host "Finished logging" -ForegroundColor DarkYellow

