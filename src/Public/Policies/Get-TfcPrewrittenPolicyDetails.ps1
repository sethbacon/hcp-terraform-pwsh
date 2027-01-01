<#
.SYNOPSIS
    Gets one pre-written policy
.DESCRIPTION
    Retrieves the description, the provider, the service and the resource types of a policy that HashiCorp maintains.
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER PolicyId
    The ID of the pre-written policy (format: ootbpol-xxxxx)
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcPrewrittenPolicyDetails -OrganizationName "my-org" -PolicyId "ootbpol-123"
#>
function Get-TfcPrewrittenPolicyDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$PolicyId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('ootb-policy-libraries')]
        [string[]]$Include
    )

    return Invoke-TfcApi -Uri "/ootb-policies/${PolicyId}?organization_name=$OrganizationName$(ConvertTo-FilterQuery -Append @{ include = $Include })"
}
