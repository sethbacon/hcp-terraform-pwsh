<#
.SYNOPSIS
    Saves a view in the explorer
.DESCRIPTION
    Saves a query under a name, so that everybody who can use the explorer of the organization can run it again.
    HCP Terraform documents the fields and operators of each type:
    https://developer.hashicorp.com/terraform/cloud-docs/api-docs/explorer
.PARAMETER Organization
    The organization name
.PARAMETER Name
    The name of the view
.PARAMETER Type
    The data to query: 'workspaces', 'tf_versions', 'providers' or 'modules'
.PARAMETER Filter
    Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them
.PARAMETER Sort
    Optional fields to sort by; a leading hyphen reverses the order
.PARAMETER Field
    Optional fields to return instead of all
.EXAMPLE
    New-TfcExplorerView -Organization "my-org" -Name "Drifted workspaces" -Type "workspaces" -Filter @{ Field = "drifted"; Operator = "is"; Value = "true" }
#>
function New-TfcExplorerView {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [ValidateSet('workspaces', 'tf_versions', 'providers', 'modules')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$Filter,

        [Parameter(Mandatory = $false)]
        [string[]]$Sort,

        [Parameter(Mandatory = $false)]
        [string[]]$Field
    )

    $query = @{ type = $Type }
    if ($Filter) { $query.filter = @(ConvertTo-ExplorerFilter $Filter) }
    if ($Sort) { $query.sort = @($Sort) }
    if ($Field) { $query.fields = @{ $Type = @($Field) } }

    # The documentation leaves out "attributes", but the API refuses the body without it.
    $body = @{
        data = @{
            type       = 'explorer-saved-queries'
            attributes = @{ name = $Name; 'query-type' = $Type; query = $query }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Create explorer view: $Name")) {
        return Invoke-TfcApi -Uri "/organizations/$Organization/explorer/views" -Method POST -Body $body
    }
}
