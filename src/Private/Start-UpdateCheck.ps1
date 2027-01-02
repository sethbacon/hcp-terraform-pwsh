<#
.SYNOPSIS
    Writes the newest version of the module to a file, without waiting for it
.DESCRIPTION
    Asks the repository in a thread of its own. This is not a job, which Get-Job would show.
.PARAMETER Repository
    The name of the repository
.PARAMETER Path
    The file
.EXAMPLE
    Start-UpdateCheck -Repository PSGallery -Path ./newest-version.txt
#>
function Start-UpdateCheck {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'It only writes the file of the check.')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Repository,

        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    $check = [powershell]::Create([initialsessionstate]::CreateDefault2())
    [void]$check.AddScript({
            param($Repository, $Path)
            $newest = Find-PSResource -Name TerraformCloud -Type Module -Repository $Repository -ErrorAction Stop
            if ($newest) { [System.IO.File]::WriteAllText($Path, "$(@($newest)[0].Version)") }
        }).AddArgument($Repository).AddArgument($Path)
    [void]$check.BeginInvoke()
}
