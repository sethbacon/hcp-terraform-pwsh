<#
.SYNOPSIS
    Lists the tool versions of Terraform Enterprise
.DESCRIPTION
    Shows the versions of Terraform, OPA, Sentinel or the Terraform policy plugin that Terraform Enterprise knows, and whether
    they are enabled. Only for site administrators of Terraform Enterprise.
.PARAMETER Tool
    The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
.PARAMETER ToolVersionId
    The ID of the version (format: tool-xxxxx)
.PARAMETER Version
    Only the version with exactly this number. -Search has no effect then
.PARAMETER Search
    Only versions that match this text, such as 1.1
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcToolVersion -Tool terraform -AllPages
.EXAMPLE
    Get-TfcToolVersion -Tool opa -Version "0.55.0"
#>
function Get-TfcToolVersion {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateSet('terraform', 'opa', 'sentinel', 'tfpolicy')]
        [string]$Tool,

        [Parameter(Mandatory = $true, Position = 1, ParameterSetName = 'Id')]
        [string]$ToolVersionId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Version,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Search,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [switch]$AllPages
    )

    $uri = "/admin/$($Tool.ToLowerInvariant())-versions"
    if ($ToolVersionId) { return Invoke-TfcApi -Uri "$uri/$ToolVersionId" }

    $query = ConvertTo-FilterQuery ([ordered]@{ 'filter%5Bversion%5D' = $Version; 'search%5Bversion%5D' = $Search })
    return Invoke-TfcApi -Uri "$uri$query" -AllPages:$AllPages
}
