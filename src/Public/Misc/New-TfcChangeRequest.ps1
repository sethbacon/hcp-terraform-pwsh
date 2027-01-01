<#
.SYNOPSIS
    Creates a change request
.DESCRIPTION
    Creates a change request on one or more workspaces of an organization
.PARAMETER Organization
    The organization name
.PARAMETER WorkspaceId
    The IDs of the workspaces that the change request is for (format: ws-xxxxx)
.PARAMETER Subject
    The subject line of the change request
.PARAMETER Message
    The message of the change request, as Markdown
.EXAMPLE
    New-TfcChangeRequest -Organization "my-org" -WorkspaceId "ws-abc123" -Subject "Pin the providers" -Message "Please pin every provider version."
.OUTPUTS
    PSCustomObject representing the bulk action that creates the change request
#>
function New-TfcChangeRequest {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string[]]$WorkspaceId,

        [Parameter(Mandatory = $true)]
        [string]$Subject,

        [Parameter(Mandatory = $true)]
        [string]$Message
    )

    # HCP Terraform creates change requests through the explorer's bulk actions.
    $body = @{
        data = @{
            type = "bulk_actions"
            attributes = @{
                # Not "change_requests", as in the example of the API documentation: the API refuses that.
                action_type = "change_request"
                action_inputs = @{
                    subject = $Subject
                    message = $Message
                }
                target_ids = $WorkspaceId
            }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Workspaces: $($WorkspaceId -join ', ')", "Create change request: $Subject")) {
        Write-Verbose "Creating change request for $($WorkspaceId.Count) workspace(s)"
        return Invoke-TfcApi -Uri "/organizations/$Organization/explorer/bulk-actions" -Method POST -Body $body
    }
}
