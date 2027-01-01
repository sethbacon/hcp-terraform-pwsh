<#
.SYNOPSIS
    Lists the metrics tokens of an organization
.DESCRIPTION
    Retrieves the tokens with which monitoring tools read from the Metrics Service. HCP Terraform does not return the tokens themselves.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Get-TfcMetricsToken -Organization "my-org"
#>
function Get-TfcMetricsToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    return Invoke-TfcApi -Uri "/organizations/$Organization/metrics-tokens"
}
