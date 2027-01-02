<#
.SYNOPSIS
    Gets OAuth clients for an organization
.DESCRIPTION
    Retrieves VCS providers (OAuth clients) for a Terraform Cloud organization
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcOAuthClient -Organization "my-org"
.OUTPUTS
    PSCustomObject representing the organization's OAuth clients
#>
function Get-TfcOAuthClient {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting OAuth clients for organization: $Organization"
    return Invoke-TfcApi -Uri "/organizations/$Organization/oauth-clients" -AllPages:$AllPages
}
