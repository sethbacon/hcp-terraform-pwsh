<#
.SYNOPSIS
    Removes a tool version from Terraform Enterprise
.DESCRIPTION
    Removes a version of Terraform, OPA, Sentinel or the Terraform policy plugin. Terraform Enterprise refuses this for official versions
    and for versions in use: disable those with Update-TfcToolVersion. Only for site administrators of Terraform Enterprise.
.PARAMETER Tool
    The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
.PARAMETER ToolVersionId
    The ID of the version (format: tool-xxxxx)
.EXAMPLE
    Remove-TfcToolVersion -Tool terraform -ToolVersionId "tool-123"
#>
function Remove-TfcToolVersion {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('terraform', 'opa', 'sentinel', 'tfpolicy')]
        [string]$Tool,

        [Parameter(Mandatory = $true)]
        [string]$ToolVersionId
    )

    if ($PSCmdlet.ShouldProcess("$Tool version: $ToolVersionId", "Remove tool version")) {
        Invoke-TfcApi -Uri "/admin/$($Tool.ToLowerInvariant())-versions/$ToolVersionId" -Method DELETE | Out-Null
        return $true
    }
}
