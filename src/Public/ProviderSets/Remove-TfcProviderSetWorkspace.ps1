<#
.SYNOPSIS
    Removes a provider set from workspaces
.DESCRIPTION
    Takes workspaces out of a provider set.
    Provider sets are a beta feature of HCP Terraform.
.PARAMETER ProviderSetId
    The ID of the provider set (format: provset-xxxxx)
.PARAMETER WorkspaceIds
    The IDs of the workspaces
.EXAMPLE
    Remove-TfcProviderSetWorkspace -ProviderSetId "provset-123" -WorkspaceIds "ws-1"
#>
function Remove-TfcProviderSetWorkspace {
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

    if ($PSCmdlet.ShouldProcess("Provider set: $ProviderSetId", "Remove from workspaces")) {
        Invoke-TfcApi -Uri "/provider-sets/$ProviderSetId/relationships/workspaces" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
