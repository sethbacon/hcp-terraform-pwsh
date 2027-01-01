<#
.SYNOPSIS
    Removes tag selectors from a policy set
.DESCRIPTION
    Removes the tag selectors with the given keys and values.
.PARAMETER PolicySetId
    The ID of the policy set
.PARAMETER TagSelectors
    The tags, each a hashtable with key and value. Without a value, a selector matches tags that have only the key
.PARAMETER Exclude
    Remove selectors that exclude workspaces, and not those that include them
.EXAMPLE
    Remove-TfcPolicySetTagSelector -PolicySetId "polset-123" -TagSelectors @{ key = "env"; value = "production" }
#>
function Remove-TfcPolicySetTagSelector {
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

    if ($PSCmdlet.ShouldProcess("Policy Set: $PolicySetId", "Remove tag selectors")) {
        Invoke-TfcApi -Uri "/policy-sets/$PolicySetId/tag-selectors" -Method DELETE -Body $body | Out-Null
        return $true
    }
}
