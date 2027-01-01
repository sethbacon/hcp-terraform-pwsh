<#
.SYNOPSIS
    Lists the values for the filters of Terraform actions
.DESCRIPTION
    With a workspace, lists the providers for Get-TfcTerraformAction.
    With an action, lists the users for Get-TfcTerraformActionRunSummary. system:not_a_user stands for invocations without a user.
.PARAMETER WorkspaceId
    The ID of the workspace (format: ws-xxxxx)
.PARAMETER ActionId
    The ID of the action (format: action-xxxxx)
.EXAMPLE
    (Get-TfcTerraformActionFilterOption -WorkspaceId "ws-123").data.attributes.providers
.EXAMPLE
    (Get-TfcTerraformActionFilterOption -ActionId "action-123").data.attributes.'invoked-by'
#>
function Get-TfcTerraformActionFilterOption {
    [CmdletBinding(DefaultParameterSetName = 'Workspace')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Workspace')]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Action')]
        [string]$ActionId
    )

    $uri = if ($ActionId) { "/terraform-actions/$ActionId/invocations/filter-options" } else { "/workspaces/$WorkspaceId/terraform-actions/filter-options" }

    return Invoke-TfcApi -Uri $uri
}
