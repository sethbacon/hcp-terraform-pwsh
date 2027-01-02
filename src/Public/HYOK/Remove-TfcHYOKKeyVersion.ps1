<#
.SYNOPSIS
    Deletes a HYOK key version
.DESCRIPTION
    Removes a key version of a Hold Your Own Key (HYOK) configuration. Only key versions that are not in use can be deleted.
.PARAMETER KeyVersionId
    The ID of the key version
.EXAMPLE
    Remove-TfcHYOKKeyVersion -KeyVersionId "keyv-123"
#>
function Remove-TfcHYOKKeyVersion {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$KeyVersionId
    )

    if ($PSCmdlet.ShouldProcess("HYOK key version: $KeyVersionId", "Delete")) {
        Invoke-TfcApi -Uri "/hyok-customer-key-versions/$KeyVersionId" -Method DELETE | Out-Null
        return $true
    }
}
