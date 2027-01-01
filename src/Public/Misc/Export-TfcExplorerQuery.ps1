<#
.SYNOPSIS
    Saves the result of an explorer query as a CSV file
.DESCRIPTION
    Writes all rows of a query to a file, without pages. Invoke-TfcExplorerQuery returns them as objects.
    HCP Terraform documents the fields and operators of each type:
    https://developer.hashicorp.com/terraform/cloud-docs/api-docs/explorer
.PARAMETER Organization
    The organization name
.PARAMETER Type
    The data to query: 'workspaces', 'tf_versions', 'providers' or 'modules'
.PARAMETER OutputPath
    The path of the file to write
.PARAMETER Filter
    Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them
.PARAMETER Sort
    Optional field to sort by; a leading hyphen reverses the order
.PARAMETER Field
    Optional fields to return instead of all
.EXAMPLE
    Export-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -OutputPath "./workspaces.csv"
.EXAMPLE
    Export-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -OutputPath "./drifted.csv" -Filter @{ Field = "drifted"; Operator = "is"; Value = "true" } -Field "workspace_name", "project_name"
#>
function Export-TfcExplorerQuery {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [ValidateSet('workspaces', 'tf_versions', 'providers', 'modules')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string]$OutputPath,

        [Parameter(Mandatory = $false)]
        [hashtable[]]$Filter,

        [Parameter(Mandatory = $false)]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [string[]]$Field
    )

    Initialize-TfcConnection

    $uri = "$script:TfcApiBaseUri/organizations/$Organization/explorer/export/csv?$(Get-ExplorerQueryString -Type $Type -Filter $Filter -Sort $Sort -Field $Field)"

    Write-Verbose "Exporting $Type of organization '$Organization' to $OutputPath"
    Invoke-WebRequest -Uri $uri -OutFile $OutputPath -Authentication Bearer -Token $script:TfcToken -ErrorAction Stop
    return Get-Item -Path $OutputPath
}
