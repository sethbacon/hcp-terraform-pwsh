<#
.SYNOPSIS
    Uploads policy code content
.DESCRIPTION
    Uploads or updates the code content for a Sentinel or OPA policy
.PARAMETER PolicyId
    The policy ID
.PARAMETER PolicyCode
    The policy code content
.EXAMPLE
    Invoke-TfcPolicyUpload -PolicyId "pol-123" -PolicyCode $code
.OUTPUTS
    None
#>
function Invoke-TfcPolicyUpload {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicyId,
        [Parameter(Mandatory = $true)]
        [string]$PolicyCode
    )

    Initialize-TfcConnection

    if ($PSCmdlet.ShouldProcess("Policy '$PolicyId'", "Upload code")) {
        Write-Verbose "Uploading code of policy: $PolicyId"
        Invoke-TfcApi -Uri "/policies/$PolicyId/upload" -Method PUT -Body $PolicyCode -ContentType "application/octet-stream" | Out-Null
    }
}
