<#
.SYNOPSIS
    Lists the Stack component configurations in the registry
.DESCRIPTION
    Retrieves the component configurations that an organization has published in its registry for the use in Stacks.
.PARAMETER Organization
    The organization name
.PARAMETER Search
    Only list entries with a word in their name or namespace that starts with this text
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcRegistryComponent -Organization "my-org" -AllPages
.EXAMPLE
    Get-TfcRegistryComponent -Organization "my-org" -Search "eks"
#>
function Get-TfcRegistryComponent {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $uri = "/organizations/$Organization/registry-components"
    if ($Search) { $uri += "?q=$([uri]::EscapeDataString($Search))" }

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
