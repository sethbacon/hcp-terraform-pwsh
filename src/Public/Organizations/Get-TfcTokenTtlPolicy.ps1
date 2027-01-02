<#
.SYNOPSIS
    Lists the rules for how long tokens may last
.DESCRIPTION
    Retrieves the longest lifetime that an organization allows for each type of token. Types without a rule are not in the list.
    max-ttl-ms is in milliseconds.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Get-TfcTokenTtlPolicy -Organization "my-org"
#>
function Get-TfcTokenTtlPolicy {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/token-ttl-policies"
}
