<#
.SYNOPSIS
    Gets one pre-written policy
.DESCRIPTION
    Retrieves the description, the provider, the service and the resource types of a policy that HashiCorp maintains.
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER PolicyId
    The ID of the pre-written policy (format: ootbpol-xxxxx)
.EXAMPLE
    Get-TfcPrewrittenPolicyDetails -OrganizationName "my-org" -PolicyId "ootbpol-123"
#>
function Get-TfcPrewrittenPolicyDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$PolicyId
    )

    return Invoke-TfcApi -Uri "/ootb-policies/${PolicyId}?organization_name=$OrganizationName"
}
