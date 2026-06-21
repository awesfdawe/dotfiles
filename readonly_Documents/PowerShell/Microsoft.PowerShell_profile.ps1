# Modules
Import-Module CompletionPredictor -ErrorAction SilentlyContinue
Import-Module Terminal-Icons -ErrorAction SilentlyContinue
Import-Module scoop-completion -ErrorAction SilentlyContinue
Import-Module posh-git -ErrorAction SilentlyContinue

# PSReadLine
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -BellStyle None
Set-PSReadLineOption -HistorySearchCursorMovesToEnd

Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# StarShip prompt
&starship init powershell | Invoke-Expression

$global:CurrentTerminalTheme = $null

$global:Catppuccin = @{
    Macchiato = @{
        Command          = "#8aadf4" # Blue
        Parameter        = "#ee99a0" # Maroon
        String           = "#a6da95" # Green
        Variable         = "#cad3f5" # Text
        Number           = "#f5a97f" # Peach
        Type             = "#eed49f" # Yellow
        Operator         = "#91d7e3" # Sky
        Comment          = "#939ab7" # Overlay2 
        Default          = "#cad3f5" # Text
        Keyword          = "#8aadf4" # Blue
        Member           = "#c6a0f6" # Mauve
        Error            = "#ed8796" # Red
        InlinePrediction = "#6e738d" # Overlay0
    }
    Latte     = @{
        Command          = "#1e66f5" # Blue
        Parameter        = "#e64553" # Maroon
        String           = "#40a02b" # Green
        Variable         = "#4c4f69" # Text
        Number           = "#fe640b" # Peach
        Type             = "#df8e1d" # Yellow
        Operator         = "#04a5e5" # Sky
        Comment          = "#7c7f93" # Overlay2 
        Default          = "#4c4f69" # Text
        Keyword          = "#1e66f5" # Blue
        Member           = "#8839ef" # Mauve
        Error            = "#d20f39" # Red
        InlinePrediction = "#acb0be" # Surface2
    }
}
function Update-Terminal-Theme {
    $LightTheme = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize", "AppsUseLightTheme", 1)
    
    $targetThemeName = if ($LightTheme -eq 0) { "Macchiato" } else { "Latte" }

    if ($global:CurrentTerminalTheme -eq $targetThemeName) { return }

    $global:CurrentTerminalTheme = $targetThemeName
    $colors = $global:Catppuccin[$targetThemeName]

    Set-TerminalIconsTheme -ColorTheme "Catppuccin$targetThemeName"

    Set-PSReadLineOption -Colors @{
        Command            = $colors.Command
        Parameter          = $colors.Parameter
        String             = $colors.String
        Variable           = $colors.Variable
        Number             = $colors.Number
        Type               = $colors.Type
        Operator           = $colors.Operator
        Comment            = $colors.Comment
        ContinuationPrompt = $colors.Comment
        Keyword            = $colors.Keyword
        Default            = $colors.Default
        Member             = $colors.Member
        Error              = $colors.Error
        InlinePrediction   = $colors.InlinePrediction
    }
}

function Invoke-Starship-PreCommand {
    Update-Terminal-Theme
}

# Aliases
Set-Alias -Name grep -Value Select-String

## git
function g { git @args }

# Scoop search hook
if (Get-Command scoop-search -ErrorAction SilentlyContinue) {
    &scoop-search --hook | Invoke-Expression
}