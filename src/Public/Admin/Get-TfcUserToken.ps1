<#
.SYNOPSIS
    Gets user tokens
.DESCRIPTION
    Retrieves API tokens for the current user
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcUserToken
.OUTPUTS
    PSCustomObject representing user tokens
#>
function Get-TfcUserToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting user tokens"
    $user = Invoke-TfcApi -Uri "/account/details"
    return Invoke-TfcApi -Uri "/users/$($user.data.id)/authentication-tokens" -AllPages:$AllPages
}
