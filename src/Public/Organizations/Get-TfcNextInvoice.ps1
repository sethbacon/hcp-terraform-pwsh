<#
.SYNOPSIS
    Gets the next invoice for an organization
.DESCRIPTION
    Retrieves the upcoming invoice of an organization that pays by credit card. Only in HCP Terraform.
.PARAMETER Organization
    The organization name
.EXAMPLE
    Get-TfcNextInvoice -Organization "my-org"
.OUTPUTS
    PSCustomObject representing the next invoice
#>
function Get-TfcNextInvoice {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization
    )

    Write-Verbose "Getting next invoice for organization: $Organization"
    return Invoke-TfcApi -Uri "/organizations/$Organization/invoices/next"
}
