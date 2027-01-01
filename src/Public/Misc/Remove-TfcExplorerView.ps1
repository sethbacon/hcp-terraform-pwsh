<#
.SYNOPSIS
    Deletes a saved view of the explorer
.DESCRIPTION
    Deletes the saved view. The data that it shows stays.
.PARAMETER Organization
    The organization name
.PARAMETER ViewId
    The ID of the saved view (format: sq-xxxxx)
.EXAMPLE
    Remove-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123"
#>
function Remove-TfcExplorerView {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$ViewId
    )

    if ($PSCmdlet.ShouldProcess("Explorer view: $ViewId", "Delete explorer view")) {
        Invoke-TfcApi -Uri "/organizations/$Organization/explorer/views/$ViewId" -Method DELETE | Out-Null
        return $true
    }
}
