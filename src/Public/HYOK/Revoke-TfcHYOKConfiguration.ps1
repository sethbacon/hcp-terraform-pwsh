<#
.SYNOPSIS
    Revokes a HYOK configuration
.DESCRIPTION
    Makes HCP Terraform stop using the key of a Hold Your Own Key (HYOK) configuration and move its data to another key.
.PARAMETER ConfigurationId
    The ID of the HYOK configuration (format: hyokc-xxxxx)
.EXAMPLE
    Revoke-TfcHYOKConfiguration -ConfigurationId "hyokc-123"
#>
function Revoke-TfcHYOKConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ConfigurationId
    )

    if ($PSCmdlet.ShouldProcess("HYOK configuration: $ConfigurationId", "Revoke")) {
        return Invoke-TfcApi -Uri "/hyok-configurations/$ConfigurationId/actions/revoke" -Method POST
    }
}
