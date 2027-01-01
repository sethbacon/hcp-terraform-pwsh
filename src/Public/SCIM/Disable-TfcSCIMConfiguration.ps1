<#
.SYNOPSIS
    Turns SCIM off for an organization
.DESCRIPTION
    HCP Terraform refuses the requests of the identity provider until SCIM is enabled again. Users, teams and tokens stay.
    Only owners of the organization and the token of the owners team may do this.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Disable-TfcSCIMConfiguration -Organization "my-org"
#>
function Disable-TfcSCIMConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Disable SCIM")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/scim-configuration/actions/disable" -Method PUT
    }
}
