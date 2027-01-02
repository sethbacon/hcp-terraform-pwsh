<#
.SYNOPSIS
    Archives a configuration version
.DESCRIPTION
    Lets HCP Terraform delete the uploaded files of a configuration version. This only works when the API or the CLI created the
    version, no run is using it, and it is not the current version of a workspace.
.PARAMETER ConfigurationVersionId
    The configuration version ID to archive
.EXAMPLE
    Invoke-TfcConfigurationVersionArchive -ConfigurationVersionId "cv-abc123"
.OUTPUTS
    Boolean indicating success
#>
function Invoke-TfcConfigurationVersionArchive {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ConfigurationVersionId
    )

    Initialize-TfcConnection

    if ($PSCmdlet.ShouldProcess("Configuration Version: $ConfigurationVersionId", "Archive")) {
        Write-Verbose "Archiving configuration version: $ConfigurationVersionId"
        try {
            Invoke-TfcApi -Uri "/configuration-versions/$ConfigurationVersionId/actions/archive" -Method POST | Out-Null
            return $true
        }
        catch {
            Write-Error "Failed to archive configuration version: $_"
            return $false
        }
    }
}
