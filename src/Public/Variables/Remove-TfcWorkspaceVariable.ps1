<#
.SYNOPSIS
    Removes a variable from a workspace
.DESCRIPTION
    Deletes a variable from a Terraform Cloud workspace, which is found by its key or its ID
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER Key
    The key of the variable to remove, which is case-sensitive
.PARAMETER VariableId
    The ID of the variable to remove
.EXAMPLE
    Remove-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "old_variable"
.EXAMPLE
    Remove-TfcWorkspaceVariable -WorkspaceId "ws-123" -VariableId "var-123"
.OUTPUTS
    None
#>
function Remove-TfcWorkspaceVariable {
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Key')]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Key')]
        [string]$Key,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$VariableId
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    $label = if ($VariableId) { $VariableId } else { $Key }
    if (-not $VariableId) {
        $VariableId = (Find-WorkspaceVariable -WorkspaceId $WorkspaceId -Key $Key).id
    }

    if ($PSCmdlet.ShouldProcess("Variable '$label' in workspace $WorkspaceId", "Remove")) {
        Write-Verbose "Removing variable '$label' from workspace: $WorkspaceId"
        Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/vars/$VariableId" -Method DELETE | Out-Null
        return $true
    }
}
