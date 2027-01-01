<#
.SYNOPSIS
    Gets a subscription
.DESCRIPTION
    Retrieves the subscription of an organization, or a subscription by its ID
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER SubscriptionId
    The ID of the subscription (format: sub-xxxxx)
.EXAMPLE
    Get-TfcSubscription -OrganizationName my-org
.EXAMPLE
    Get-TfcSubscription -SubscriptionId "sub-123"
#>
function Get-TfcSubscription {
    [CmdletBinding(DefaultParameterSetName = 'Organization')]
    param(
        [Parameter(Mandatory = $true, Position = 0, ParameterSetName = 'Organization')]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$SubscriptionId
    )

    Initialize-TfcConnection
    if ($SubscriptionId) {
        Write-Verbose "Getting subscription: $SubscriptionId"
        return Invoke-TfcApi -Uri "/subscriptions/$SubscriptionId" -Method GET
    }

    Write-Verbose "Getting subscription for organization: $OrganizationName"
    return Invoke-TfcApi -Uri "/organizations/$OrganizationName/subscription" -Method GET
}
