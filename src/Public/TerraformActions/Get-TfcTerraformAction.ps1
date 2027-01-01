<#
.SYNOPSIS
    Lists the Terraform actions of a workspace
.DESCRIPTION
    Retrieves the actions in the configuration of a workspace, with their last invocation. Terraform actions are operations of a provider
    that Terraform runs next to creating and changing resources. New-TfcRun -ActionAddress runs one on its own.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER Provider
    Only list actions of this provider, such as aws
.PARAMETER ModuleAddress
    Only list actions of this module, such as module.app. system:root_module stands for the root module
.PARAMETER InvokedSince
    Only list actions whose last invocation was at this time or later
.PARAMETER InvokedUntil
    Only list actions whose last invocation was at this time or earlier
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcTerraformAction -WorkspaceId "ws-123"
.EXAMPLE
    (Get-TfcTerraformAction -WorkspaceId "ws-123" -Provider "aws" -AllPages).data.attributes.address
#>
function Get-TfcTerraformAction {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [string]$Provider,

        [Parameter(Mandatory = $false)]
        [string]$ModuleAddress,

        [Parameter(Mandatory = $false)]
        [datetime]$InvokedSince,

        [Parameter(Mandatory = $false)]
        [datetime]$InvokedUntil,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    $uri = "/workspaces/$WorkspaceId/terraform-actions" + (ConvertTo-FilterQuery ([ordered]@{
        'filter[provider]'                         = $Provider
        'filter[module_address]'                   = $ModuleAddress
        'filter[last_invocation][invoked_at][gte]' = $InvokedSince
        'filter[last_invocation][invoked_at][lte]' = $InvokedUntil
    }))

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
