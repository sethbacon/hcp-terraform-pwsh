<#
.SYNOPSIS
    Lists the filter values for pre-written policies
.DESCRIPTION
    Retrieves the providers, services, resource types and compliance frameworks that Get-TfcPrewrittenPolicy can filter by.
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER Kind
    Only list the compliance frameworks that have policies of this kind
.EXAMPLE
    Get-TfcPrewrittenPolicyFilterOption -OrganizationName "my-org"
.EXAMPLE
    (Get-TfcPrewrittenPolicyFilterOption -OrganizationName "my-org" -Kind sentinel).data.attributes.libraries
#>
function Get-TfcPrewrittenPolicyFilterOption {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('sentinel', 'tfpolicy')]
        [string]$Kind
    )

    $uri = "/ootb-policies/filter-options?organization_name=$OrganizationName"
    if ($Kind) { $uri += "&filter[kind]=$Kind" }

    return Invoke-TfcApi -Uri $uri
}
