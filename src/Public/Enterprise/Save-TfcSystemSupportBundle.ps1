<#
.SYNOPSIS
    Downloads a support bundle of Terraform Enterprise
.DESCRIPTION
    Saves a finished support bundle as a .tar.gz file. It can have confidential information, such as names and logs.
    This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.PARAMETER BundleId
    The ID of the support bundle, which is the time of the request (format: 2027-01-31T09:21:06Z)
.PARAMETER OutputPath
    The path of the new file
.PARAMETER Node
    Only the files of these nodes
.EXAMPLE
    Save-TfcSystemSupportBundle -BundleId "2027-01-31T09:21:06Z" -OutputPath ./support.tar.gz
#>
function Save-TfcSystemSupportBundle {
    [OutputType([bool])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [object]$BundleId,

        [Parameter(Mandatory = $true)]
        [string]$OutputPath,

        [Parameter(Mandatory = $false)]
        [string[]]$Node
    )

    $id = ConvertTo-SupportBundleId $BundleId
    $query = @($Node | Where-Object { $_ } | ForEach-Object { "nodes=$([uri]::EscapeDataString($_))" }) -join '&'
    $null = Invoke-TfcSystemApi -Uri "/support/bundle-requests/$id/download$(if ($query) { "?$query" })" -OutputPath $OutputPath
    return $true
}
