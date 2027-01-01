<#
.SYNOPSIS
    Creates a policy set version
.DESCRIPTION
    Creates a version of a policy set that takes its policies from files but has no repository. Upload the files with
    Invoke-TfcPolicySetVersionUpload.
.PARAMETER PolicySetId
    The ID of the policy set
.EXAMPLE
    $version = New-TfcPolicySetVersion -PolicySetId "polset-123"
    Invoke-TfcPolicySetVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./policies.tar.gz"
#>
function New-TfcPolicySetVersion {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId
    )

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Create version")) {
        return Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/versions" -Method POST
    }
}
