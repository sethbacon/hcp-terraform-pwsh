<#
.SYNOPSIS
    Checks whether a person can read what the module writes
.DESCRIPTION
    False in a pipeline, in a job, with -NonInteractive, and when the input or the output is redirected
.PARAMETER Redirected
    Whether the input or the output goes somewhere else
.PARAMETER Arguments
    The command line of PowerShell
.EXAMPLE
    Test-InteractiveSession
.OUTPUTS
    Boolean
#>
function Test-InteractiveSession {
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$Redirected = ([System.Console]::IsInputRedirected -or [System.Console]::IsOutputRedirected),

        [Parameter(Mandatory = $false)]
        [string[]]$Arguments = [System.Environment]::GetCommandLineArgs()
    )

    # GitHub Actions, GitLab and most others set CI. Azure Pipelines sets TF_BUILD, and Jenkins sets BUILD_ID.
    if ($env:CI -or $env:TF_BUILD -or $env:BUILD_ID) { return $false }
    return -not ($Redirected -or $Arguments -match '^[-/]noni')
}
