<#
.SYNOPSIS
    Creates a project-scoped notification configuration
.DESCRIPTION
    Creates a notification configuration attached to a project. Use the existing
    Update/Remove/Test-TfcNotificationConfiguration cmdlets to manage the resource
    after creation (the underlying PATCH/DELETE/verify endpoints are shared with
    workspace notifications).
.PARAMETER ProjectId
    The project ID
.PARAMETER DestinationType
    Type: 'slack', 'generic', 'email', or 'microsoft-teams'
.PARAMETER Name
    Configuration name
.PARAMETER Url
    Webhook URL (for slack, generic, microsoft-teams)
.PARAMETER Enabled
    Whether enabled (default: true)
.PARAMETER Triggers
    Array of triggers
.PARAMETER EmailAddresses
    Email addresses (for email type)
.PARAMETER EmailUserIds
    User IDs to email (for email type)
.PARAMETER Token
    Optional secure token for authenticity verification
.PARAMETER EmailAllMembers
    Whether all members of the project get the emails (only for the destination type email)
.EXAMPLE
    New-TfcProjectNotificationConfiguration -ProjectId "prj-abc123" -DestinationType "slack" -Name "Project Alerts" -Url "https://hooks.slack.com/..." -Triggers @("run:completed")
.OUTPUTS
    PSCustomObject representing the created notification configuration
#>
function New-TfcProjectNotificationConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectId,

        [Parameter(Mandatory = $true)]
        [ValidateSet('slack', 'generic', 'email', 'microsoft-teams')]
        [string]$DestinationType,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Url,

        [Parameter(Mandatory = $false)]
        [bool]$Enabled = $true,

        [Parameter(Mandatory = $false)]
        [string[]]$Triggers,

        [Parameter(Mandatory = $false)]
        [string[]]$EmailAddresses,

        [Parameter(Mandatory = $false)]
        [string[]]$EmailUserIds,

        [Parameter(Mandatory = $false)]
        [string]$Token,

        [Parameter(Mandatory = $false)]
        [bool]$EmailAllMembers
    )

    $attributes = @{
        'destination-type' = $DestinationType
        name = $Name
        enabled = $Enabled
    }
    if ($Url) { $attributes['url'] = $Url }
    if ($Triggers) { $attributes['triggers'] = $Triggers }
    if ($EmailAddresses) { $attributes['email-addresses'] = $EmailAddresses }
    if ($Token) { $attributes['token'] = $Token }
    if ($PSBoundParameters.ContainsKey('EmailAllMembers')) { $attributes['email_all_members'] = $EmailAllMembers }

    $body = @{
        data = @{
            type = 'notification-configurations'
            attributes = $attributes
        }
    }
    if ($EmailUserIds) {
        $body.data['relationships'] = @{
            users = @{
                data = @($EmailUserIds | ForEach-Object { @{ type = 'users'; id = $_ } })
            }
        }
    }

    Write-Verbose "Creating project notification '$Name' for project: $ProjectId"
    if ($PSCmdlet.ShouldProcess("Project: $ProjectId", "Create notification: $Name")) {
        return Invoke-TfcApi -Uri "/projects/$ProjectId/notification-configurations" -Method POST -Body ($body | ConvertTo-Json -Depth 10)
    }
}
