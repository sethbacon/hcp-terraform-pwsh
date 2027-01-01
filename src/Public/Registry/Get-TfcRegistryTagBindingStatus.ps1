<#
.SYNOPSIS
    Gets the status of a request that adds tags
.DESCRIPTION
    Retrieves the status of a request of Add-TfcRegistryTagBinding.
.PARAMETER BulkActionId
    The ID from the answer of Add-TfcRegistryTagBinding (format: bulktagging-xxxxx)
.EXAMPLE
    Get-TfcRegistryTagBindingStatus -BulkActionId "bulktagging-123"
#>
function Get-TfcRegistryTagBindingStatus {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$BulkActionId
    )

    return Invoke-TfcApi -Uri "/tag-bindings/bulk-actions/$BulkActionId"
}
