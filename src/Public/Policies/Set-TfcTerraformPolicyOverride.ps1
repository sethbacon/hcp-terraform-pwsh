<#
.SYNOPSIS
    Overrides a failed Terraform policy evaluation
.DESCRIPTION
    Lets a run go on whose evaluation waits for an override. This is only possible when all failed policies have the enforcement
    level mandatory_overridable.
.PARAMETER EvaluationId
    The ID of the evaluation (format: tfpeval-xxxxx)
.PARAMETER Comment
    The reason for the override
.EXAMPLE
    Set-TfcTerraformPolicyOverride -EvaluationId "tfpeval-123" -Comment "Approved exception for this run"
#>
function Set-TfcTerraformPolicyOverride {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$EvaluationId,

        [Parameter(Mandatory = $false)]
        [string]$Comment
    )

    $body = @{ comment = $(if ($Comment) { $Comment }) } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Terraform Policy Evaluation: $EvaluationId", "Override")) {
        return Invoke-TfcApi -Uri "/tf-policy-evaluations/$EvaluationId/actions/override" -Method POST -Body $body
    }
}
