<#
.SYNOPSIS
    List feature sets
.DESCRIPTION
    Retrieves the feature sets (plans) of HCP Terraform, or only those that an organization can choose
.PARAMETER OrganizationName
    Only the feature sets that this organization can choose. Get-TfcSubscription shows the one that it has
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcFeatureSet
.EXAMPLE
    Get-TfcFeatureSet -OrganizationName my-org
#>
function Get-TfcFeatureSet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Initialize-TfcConnection
    Write-Verbose "Getting feature sets"
    $uri = if ($OrganizationName) { "/organizations/$OrganizationName/feature-sets" } else { "/feature-sets" }
    return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
}
