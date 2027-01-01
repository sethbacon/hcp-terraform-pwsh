<#
.SYNOPSIS
    Removes a policy set parameter
.DESCRIPTION
    Deletes a parameter from a policy set in Terraform Cloud
.PARAMETER PolicySetId
    The ID of the policy set that owns the parameter
.PARAMETER ParameterId
    The ID of the parameter to remove
.EXAMPLE
    Remove-TfcPolicySetParameter -PolicySetId "polset-123" -ParameterId "var-456"
.OUTPUTS
    Boolean indicating success
#>
function Remove-TfcPolicySetParameter {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,

        [Parameter(Mandatory = $true)]
        [string]$ParameterId
    )

    if ($PSCmdlet.ShouldProcess("Parameter $ParameterId", "Delete policy set parameter")) {
        Write-Verbose "Deleting policy set parameter: $ParameterId"
        try {
            Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/parameters/$ParameterId" -Method DELETE
            return $true
        }
        catch {
            Write-Error "Failed to delete policy set parameter: $_"
            return $false
        }
    }
}
