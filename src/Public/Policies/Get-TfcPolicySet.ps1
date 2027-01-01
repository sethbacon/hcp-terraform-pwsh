<#
.SYNOPSIS
    Gets policy sets in an organization
.DESCRIPTION
    Retrieves policy sets that group policies together for workspace targeting
.PARAMETER OrganizationName
    The organization name
.PARAMETER PolicySetId
    Optional specific policy set ID to retrieve
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list policy sets with this text in their name
.PARAMETER Kind
    Only list policy sets of this kind
.PARAMETER Versioned
    $true lists the policy sets whose policies come from a repository or an upload, $false those with individual policies
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcPolicySet -OrganizationName "my-org"
.EXAMPLE
    Get-TfcPolicySet -OrganizationName "my-org" -PolicySetId "polset-123"
.EXAMPLE
    Get-TfcPolicySet -OrganizationName "my-org" -Kind opa -Include policies -AllPages
.OUTPUTS
    PSCustomObject representing policy sets
#>
function Get-TfcPolicySet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $false)]
        [string]$PolicySetId,
        [switch]$AllPages,
        [Parameter(Mandatory = $false)]
        [string]$Search,
        [Parameter(Mandatory = $false)]
        [ValidateSet('sentinel', 'opa', 'tfpolicy')]
        [string]$Kind,
        [Parameter(Mandatory = $false)]
        [Nullable[bool]]$Versioned,
        [Parameter(Mandatory = $false)]
        [ValidateSet('projects', 'project-exclusions', 'workspaces', 'workspace-exclusions', 'stacks', 'stack-exclusions', 'policies', 'newest_version', 'current_version')]
        [string[]]$Include
    )

    Initialize-TfcConnection

    if ($PolicySetId) {
        if ($Search -or $Kind -or $null -ne $Versioned) { throw "Search, Kind, Versioned only work in a list, without PolicySetId" }
        Write-Verbose "Getting policy set: $PolicySetId"
        return Invoke-TfcApi -Uri "/policy-sets/$PolicySetId$(ConvertTo-FilterQuery @{ include = $Include })"
    }

    Write-Verbose "Getting policy sets for organization: $OrganizationName"
    $uri = "/organizations/$OrganizationName/policy-sets" + (ConvertTo-FilterQuery ([ordered]@{
        'search[name]'      = $Search
        'filter[kind]'      = $Kind
        'filter[versioned]' = $Versioned
        'include'           = $Include
    }))

    if ($AllPages) {
        return Invoke-TfcApi -Uri $uri -AllPages
    }

    return Invoke-TfcApi -Uri $uri
}
