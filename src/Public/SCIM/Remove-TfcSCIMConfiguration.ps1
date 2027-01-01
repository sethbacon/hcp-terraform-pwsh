<#
.SYNOPSIS
    Deletes the SCIM configuration of an organization
.DESCRIPTION
    Deletes the configuration, its tokens and the SCIM records of users and teams. The users and teams themselves stay.
    SCIM must be turned off first, with Disable-TfcSCIMConfiguration. Only owners of the organization and the token of the owners team may do this.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Remove-TfcSCIMConfiguration -Organization "my-org"
#>
function Remove-TfcSCIMConfiguration {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Delete the SCIM configuration and its tokens")) {
        Invoke-TfcApi -Uri "/organizations/$Organization/scim-configuration" -Method DELETE | Out-Null
        return $true
    }
}
