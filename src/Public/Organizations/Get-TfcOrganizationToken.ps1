<#
.SYNOPSIS
    Gets information about the token of an organization
.DESCRIPTION
    Shows when the API token of an organization was created and last used, and when it expires. HCP Terraform never returns the token itself.
    Without a token the answer is 404.
.PARAMETER Organization
    The organization name
.PARAMETER AuditTrails
    Get the audit trails token in place of the API token
.EXAMPLE
    Get-TfcOrganizationToken -Organization "my-org"
.EXAMPLE
    Get-TfcOrganizationToken -Organization "my-org" -AuditTrails
#>
function Get-TfcOrganizationToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AuditTrails
    )

    $uri = "/organizations/$Organization/authentication-token"
    if ($AuditTrails) { $uri += '?token=audit-trails' }

    return Invoke-TfcApi -Uri $uri
}
