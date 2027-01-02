<#
.SYNOPSIS
    Gets organization module producers
.DESCRIPTION
    Lists all registry module producers configured for an organization
.PARAMETER Organization
    The name of the organization
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcOrganizationModuleProducer -Organization "my-org"
.OUTPUTS
    Array of PSCustomObjects representing module producers
#>
function Get-TfcOrganizationModuleProducer {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Retrieving module producers for organization: $Organization"

    $result = Invoke-TfcApi -Uri "/organizations/$Organization/relationships/module-producers" -AllPages:$AllPages

    return $result.data
}
