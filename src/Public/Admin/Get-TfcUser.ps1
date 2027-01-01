<#
.SYNOPSIS
    Gets a user by ID
.DESCRIPTION
    Retrieves the name and the picture of a user. The ID comes from other answers, for example the members of a team or the creator of a run.
.PARAMETER UserId
    The ID of the user (format: user-xxxxx)
.EXAMPLE
    Get-TfcUser -UserId "user-123"
#>
function Get-TfcUser {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserId
    )

    return Invoke-TfcApi -Uri "/users/$UserId"
}
