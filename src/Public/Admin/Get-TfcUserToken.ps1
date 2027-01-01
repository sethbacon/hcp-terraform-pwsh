<#
.SYNOPSIS
    Gets user tokens
.DESCRIPTION
    Retrieves API tokens for the current user
.EXAMPLE
    Get-TfcUserToken
.OUTPUTS
    PSCustomObject representing user tokens
#>
function Get-TfcUserToken {
    [CmdletBinding()]
    param()

    Write-Verbose "Getting user tokens"
    $user = Invoke-TfcApi -Uri "/account/details"
    return Invoke-TfcApi -Uri "/users/$($user.data.id)/authentication-tokens"
}
