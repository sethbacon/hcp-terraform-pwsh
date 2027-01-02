<#
.SYNOPSIS
    Deletes a support bundle of Terraform Enterprise
.DESCRIPTION
    Deletes a support bundle and its files from the server. This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.PARAMETER BundleId
    The ID of the support bundle, which is the time of the request (format: 2027-01-31T09:21:06Z)
.EXAMPLE
    Remove-TfcSystemSupportBundle -BundleId "2027-01-31T09:21:06Z"
#>
function Remove-TfcSystemSupportBundle {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [object]$BundleId
    )

    $id = ConvertTo-SupportBundleId $BundleId

    if ($PSCmdlet.ShouldProcess("Support bundle: $id", 'Delete')) {
        $null = Invoke-TfcSystemApi -Uri "/support/bundle-requests/$id" -Method DELETE
        return $true
    }
}
