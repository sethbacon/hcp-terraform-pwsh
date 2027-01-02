<#
.SYNOPSIS
    Updates a tool version of Terraform Enterprise
.DESCRIPTION
    Changes a version of Terraform, OPA, Sentinel or the Terraform policy plugin, for example to disable it. What is not given stays
    as it is. Only for site administrators of Terraform Enterprise.
.PARAMETER Tool
    The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
.PARAMETER ToolVersionId
    The ID of the version (format: tool-xxxxx)
.PARAMETER Version
    The new version number
.PARAMETER Archs
    A hashtable for each build, with url (the download address), sha (the SHA-256 checksum), os and arch. Without os and arch it is
    linux and amd64. These take the place of all builds so far, so name the ones to keep too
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
    Update-TfcToolVersion -Tool terraform -ToolVersionId "tool-123" -Enabled $false
.EXAMPLE
    Update-TfcToolVersion -Tool opa -ToolVersionId "tool-123" -Deprecated $true -DeprecatedReason "Use 1.0.0 or newer"
#>
function Update-TfcToolVersion {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('terraform', 'opa', 'sentinel', 'tfpolicy')]
        [string]$Tool,

        [Parameter(Mandatory = $true)]
        [string]$ToolVersionId,

        [Parameter(Mandatory = $false)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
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
    if ($data.attributes.Count -eq 0) { throw "At least one attribute must be specified for update" }
    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("$Tool version: $ToolVersionId", "Update tool version")) {
        return Invoke-TfcApi -Uri "/admin/$($data.type)/$ToolVersionId" -Method PATCH -Body $body
    }
}
