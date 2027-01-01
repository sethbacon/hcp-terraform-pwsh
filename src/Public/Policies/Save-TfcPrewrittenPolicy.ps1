<#
.SYNOPSIS
    Downloads the code of a pre-written policy
.DESCRIPTION
    Saves the code of a policy that HashiCorp maintains to a file.
.PARAMETER PolicyId
    The ID of the pre-written policy (format: ootbpol-xxxxx)
.PARAMETER OutputPath
    The path of the file to write
.PARAMETER VersionId
    The ID of a version (format: ootbpolver-xxxxx), in place of the latest one
.EXAMPLE
    Save-TfcPrewrittenPolicy -PolicyId "ootbpol-123" -OutputPath "./policy.sentinel"
#>
function Save-TfcPrewrittenPolicy {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicyId,

        [Parameter(Mandatory = $true)]
        [string]$OutputPath,

        [Parameter(Mandatory = $false)]
        [string]$VersionId
    )

    Initialize-TfcConnection

    $uri = "$script:TfcApiBaseUri/ootb-policies/$PolicyId/download"
    if ($VersionId) { $uri += "?version=$VersionId" }

    Invoke-WebRequest -Uri $uri -OutFile $OutputPath -Authentication Bearer -Token $script:TfcToken -ErrorAction Stop
    return Get-Item -Path $OutputPath
}
