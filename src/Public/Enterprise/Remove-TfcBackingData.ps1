<#
.SYNOPSIS
    Deletes the files of a plan, apply, assessment, configuration version or state version
.DESCRIPTION
    Marks the files for deletion. Terraform Enterprise deletes them after some days, and until then Restore-TfcBackingData brings them
    back. The current configuration version and the current state version cannot be deleted. Only in Terraform Enterprise.
.PARAMETER Type
    What the ID belongs to: plan, apply, assessment, configuration-version or state-version
.PARAMETER Id
    The ID of the plan, apply, assessment, configuration version or state version
.PARAMETER Permanent
    Delete files for good that are already marked for deletion. Nothing can bring them back
.EXAMPLE
    Remove-TfcBackingData -Type state-version -Id "sv-abc123"
.EXAMPLE
    Remove-TfcBackingData -Type state-version -Id "sv-abc123" -Permanent
#>
function Remove-TfcBackingData {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('plan', 'apply', 'assessment', 'configuration-version', 'state-version')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [switch]$Permanent
    )

    $action = if ($Permanent) { 'permanently-delete' } else { 'soft-delete' }
    $uri = Get-BackingDataUri -Type $Type -Id $Id -Action $action

    if ($PSCmdlet.ShouldProcess("$($Type): $Id", $(if ($Permanent) { 'Delete the files for good' } else { 'Mark the files for deletion' }))) {
        Invoke-TfcApi -Uri $uri -Method POST | Out-Null
        return $true
    }
}
