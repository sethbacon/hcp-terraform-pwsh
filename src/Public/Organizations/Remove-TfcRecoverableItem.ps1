<#
.SYNOPSIS
    Deletes a deleted workspace or Stack for good
.DESCRIPTION
    Removes a deleted workspace or Stack that could still be restored. After that, nothing can bring it back.
.PARAMETER RecoverableItemId
    The ID of the recoverable item. Get-TfcRecoverableItem lists them
.EXAMPLE
    Remove-TfcRecoverableItem -RecoverableItemId (Get-TfcRecoverableItem -Organization "my-org" -Search "app").data[0].id
#>
function Remove-TfcRecoverableItem {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RecoverableItemId
    )

    if ($PSCmdlet.ShouldProcess("Recoverable item: $RecoverableItemId", "Delete permanently")) {
        Invoke-TfcApi -Uri "/recoverable-items/$RecoverableItemId/actions/permanently-delete" -Method POST | Out-Null
        return $true
    }
}
