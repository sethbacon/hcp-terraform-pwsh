<#
.SYNOPSIS
    Says that a newer version of the module is available
.DESCRIPTION
    Runs when the module is loaded. It reads the newest version from a file, and once a day a thread of its own asks the
    repository and writes that file. So loading never waits for the network, and a new version is announced the next time.
    Nothing happens when nobody can read it, when TFC_UPDATE_CHECK is false, or when the module was not installed from a
    repository. A problem never stops the module from loading.
.PARAMETER Folder
    The folder of the file, which is in the application data of the user by default
.EXAMPLE
    Show-UpdateNotice
#>
function Show-UpdateNotice {
    [System.Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingWriteHost', '', Justification = 'The notice is for a person and must not become a result.')]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Folder
    )

    try {
        if ($env:TFC_UPDATE_CHECK -in 'false', '0' -or -not (Test-InteractiveSession)) { return }
        $installation = Get-ModuleInstallation
        if (-not $installation) { return }

        # DoNotVerify: otherwise the path is empty when the folder does not exist, for example in a new home folder.
        if (-not $Folder) { $Folder = Join-Path ([System.Environment]::GetFolderPath('LocalApplicationData', 'DoNotVerify')) 'TerraformCloud' }
        $file = Join-Path $Folder 'newest-version.txt'
        $known = [System.IO.File]::Exists($file)
        if ($known) {
            $newest = [System.IO.File]::ReadAllText($file).Trim() -as [version]
            if ($newest -gt $installation.Version) {
                Write-Host "TerraformCloud $newest is available, and you use $($installation.Version). Install it with Update-TfcModule. To turn this notice off, set TFC_UPDATE_CHECK to false." -ForegroundColor Yellow
            }
            if ([System.IO.File]::GetLastWriteTimeUtc($file) -gt [datetime]::UtcNow.AddDays(-1)) { return }
            [System.IO.File]::SetLastWriteTimeUtc($file, [datetime]::UtcNow) # also when the check fails: the next one is tomorrow
        } else {
            [System.IO.Directory]::CreateDirectory($Folder) | Out-Null
            [System.IO.File]::WriteAllText($file, '')
        }
        Start-UpdateCheck -Repository $installation.Repository -Path $file
    } catch {
        Write-Verbose "No check for a new version: $_"
    }
}
