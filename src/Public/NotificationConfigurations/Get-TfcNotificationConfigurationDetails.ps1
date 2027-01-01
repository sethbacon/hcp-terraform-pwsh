<#
.SYNOPSIS
    Gets a notification configuration by ID
.DESCRIPTION
    Retrieves a notification configuration of a workspace, project or team, with the answers to its last deliveries.
.PARAMETER NotificationConfigurationId
    The ID of the notification configuration (format: nc-xxxxx)
.EXAMPLE
    Get-TfcNotificationConfigurationDetails -NotificationConfigurationId "nc-123"
#>
function Get-TfcNotificationConfigurationDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$NotificationConfigurationId
    )

    return Invoke-TfcApi -Uri "/notification-configurations/$NotificationConfigurationId"
}
