<#
.SYNOPSIS
    Changes the cost estimation settings of Terraform Enterprise
.DESCRIPTION
    Turns cost estimation on or off for the whole server, and sets with which accounts it reads the prices of the clouds. Settings that are not given stay as they are.
    Only for site administrators of Terraform Enterprise.
.PARAMETER Enabled
    Whether organizations can use cost estimation
.PARAMETER AwsAccessKeyId
    The ID of an AWS access key
.PARAMETER AwsSecretKey
    The secret of the AWS access key
.PARAMETER GcpCredentials
    The JSON key of a service account of Google Cloud
.PARAMETER AzureClientId
    The client ID of an Azure application
.PARAMETER AzureClientSecret
    The client secret of the Azure application
.PARAMETER AzureSubscriptionId
    The ID of the Azure subscription
.PARAMETER AzureTenantId
    The ID of the Azure tenant
.EXAMPLE
    Update-TfcAdminCostEstimationSettings -Enabled $true -AwsAccessKeyId "AKIAEXAMPLE" -AwsSecretKey (Read-Host -AsSecureString)
#>
function Update-TfcAdminCostEstimationSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$Enabled,

        [Parameter(Mandatory = $false)]
        [string]$AwsAccessKeyId,

        [Parameter(Mandatory = $false)]
        [securestring]$AwsSecretKey,

        [Parameter(Mandatory = $false)]
        [securestring]$GcpCredentials,

        [Parameter(Mandatory = $false)]
        [string]$AzureClientId,

        [Parameter(Mandatory = $false)]
        [securestring]$AzureClientSecret,

        [Parameter(Mandatory = $false)]
        [string]$AzureSubscriptionId,

        [Parameter(Mandatory = $false)]
        [string]$AzureTenantId
    )

    $body = ConvertTo-AdminSettingBody -Parameters $PSBoundParameters -Type 'cost-estimation-settings'

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the cost estimation settings')) {
        return Invoke-TfcApi -Uri '/admin/cost-estimation-settings' -Method PATCH -Body $body
    }
}
