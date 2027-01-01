<#
.SYNOPSIS
    Gets an SSH key by ID
.DESCRIPTION
    Retrieves the name of an SSH key. HCP Terraform never returns the key itself.
.PARAMETER SSHKeyId
    The ID of the SSH key (format: sshkey-xxxxx)
.EXAMPLE
    Get-TfcSSHKeyDetails -SSHKeyId "sshkey-123"
#>
function Get-TfcSSHKeyDetails {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$SSHKeyId
    )

    return Invoke-TfcApi -Uri "/ssh-keys/$SSHKeyId"
}
