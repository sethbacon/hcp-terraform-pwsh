<#
.SYNOPSIS
    Shows how this module was installed
.DESCRIPTION
    Install-Module and Install-PSResource write a file into the folder of the module, with its version and its repository.
    A module that was built or copied by hand does not have it, and the result is empty.
.EXAMPLE
    Get-ModuleInstallation
.OUTPUTS
    PSCustomObject with the version, the repository and the scope
#>
function Get-ModuleInstallation {
    $file = Join-Path $PSScriptRoot 'PSGetModuleInfo.xml'
    if (-not [System.IO.File]::Exists($file)) { return }
    $info = Import-Clixml -LiteralPath $file
    $shared = if ($IsWindows) { Join-Path $env:ProgramFiles 'PowerShell' } else { '/usr/local/share/powershell' }
    [pscustomobject]@{
        Version    = [version]"$($info.Version)"
        Repository = "$($info.Repository)"
        Scope      = if ("$($info.InstalledLocation)".StartsWith($shared, [System.StringComparison]::OrdinalIgnoreCase)) { 'AllUsers' } else { 'CurrentUser' }
    }
}
