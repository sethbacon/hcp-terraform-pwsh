<#
.SYNOPSIS
    Applies a policy set to workspaces with certain tags
.DESCRIPTION
    Adds tag selectors to a policy set. The tags must exist in the organization, and the policy set needs to know whether one or
    all selectors have to match: set that with -TagMatchingLogic of New-TfcPolicySet or Update-TfcPolicySet. A policy set with
    tag selectors cannot also have workspaces, projects or Stacks.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER TagSelectors
    The tags, each a hashtable with key and value. Without a value, a selector matches tags that have only the key
.PARAMETER Exclude
    Exclude the workspaces with these tags from a global policy set
.EXAMPLE
    Add-TfcPolicySetTagSelector -PolicySetId "polset-123" -TagSelectors @{ key = "env"; value = "production" }
.EXAMPLE
    Add-TfcPolicySetTagSelector -PolicySetId "polset-123" -TagSelectors @{ key = "sandbox" } -Exclude
#>
function Add-TfcPolicySetTagSelector {
    [OutputType([bool])]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,

        [Parameter(Mandatory = $true)]
        [hashtable[]]$TagSelectors,

        [Parameter(Mandatory = $false)]
        [switch]$Exclude
    )

    $body = @{
        data = @($TagSelectors | ForEach-Object { @{ 'tag-key' = $_.key; 'tag-value' = $_.value; 'is-exclude' = [bool]$Exclude } })
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Add tag selectors")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/tag-selectors" -Method POST -Body $body | Out-Null
        return $true
    }
}
