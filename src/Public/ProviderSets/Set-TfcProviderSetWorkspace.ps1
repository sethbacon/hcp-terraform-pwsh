<#
.SYNOPSIS
    Assigns a provider set to workspaces
.DESCRIPTION
    Adds workspaces to a provider set. The ones that it has already stay.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.PARAMETER WorkspaceIds
    The IDs of the workspaces
.EXAMPLE
    Set-TfcProviderSetWorkspace -ProviderSetId "provset-123" -WorkspaceIds "ws-1", "ws-2"
#>
function Set-TfcProviderSetWorkspace {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProviderSetId,

        [Parameter(Mandatory = $true)]
        [string[]]$WorkspaceIds
    )

    $body = @{
        data = @($WorkspaceIds | ForEach-Object { @{ type = 'workspaces'; id = $_ } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Provider set: $ProviderSetId", "Assign to workspaces")) {
        Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId/relationships/workspaces" -Method POST -Body $body | Out-Null
        return $true
    }
}
