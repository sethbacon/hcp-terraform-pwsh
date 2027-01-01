<#
.SYNOPSIS
    Gets organization memberships
.DESCRIPTION
    Retrieves organization memberships. Can list all memberships for an organization or get a specific membership by ID.
.PARAMETER OrganizationName
    The organization name
.PARAMETER MembershipId
    Optional membership ID to get a specific membership
.EXAMPLE
    Get-TfcOrganizationMembership -OrganizationName "my-org"
.EXAMPLE
    Get-TfcOrganizationMembership -OrganizationName "my-org" -MembershipId "ou-abc123"
#>
function Get-TfcOrganizationMembership {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $false)]
        [string]$MembershipId
    )

    Initialize-TfcConnection

    if ($MembershipId) {
        Write-Verbose "Getting organization membership: $MembershipId"
        return Invoke-TfcApi -Uri "/organization-memberships/$MembershipId" -Method GET
    } else {
        Write-Verbose "Listing all memberships for organization: $OrganizationName"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/organization-memberships" -Method GET
    }
}
