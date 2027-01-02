<#
.SYNOPSIS
    Gets a provider set by ID or name
.DESCRIPTION
    Retrieves a provider set with its configuration, projects and workspaces.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.PARAMETER Organization
    The organization name, to find the provider set by its name
.PARAMETER Name
    The name of the provider set
.EXAMPLE
    Get-TfcProviderSetDetails -Organization "my-org" -Name "aws"
.EXAMPLE
    (Get-TfcProviderSetDetails -ProviderSetId "provset-123").data.attributes.'configuration-hcl'
#>
function Get-TfcProviderSetDetails {
    [CmdletBinding(DefaultParameterSetName = 'Id')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Id')]
        [string]$ProviderSetId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [string]$Organization,

        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [string]$Name
    )

    if ($Name) { return Invoke-TfcApi -Uri "/organizations/$Organization/provider-sets/$([uri]::EscapeDataString($Name))" }
    return Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId"
}
