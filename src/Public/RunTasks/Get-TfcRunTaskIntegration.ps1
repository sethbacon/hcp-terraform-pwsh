<#
.SYNOPSIS
    Lists the services that HCP Terraform has run tasks for
.DESCRIPTION
    Retrieves the integrations that a run task can use, with the stages and settings of each.
.PARAMETER Search
    Only list integrations with this text in their name
.PARAMETER IncludeInactive
    Also list integrations that are not active
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRunTaskIntegration
#>
function Get-TfcRunTaskIntegration {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeInactive,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $query = ConvertTo-FilterQuery ([ordered]@{ search = $Search; 'include_inactive' = $(if ($IncludeInactive) { $true }) })
    return Invoke-TfcApi -Uri "/tasks/integrations$query" -AllPages:$AllPages
}
