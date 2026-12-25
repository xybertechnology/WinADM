# Console/Application Window Tweaks
$Host.UI.RawUI.WindowTitle = "WinADM"

# Introduction
$Title = "`n=== WinADM: Windows Active Directory Management ===`n"
Write-Host $Title

# PreRequisite Verification
Write-Host "Checking For `"ActiveDirectory`" Module on $env:ComputerName"
Add-WindowsCapability -Online -Name Rsat.ActiveDirectory.DS-LDS.Tools~~~~0.0.1.0 -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path C:\ -Name "temp" -ErrorAction SilentlyContinue

# Build Transcript File for Proper Audits
$userID = $env:USERNAME
$hostComputer = $env:ComputerName
$dateTime = Get-Date -Format "MM.dd.yy-(hh.mm tt)"
$fileName = "WinADMLog-$userID-$hostComputer-$dateTime`.txt"
$auditFile = New-Item -ItemType File -Path "C:\temp" -Name $fileName -ErrorAction SilentlyContinue
$logPath = "C:\temp\$fileName"

# Get Hostnames From File Or User (IF/IF-ELSE PowerShell Equivalent)
# Prevent infinite looping
$loop = $true

While ($loop) {

Write-Host "(1) Read From File?`n(2) Paste Directly Into Console?`n`n"
$select = Read-Host "Enter `'1`' or `'2`'"

switch ($select) {
    "1" { 
    Write-Host "`nInput Filepath (ONLY .txt FILES ARE ACCEPTED):"
    $rawInput = Read-Host
    $filepath = $rawInput.split("`"")
    $Filepath = $Filepath.Split("", [System.StringSplitOptions]::RemoveEmptyEntries)
    Write-Host "`nReading $Filepath...`n`n"
    $Hostnames = Get-Content -Path $Filepath
    $Hostnames = $Hostnames.Trim()
    Write-Host "Found Hostnames:"
    $Hostnames
    $loop = $false
    }
    "2" { 
    Write-Host "`nPaste Hostnames Below:"
    $List = Read-Host
    $Hostnames = $List.Split("", [System.StringSplitOptions]::RemoveEmptyEntries)
    Write-Host "`nComputers:"
    $Hostnames
    $loop = $false
    }
    default { 
    "`nERROR 0x01: Invalid Selection...`n"
    continue
    }
}
}

Start-Transcript -Path $logPath -Append

Write-Host "`nSyncing with $env:UserDNSDomain`...`n`nPlease Wait..."

$Hostnames | ForEach-Object -Process {
$Hostname = $_
Get-ADComputer -Identity $Hostname | Select-Object -Property Name, DNSHostName, DistinguishedName, ObjectClass, SID

# Building A User Prompt Window
$Title = "Delete Object in Active Directory"
$Prompt = "Delete $Hostname`?"
$Choices = @(
    [System.Management.Automation.Host.ChoiceDescription]::new("&Yes"),
    [System.Management.Automation.Host.ChoiceDescription]::new("&No")
)
$Default = 1  # index of default choice
$UIWindow = $host.UI.PromptForChoice($Title, $Prompt, $Choices, $Default)

switch ($UIWindow) {
    0 { 
    Write-Host "Deleting $Hostname...`n"
    Remove-ADComputer -Identity $Hostname -Confirm:$false
    Write-Host "$Hostname Deleted Successfully!`n"
    }
    1 { 
    Write-Host "Operation Cancelled`n"
    }
}
}

Stop-Transcript

Write-Host "`nPress the `'Enter`' key to exit the program"
Read-Host