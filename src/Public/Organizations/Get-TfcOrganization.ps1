<#
.SYNOPSIS
    Gets organizations accessible to the current user
.DESCRIPTION
    Retrieves a list of organizations that the current user has access to
.PARAMETER Name
    Optional organization name to filter results
.PARAMETER AllPages
    Switch to retrieve all pages of results
.PARAMETER Search
    Only list organizations with this text in their name or notification email address. HCP Terraform then ignores -SearchName and -SearchEmail
.PARAMETER SearchName
    Only list organizations with this text in their name
.PARAMETER SearchEmail
    Only list organizations with this text in their notification email address
.EXAMPLE
    Get-TfcOrganization
.EXAMPLE
    Get-TfcOrganization -Name "my-org"
.OUTPUTS
    PSCustomObject or array of PSCustomObjects representing organizations
#>
function Get-TfcOrganization {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string]$SearchName,

        [Parameter(Mandatory = $false)]
        [string]$SearchEmail
    )

    if ($Name) {
        if ($Search -or $SearchName -or $SearchEmail) { throw "Search, SearchName, SearchEmail only work in a list, without Name" }
        Write-Verbose "Getting organization: $Name"
        return Invoke-TfcApi -Uri "/organizations/$Name"
    }
    else {
        Write-Verbose "Getting all organizations"
        $uri = '/organizations' + (ConvertTo-FilterQuery ([ordered]@{
            'q'        = $Search
            'q[name]'  = $SearchName
            'q[email]' = $SearchEmail
        }))
        return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
    }
}
