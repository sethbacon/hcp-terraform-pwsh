<#
.SYNOPSIS
    Gets variables from a workspace
.DESCRIPTION
    Retrieves the variables that a workspace has itself or, with -IncludeVariableSets, also the ones from variable sets
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER VariableId
    Only the variable with this ID (format: var-xxxxx)
.PARAMETER IncludeVariableSets
    Also list the variables that the workspace gets from variable sets
.EXAMPLE
    Get-TfcWorkspaceVariable -WorkspaceId "ws-1234567890abcdef"
.EXAMPLE
    Get-TfcWorkspaceVariable -WorkspaceId "ws-1234567890abcdef" -IncludeVariableSets
.OUTPUTS
    PSCustomObject representing the workspace variables
#>
function Get-TfcWorkspaceVariable {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $true, ParameterSetName = 'One')]
        [string]$VariableId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$IncludeVariableSets
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    $path = if ($VariableId) { "vars/$VariableId" } elseif ($IncludeVariableSets) { 'all-vars' } else { 'vars' }
    Write-Verbose "Getting variables for workspace: $WorkspaceId"
    return Invoke-TfcApi -Uri "/workspaces/$WorkspaceId/$path"
}
