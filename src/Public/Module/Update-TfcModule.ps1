<#
.SYNOPSIS
    Installs the newest version of this module
.DESCRIPTION
    Updates the TerraformCloud module from the repository that it was installed from, which is usually the PowerShell Gallery.
    The version in use stays installed, and PowerShell uses the new one in the next session. With -WhatIf, it only shows which
    version is the newest. It asks before it installs a new major version, which can break scripts.
.PARAMETER Force
    Installs a new major version without asking
.EXAMPLE
    Update-TfcModule -WhatIf
.EXAMPLE
    Update-TfcModule
.OUTPUTS
    PSCustomObject with the version in use, the newest version, and whether it was installed now
#>
function Update-TfcModule {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $false)]
        [switch]$Force
    )

    $installation = Get-ModuleInstallation
    if (-not $installation) {
        throw 'This module was not installed from a repository, so it cannot update itself. Install it with: Install-Module TerraformCloud -Scope CurrentUser'
    }
    if (-not (Get-Command Update-PSResource -ErrorAction SilentlyContinue)) {
        throw 'Update-TfcModule needs PowerShell 7.4 or later, or the module Microsoft.PowerShell.PSResourceGet. Use instead: Update-Module TerraformCloud'
    }

    $current = $installation.Version
    $newest = [version]"$(@(Find-PSResource -Name TerraformCloud -Type Module -Repository $installation.Repository -ErrorAction Stop)[0].Version)"
    $result = [pscustomobject]@{ CurrentVersion = $current; NewestVersion = $newest; Installed = $false }
    if ($newest -le $current) {
        Write-Verbose "Version $current is the newest"
        return $result
    }

    $changes = 'https://github.com/sethbacon/hcp-terraform-pwsh/blob/main/CHANGELOG.md'
    if ($PSCmdlet.ShouldProcess("TerraformCloud $current", "Install version $newest from $($installation.Repository)")) {
        if ($newest.Major -gt $current.Major -and -not $Force) {
            # Where nobody can answer, the question is an error, after which PowerShell would go on.
            try { $agreed = $PSCmdlet.ShouldContinue("Version $newest is a new major version, which can break scripts that work with $current. What changed: $changes`nInstall it?", 'New major version') }
            catch { throw "Version $newest is a new major version, which can break scripts that work with $current. Use -Force to install it. What changed: $changes" }
            if (-not $agreed) { return $result }
        }
        # The repository is the one that the user installed the module from, so there is no question whether to trust it.
        $result.Installed = [bool](Update-PSResource -Name TerraformCloud -Version "[$newest]" -Repository $installation.Repository -Scope $installation.Scope -TrustRepository -PassThru -Confirm:$false -ErrorAction Stop)
        Write-Warning "This session still uses version $current. Open a new one to use version $newest. What changed: $changes"
    }
    return $result
}
