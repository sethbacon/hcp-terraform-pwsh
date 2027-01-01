<#
.SYNOPSIS
    Gets the SCIM configuration of an organization
.DESCRIPTION
    Shows whether HCP Terraform accepts users and groups from the identity provider of the organization.
    Without a configuration the answer is 404. Only owners of the organization and the token of the owners team may do this.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Get-TfcSCIMConfiguration -Organization "my-org"
#>
function Get-TfcSCIMConfiguration {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/scim-configuration"
}
