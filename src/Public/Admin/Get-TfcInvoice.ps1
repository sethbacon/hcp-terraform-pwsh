<#
.SYNOPSIS
    List invoices
.DESCRIPTION
    Retrieves the earlier invoices of an organization that pays by credit card. Only in HCP Terraform.
.PARAMETER OrganizationName
    The name of the organization
.EXAMPLE
    Get-TfcInvoice -OrganizationName my-org
#>
function Get-TfcInvoice {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName
    )

    Initialize-TfcConnection
    Write-Verbose "Getting invoices for organization: $OrganizationName"
    return Invoke-TfcApi -Uri "/organizations/$OrganizationName/invoices" -Method GET
}
