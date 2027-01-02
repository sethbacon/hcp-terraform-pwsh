<#
.SYNOPSIS
    List admin users
.DESCRIPTION
    Retrieves all admin users in Terraform Cloud (requires admin access)
.PARAMETER Email
    Only list users with this email address
.PARAMETER Username
    Only list users with this username
.PARAMETER Admin
    $true lists only site administrators, $false only the others
.PARAMETER Suspended
    $true lists only suspended users, $false only the others
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAdminUser
.EXAMPLE
    Get-TfcAdminUser -Suspended $true -AllPages
#>
function Get-TfcAdminUser {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$Email,

        [Parameter(Mandatory = $false)]
        [string]$Username,

        [Parameter(Mandatory = $false)]
        [Nullable[bool]]$Admin,

        [Parameter(Mandatory = $false)]
        [Nullable[bool]]$Suspended,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    # The API has one search, which looks at the user name and the email address.
    if ($Email -and $Username) { throw "Specify Email or Username, not both" }

    $uri = "/admin/users" + (ConvertTo-FilterQuery ([ordered]@{
        'q'                 = if ($Email) { $Email } else { $Username }
        'filter[admin]'     = $Admin
        'filter[suspended]' = $Suspended
    }))
    Write-Verbose "Getting admin users"
    return Invoke-TfcApi -Uri $uri -Method GET -AllPages:$AllPages
}
