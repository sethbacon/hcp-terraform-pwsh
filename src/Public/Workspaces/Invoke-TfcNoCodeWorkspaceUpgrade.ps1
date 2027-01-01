<#
.SYNOPSIS
    Initiates an upgrade for a no-code workspace
.DESCRIPTION
    Triggers an upgrade process for a workspace provisioned from a no-code module
.PARAMETER NoCodeModuleId
    The ID of the no-code module (format: nocode-xxxxx)
.PARAMETER WorkspaceId
    The workspace ID to upgrade
.PARAMETER Variables
    Values for the Terraform variables of the module, as a hashtable with the names of the variables. Numbers, booleans, lists
    and hashtables are converted to HCL
.PARAMETER SensitiveVariables
    The same for values that nobody can read in HCP Terraform afterwards, such as passwords
.PARAMETER Message
    The message of the run for the upgrade
.EXAMPLE
    Invoke-TfcNoCodeWorkspaceUpgrade -NoCodeModuleId "nocode-abc123" -WorkspaceId "ws-xyz789"
.EXAMPLE
    Invoke-TfcNoCodeWorkspaceUpgrade -NoCodeModuleId "nocode-abc123" -WorkspaceId "ws-xyz789" -Variables @{ region = "us-east-1" } -Message "Upgrade to 2.0.0"
.OUTPUTS
    PSCustomObject representing the upgrade details
#>
function Invoke-TfcNoCodeWorkspaceUpgrade {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$NoCodeModuleId,

        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [hashtable]$Variables,

        [Parameter(Mandatory = $false)]
        [hashtable]$SensitiveVariables,

        [Parameter(Mandatory = $false)]
        [string]$Message
    )

    $vars = @(ConvertTo-NoCodeVariable -Variables $Variables -SensitiveVariables $SensitiveVariables)

    $request = @{}
    if ($vars -or $Message) {
        $data = @{ type = 'workspaces' }
        if ($Message) { $data['attributes'] = @{ message = $Message } }
        if ($vars) { $data['relationships'] = @{ vars = @{ data = $vars } } }
        $request['Body'] = @{ data = $data } | ConvertTo-Json -Depth 10
    }

    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Initiate no-code module upgrade")) {
        Write-Verbose "Initiating upgrade for workspace $WorkspaceId from no-code module: $NoCodeModuleId"
        return Invoke-TfcApi -Uri "/no-code-modules/$NoCodeModuleId/workspaces/$WorkspaceId/upgrade" -Method POST @request
    }
}
