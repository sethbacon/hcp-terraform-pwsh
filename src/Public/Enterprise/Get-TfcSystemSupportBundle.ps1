<#
.SYNOPSIS
    Lists the support bundles of Terraform Enterprise
.DESCRIPTION
    Shows the files with information for the support of HashiCorp, or one of them, and whether they are finished.
    This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.
.PARAMETER BundleId
    The ID of one support bundle, which is the time of the request (format: 2027-01-31T09:21:06Z)
.PARAMETER Status
    Only support bundles with this status: generating, finished or errored
.PARAMETER Node
    Only support bundles with these nodes
.PARAMETER CreatedAfter
    Only support bundles from after this time
.PARAMETER CreatedBefore
    Only support bundles from before this time
.PARAMETER PageNumber
    The page to show
.PARAMETER PageSize
    The number of support bundles on a page, up to 100
.EXAMPLE
    (Get-TfcSystemSupportBundle -Status finished).data
.EXAMPLE
    (Get-TfcSystemSupportBundle -BundleId "2027-01-31T09:21:06Z").data.attributes.status
#>
function Get-TfcSystemSupportBundle {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [object]$BundleId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('generating', 'finished', 'errored')]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [string[]]$Node,

        [Parameter(Mandatory = $false)]
        [datetime]$CreatedAfter,

        [Parameter(Mandatory = $false)]
        [datetime]$CreatedBefore,

        [Parameter(Mandatory = $false)]
        [int]$PageNumber,

        [Parameter(Mandatory = $false)]
        [int]$PageSize
    )

    if ($BundleId) { return Invoke-TfcSystemApi -Uri "/support/bundle-requests/$(ConvertTo-SupportBundleId $BundleId)" }

    $query = ConvertTo-FilterQuery ([ordered]@{ 'filter[status]' = $Status; 'filter[created_after]' = $CreatedAfter; 'filter[created_before]' = $CreatedBefore; 'page[number]' = if ($PageNumber) { $PageNumber }; 'page[size]' = if ($PageSize) { $PageSize } })
    foreach ($item in $Node) { $query += "$(if ($query) { '&' } else { '?' })filter[nodes]=$([uri]::EscapeDataString($item))" }
    return Invoke-TfcSystemApi -Uri "/support/bundle-requests$query"
}
