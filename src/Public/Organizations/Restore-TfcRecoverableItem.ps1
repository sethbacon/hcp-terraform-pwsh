<#
.SYNOPSIS
    Restores a deleted workspace or Stack
.DESCRIPTION
    Brings back a deleted workspace or Stack, as long as it is still kept.
.PARAMETER RecoverableItemId
    The ID of the recoverable item. Get-TfcRecoverableItem lists them
.EXAMPLE
    Restore-TfcRecoverableItem -RecoverableItemId (Get-TfcRecoverableItem -Organization "my-org" -Search "app").data[0].id
#>
function Restore-TfcRecoverableItem {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$RecoverableItemId
    )

    if ($PSCmdlet.ShouldProcess("Recoverable item: $RecoverableItemId", "Restore")) {
        Invoke-TfcApi -Uri "/recoverable-items/$RecoverableItemId/actions/recover" -Method POST | Out-Null
        return $true
    }
}
