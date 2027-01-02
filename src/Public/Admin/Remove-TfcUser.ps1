<#
.SYNOPSIS
    Deletes a user account
.DESCRIPTION
    Deletes the account of a user on the whole server. To remove someone from one organization, use Remove-TfcOrganizationMembership.
    The only owner of an organization cannot be deleted. Only for site administrators of Terraform Enterprise.
.PARAMETER UserId
    The ID of the user to delete (format: user-xxxxx)
.EXAMPLE
    Remove-TfcUser -UserId "user-123"
.OUTPUTS
    Boolean indicating success
#>
function Remove-TfcUser {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserId
    )

    if ($PSCmdlet.ShouldProcess("User $UserId", "Delete user account")) {
        Write-Verbose "Removing user: $UserId"
        Write-Warning "This will permanently delete the user account"

        try {
            Invoke-TfcApi -Uri "/admin/users/$UserId" -Method DELETE
            Write-Verbose "Successfully deleted user: $UserId"
            return $true
        } catch {
            Write-Error "Failed to delete user: $_"
            return $false
        }
    }

    return $false
}
