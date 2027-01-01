<#
.SYNOPSIS
    Gets organization memberships
.DESCRIPTION
    Retrieves organization memberships. Can list all memberships for an organization or get a specific membership by ID.
.PARAMETER OrganizationName
    The organization name
.PARAMETER MembershipId
    Optional membership ID to get a specific membership
.PARAMETER Search
    Only list members with this text in their name or email address
.PARAMETER Status
    Only list members with this status
.PARAMETER Email
    Only list members with one of these email addresses
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcOrganizationMembership -OrganizationName "my-org"
.EXAMPLE
    Get-TfcOrganizationMembership -OrganizationName "my-org" -MembershipId "ou-abc123"
.EXAMPLE
    Get-TfcOrganizationMembership -OrganizationName "my-org" -Status invited -AllPages
#>
function Get-TfcOrganizationMembership {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $false)]
        [string]$MembershipId,
        [Parameter(Mandatory = $false)]
        [string]$Search,
        [Parameter(Mandatory = $false)]
        [ValidateSet('active', 'invited')]
        [string]$Status,
        [Parameter(Mandatory = $false)]
        [string[]]$Email,
        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection

    if ($MembershipId) {
        if ($Search -or $Status -or $Email) { throw "Search, Status, Email only work in a list, without MembershipId" }
        Write-Verbose "Getting organization membership: $MembershipId"
        return Invoke-TfcApi -Uri "/organization-memberships/$MembershipId" -Method GET
    } else {
        Write-Verbose "Listing all memberships for organization: $OrganizationName"
        $uri = "/organizations/$OrganizationName/organization-memberships" + (ConvertTo-FilterQuery ([ordered]@{
            'q'              = $Search
            'filter[status]' = $Status
            'filter[email]'  = $Email
        }))
        return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
    }
}
