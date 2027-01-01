Import-Module -Name Terminal-Icons

function snvm() {
  try {
    $version = Get-Content .nvmrc -ErrorAction Stop
    nvm use $version
  }
  catch {
    nvm use newest
  }
}


if($host.Name -eq "ConsoleHost") {
  Import-Module PSReadLine
}

function forecast {
  Param ( [string]$locatie )
  Invoke-RestMethod https://wttr.in/$locatie
}

function gst {
  git status
}


function Get-Git { & git $args }
Set-Alias -Name g -Value Get-Git

#try {
#  Set-PSReadLineOption -PredictionSource History -ErrorAction Stop
#  Set-PSReadLineOption -PredictionViewStyle ListView -ErrorAction Stop
#  Set-PSReadLineOption -EditMode Windows -ErrorAction Stop
#}
#catch {
#}

Set-Alias -Name touch -Value New-Item
Set-Alias -Name grep -Value Select-String
Set-Alias -Name cp -Value Copy-Item -Option AllScope

#f45873b3-b655-43a6-b217-97c00aa0db58 PowerToys CommandNotFound module

# takes 11 seconds
# Import-Module -Name Microsoft.WinGet.CommandNotFound

oh-my-posh init pwsh --config "$HOME\.poshthemes\cipriangodlike.omp.json" | Invoke-Expression


Invoke-Expression (& { (zoxide init powershell --cmd cd | Out-String) })
fnm env --use-on-cd --shell powershell | Out-String | Invoke-Expression

atuin init powershell | Out-String | Invoke-Expression

Set-PSReadLineKeyHandler -Chord Ctrl+t -ScriptBlock {
    [Microsoft.PowerShell.PSConsoleReadLine]::Insert('atuin resume')
    [Microsoft.PowerShell.PSConsoleReadLine]::AcceptLine()
}
