<#
.SYNOPSIS
    Downloads a configuration version
.DESCRIPTION
    Downloads the configuration files for a configuration version and saves them to disk
.PARAMETER ConfigurationVersionId
    The configuration version ID
.PARAMETER RunId
    The ID of a run, in place of the one of the configuration version that it uses
.PARAMETER OutputPath
    The path where the configuration tarball will be saved
.EXAMPLE
    Save-TfcConfigurationVersion -ConfigurationVersionId "cv-abc123" -OutputPath "./config.tar.gz"
.EXAMPLE
    Save-TfcConfigurationVersion -RunId "run-abc123" -OutputPath "./config.tar.gz"
.OUTPUTS
    None. Saves the configuration tarball to the specified path.
#>
function Save-TfcConfigurationVersion {
    [CmdletBinding(DefaultParameterSetName = 'ConfigurationVersion')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'ConfigurationVersion')]
        [string]$ConfigurationVersionId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Run')]
        [string]$RunId,

        [Parameter(Mandatory = $true, Position = 1)]
        [string]$OutputPath
    )

    Initialize-TfcConnection

    try {
        $path = if ($RunId) { "runs/$RunId/configuration-version/download" } else { "configuration-versions/$ConfigurationVersionId/download" }
        Write-Verbose "Downloading configuration version: $path"
        $downloadUrl = "$script:TfcApiBaseUri/$path"

        Invoke-WebRequest -Uri $downloadUrl -OutFile $OutputPath -Authentication Bearer -Token $script:TfcToken -ErrorAction Stop
        Write-Output "Configuration version successfully downloaded to: $OutputPath"
    }
    catch {
        if ($_.Exception.Message -like "*404*") {
            Write-Error "Configuration version not found: $ConfigurationVersionId$RunId"
        }
        elseif ($_.Exception.Message -like "*401*") {
            Write-Error "Authentication failed. Please check your TFE_TOKEN environment variable."
        }
        else {
            Write-Error "Failed to download configuration version: $(Get-ApiErrorMessage -ErrorRecord $_)"
        }
    }
}
