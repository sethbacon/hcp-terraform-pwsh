<#
.SYNOPSIS
    Adds a tool version to Terraform Enterprise
.DESCRIPTION
    Makes a version of Terraform, OPA, Sentinel or the Terraform policy plugin available. Only for site administrators of Terraform Enterprise.
.PARAMETER Tool
    The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
.PARAMETER Version
    The version number, such as 1.17.2 or 1.17.2-internal
.PARAMETER Archs
    A hashtable for each build, with url (the download address), sha (the SHA-256 checksum), os and arch. Without os and arch it is
    linux and amd64
.PARAMETER Official
    Whether this is an official release. An official version cannot be removed
.PARAMETER Enabled
    Whether workspaces and policy sets may use the version
.PARAMETER Beta
    Whether this is a beta version
.PARAMETER Deprecated
    Whether the version is deprecated
.PARAMETER DeprecatedReason
    Why the version is deprecated
.EXAMPLE
    New-TfcToolVersion -Tool terraform -Version "1.17.2" -Archs @{ url = "https://example.com/terraform_1.17.2_linux_amd64.zip"; sha = "63a5a4..." }
.EXAMPLE
    New-TfcToolVersion -Tool opa -Version "1.0.0" -Enabled $false -Archs @(
        @{ url = "https://example.com/opa_linux_amd64_static"; sha = "633829..."; os = "linux"; arch = "amd64" }
        @{ url = "https://example.com/opa_linux_arm64_static"; sha = "883e22..."; os = "linux"; arch = "arm64" }
    )
#>
function New-TfcToolVersion {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('terraform', 'opa', 'sentinel', 'tfpolicy')]
        [string]$Tool,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [hashtable[]]$Archs,

        [Parameter(Mandatory = $false)]
        [bool]$Official,

        [Parameter(Mandatory = $false)]
        [bool]$Enabled,

        [Parameter(Mandatory = $false)]
        [bool]$Beta,

        [Parameter(Mandatory = $false)]
        [bool]$Deprecated,

        [Parameter(Mandatory = $false)]
        [string]$DeprecatedReason
    )

    $data = ConvertTo-ToolVersionData -Parameters $PSBoundParameters
    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("$Tool $Version", "Add tool version")) {
        return Invoke-TfcApi -Uri "/admin/$($data.type)" -Method POST -Body $body
    }
}
