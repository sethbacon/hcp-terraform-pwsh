<#
.SYNOPSIS
    Lists HashiCorp's pre-written policies
.DESCRIPTION
    Retrieves the policies that HashiCorp maintains for the large cloud providers and compliance frameworks.
    Get-TfcPrewrittenPolicyFilterOption lists the values for the filters.
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER Name
    Only list policies with this text in their name
.PARAMETER Kind
    Only list policies of this kind
.PARAMETER Provider
    Only list policies for these cloud providers, such as aws
.PARAMETER Service
    Only list policies for these services, such as s3
.PARAMETER GovernedResource
    Only list policies for these resource types, such as aws_s3_bucket
.PARAMETER Library
    Only list policies of these compliance frameworks, such as cis-aws
.PARAMETER ExcludePolicySetId
    Leave out the policies that this policy set already has
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.PARAMETER Include
    Related objects to add to the answer, under included
.EXAMPLE
    Get-TfcPrewrittenPolicy -OrganizationName "my-org" -Kind sentinel -Provider aws -Service s3, ec2
.EXAMPLE
    (Get-TfcPrewrittenPolicy -OrganizationName "my-org" -Name "encryption" -AllPages).data.attributes.name
#>
function Get-TfcPrewrittenPolicy {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [ValidateSet('sentinel', 'tfpolicy')]
        [string]$Kind,

        [Parameter(Mandatory = $false)]
        [string[]]$Provider,

        [Parameter(Mandatory = $false)]
        [string[]]$Service,

        [Parameter(Mandatory = $false)]
        [string[]]$GovernedResource,

        [Parameter(Mandatory = $false)]
        [string[]]$Library,

        [Parameter(Mandatory = $false)]
        [string]$ExcludePolicySetId,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', '-name')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [ValidateSet('ootb-policy-libraries')]
        [string[]]$Include
    )

    $filters = [ordered]@{
        'search[name]'               = $Name
        'filter[kind]'               = $Kind
        'filter[provider]'           = $Provider -join ','
        'filter[service]'            = $Service -join ','
        'filter[governed-resources]' = $GovernedResource -join ','
        'filter[library]'            = $Library -join ','
        'filter[exclude_policy_set]' = $ExcludePolicySetId
        'sort'                       = $Sort
        'include'                    = $Include -join ','
    }

    $uri = "/ootb-policies?organization_name=$OrganizationName"
    foreach ($filter in $filters.GetEnumerator() | Where-Object Value) {
        $uri += "&$($filter.Key)=$([uri]::EscapeDataString($filter.Value))"
    }

    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
