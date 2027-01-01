<#
.SYNOPSIS
    Gets a provider set by ID
.DESCRIPTION
    Retrieves a provider set with its configuration, projects and workspaces.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.EXAMPLE
    (Get-TfcProviderSetDetails -ProviderSetId "provset-123").data.attributes.'configuration-hcl'
#>
function Get-TfcProviderSetDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderSetId
    )

    return Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId"
}
