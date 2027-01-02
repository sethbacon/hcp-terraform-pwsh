<#
.SYNOPSIS
    Gets agent tokens for an agent pool
.DESCRIPTION
    Retrieves authentication tokens for agents
.PARAMETER AgentPoolId
    The agent pool ID
.PARAMETER Sort
    The order of the list. A minus in front reverses the order
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAgentToken -AgentPoolId "apool-abc123"
.OUTPUTS
    PSCustomObject representing agent tokens
#>
function Get-TfcAgentToken {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('created-at', '-created-at')]
        [string]$Sort,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting agent tokens for pool: $AgentPoolId"
    $uri = "/agent-pools/$AgentPoolId/authentication-tokens" + (ConvertTo-FilterQuery ([ordered]@{
        'sort' = $Sort
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
