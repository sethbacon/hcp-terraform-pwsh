<#
.SYNOPSIS
    Queries the explorer of an organization
.DESCRIPTION
    Returns data about the workspaces, Terraform versions, providers or modules of an organization.
    HCP Terraform documents the fields and operators of each type:
    https://developer.hashicorp.com/terraform/cloud-docs/api-docs/explorer
.PARAMETER Organization
    The organization name
.PARAMETER Type
    The view to query: 'workspaces', 'tf_versions', 'providers' or 'modules'
.PARAMETER Filter
    Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them.
    The operator is_within needs two values.
.PARAMETER Sort
    Optional field to sort by; a leading hyphen reverses the order
.PARAMETER Field
    Optional fields to return instead of all
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Invoke-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -Filter @{ Field = "workspace_name"; Operator = "contains"; Value = "prod" }
.EXAMPLE
    Invoke-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -Filter @{ Field = "workspace_created_at"; Operator = "is_within"; Value = "2026-01-01", "2026-02-01" }
.EXAMPLE
    Invoke-TfcExplorerQuery -Organization "my-org" -Type "providers" -Sort "-workspace_count" -AllPages
.OUTPUTS
    PSCustomObject representing the rows of the query
#>
function Invoke-TfcExplorerQuery {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [ValidateSet('workspaces', 'tf_versions', 'providers', 'modules')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$Filter,

        [Parameter(Mandatory = $false)]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [string[]]$Field,

        [switch]$AllPages
    )

    $uri = "/organizations/$Organization/explorer?$(Get-ExplorerQueryString -Type $Type -Filter $Filter -Sort $Sort -Field $Field)"

    Write-Verbose "Querying the explorer of organization '$Organization' for $Type"
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
