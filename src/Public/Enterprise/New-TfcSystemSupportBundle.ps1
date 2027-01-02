<#
.SYNOPSIS
    Creates a support bundle of Terraform Enterprise
.DESCRIPTION
    Starts to collect information for the support of HashiCorp, such as logs. Get-TfcSystemSupportBundle shows when it is finished,
    and Save-TfcSystemSupportBundle downloads it. This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.PARAMETER Node
    Only from these nodes
.EXAMPLE
    $bundle = New-TfcSystemSupportBundle
    Get-TfcSystemSupportBundle -BundleId $bundle.data.id
#>
function New-TfcSystemSupportBundle {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $false)]
        [string[]]$Node
    )

    $request = @{}
    if ($Node) { $request['nodes'] = $Node }
    $body = $request | ConvertTo-Json

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Create a support bundle')) {
        return Invoke-TfcSystemApi -Uri '/support/bundle-requests' -Method POST -Body $body
    }
}
