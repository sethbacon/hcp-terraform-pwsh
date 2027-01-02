<#
.SYNOPSIS
    Gets SSH keys for an organization
.DESCRIPTION
    Retrieves SSH keys used for accessing private Git repositories
.PARAMETER Organization
    The organization name
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcSSHKey -Organization "my-org"
.OUTPUTS
    PSCustomObject representing SSH keys
#>
function Get-TfcSSHKey {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting SSH keys for organization: $Organization"
    return Invoke-TfcApi -Uri "/organizations/$Organization/ssh-keys" -AllPages:$AllPages
}
