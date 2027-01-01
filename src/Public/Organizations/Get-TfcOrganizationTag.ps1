<#
.SYNOPSIS
    Gets organization tags
.DESCRIPTION
    Retrieves tags for an organization. Can list all tags or get a specific tag by ID.
.PARAMETER OrganizationName
    The organization name
.PARAMETER TagId
    Optional tag ID to get a specific tag
.EXAMPLE
    Get-TfcOrganizationTag -OrganizationName "my-org"
.EXAMPLE
    Get-TfcOrganizationTag -OrganizationName "my-org" -TagId "tag-abc123"
#>
function Get-TfcOrganizationTag {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $false)]
        [string]$TagId
    )

    Initialize-TfcConnection

    if ($TagId) {
        Write-Verbose "Getting organization tag: $TagId"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/tags/$TagId" -Method GET
    } else {
        Write-Verbose "Listing all tags for organization: $OrganizationName"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/tags" -Method GET
    }
}
