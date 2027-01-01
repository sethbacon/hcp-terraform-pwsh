# Installs a module from the PowerShell Gallery for a workflow. The gallery sometimes answers for a moment that it does
# not have the module, so this tries again before it fails.
param(
    [Parameter(Mandatory = $true)]
    [string]$Name,

    [version]$MinimumVersion = '0.0',

    [int]$Tries = 5,

    [int]$WaitSeconds = 15
)

foreach ($try in 1..$Tries) {
    try {
        Install-Module -Name $Name -MinimumVersion $MinimumVersion -Scope CurrentUser -Force -SkipPublisherCheck -ErrorAction Stop
        return
    }
    catch {
        if ($try -eq $Tries) { throw }
        Write-Warning "Try $try of $Tries to install $Name failed: $_"
        Start-Sleep -Seconds $WaitSeconds
    }
}
