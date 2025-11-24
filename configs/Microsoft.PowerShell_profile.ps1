Import-Module -Name Terminal-Icons
oh-my-posh --init --shell pwsh --config $env:USERPROFILE\ohmyposhv3-v2.json | Invoke-Expression

function Set-PoshGitStatus {
    $global:GitStatus = Get-GitStatus
    $env:POSH_GIT_STRING = Write-GitStatus -Status $global:GitStatus
}

New-Alias -Name 'Set-PoshContext' -Value 'Set-PoshGitStatus' -Scope Global -Force


Set-Location "c:\Stash\AvivaDigital"

function AD { Set-Location "c:\Stash\AvivaDigital" }

function gco { git checkout $args }

function gpm { git pull origin master }

function gp { git pull origin $args}
