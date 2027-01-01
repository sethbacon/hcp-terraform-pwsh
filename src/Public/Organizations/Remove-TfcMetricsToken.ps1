<#
.SYNOPSIS
    Deletes a metrics token
.DESCRIPTION
    Deletes a metrics token. A tool that still uses it can no longer read from the Metrics Service.
.PARAMETER Organization
    The organization name
.PARAMETER TokenId
    The ID of the token
.EXAMPLE
    Remove-TfcMetricsToken -Organization "my-org" -TokenId "abc123"
#>
function Remove-TfcMetricsToken {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $true)]
        [string]$TokenId
    )

    if ($PSCmdlet.ShouldProcess("Metrics token: $TokenId", "Delete")) {
        Invoke-TfcApi -Uri "/organizations/$Organization/metrics-tokens/$TokenId" -Method DELETE | Out-Null
        return $true
    }
}
