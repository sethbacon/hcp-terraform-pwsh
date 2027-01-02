# Installs one version of a module from the PowerShell Gallery for a workflow. Dependabot does not know these versions, so
# they are updated by hand. The gallery sometimes answers for a moment that it does not have the module, so this tries
# again before it fails.
param(
    [Parameter(Mandatory = $true)]
    [string]$Name,

    [Parameter(Mandatory = $true)]
    [string]$Version,

    [int]$Tries = 5,

    [int]$WaitSeconds = 15
)

foreach ($try in 1..$Tries) {
    try {
        Install-Module -Name $Name -RequiredVersion $Version -Scope CurrentUser -Force -SkipPublisherCheck -ErrorAction Stop
        return
    }
    catch {
        if ($try -eq $Tries) { throw }
        Write-Warning "Try $try of $Tries to install $Name $Version failed: $_"
        Start-Sleep -Seconds $WaitSeconds
    }
}
