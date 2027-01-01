<#
.SYNOPSIS
    Turns SCIM on for an organization
.DESCRIPTION
    HCP Terraform accepts users and groups from the identity provider again.
    Only owners of the organization and the token of the owners team may do this.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Enable-TfcSCIMConfiguration -Organization "my-org"
#>
function Enable-TfcSCIMConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Enable SCIM")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/scim-configuration/actions/enable" -Method PUT
    }
}
