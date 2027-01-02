<#
.SYNOPSIS
    Gets policies in an organization
.DESCRIPTION
    Retrieves Sentinel or OPA policies for policy-as-code enforcement
.PARAMETER OrganizationName
    The organization name
.PARAMETER PolicyId
    Optional specific policy ID to retrieve
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list policies with this text in their name
.PARAMETER Kind
    Only list policies of this kind
.EXAMPLE
    Get-TfcPolicy -OrganizationName "my-org"
.EXAMPLE
    Get-TfcPolicy -OrganizationName "my-org" -PolicyId "pol-123"
.EXAMPLE
    Get-TfcPolicy -OrganizationName "my-org" -Kind opa -AllPages
.OUTPUTS
    PSCustomObject representing policies
#>
function Get-TfcPolicy {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $false)]
        [string]$PolicyId,
        [switch]$AllPages,
        [Parameter(Mandatory = $false)]
        [string]$Search,
        [Parameter(Mandatory = $false)]
        [ValidateSet('sentinel', 'opa')]
        [string]$Kind
    )

    Initialize-TfcConnection

    if ($PolicyId) {
        if ($Search -or $Kind) { throw "Search, Kind only work in a list, without PolicyId" }
        Write-Verbose "Getting policy: $PolicyId"
        return Invoke-TfcApi -Uri "/policies/$PolicyId"
    }

    Write-Verbose "Getting policies for organization: $OrganizationName"
    $uri = "/organizations/$OrganizationName/policies" + (ConvertTo-FilterQuery ([ordered]@{
        'search[name]' = $Search
        'filter[kind]' = $Kind
    }))

    if ($AllPages) {
        return Invoke-TfcApi -Uri $uri -AllPages
    }

    return Invoke-TfcApi -Uri $uri
}
