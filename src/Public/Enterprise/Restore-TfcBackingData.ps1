<#
.SYNOPSIS
    Restores files that are marked for deletion
.DESCRIPTION
    Brings back the files of a plan, apply, assessment, configuration version or state version, as long as they are not deleted for good.
    Only in Terraform Enterprise.
.PARAMETER Type
    What the ID belongs to: plan, apply, assessment, configuration-version or state-version
.PARAMETER Id
    The ID of the plan, apply, assessment, configuration version or state version
.EXAMPLE
    Restore-TfcBackingData -Type state-version -Id "sv-abc123"
#>
function Restore-TfcBackingData {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('plan', 'apply', 'assessment', 'configuration-version', 'state-version')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string]$Id
    )

    $uri = Get-BackingDataUri -Type $Type -Id $Id -Action 'restore'

    if ($PSCmdlet.ShouldProcess("$($Type): $Id", 'Restore the files')) {
        Invoke-TfcApi -Uri $uri -Method POST | Out-Null
        return $true
    }
}
