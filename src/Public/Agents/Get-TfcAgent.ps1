<#
.SYNOPSIS
    Gets agents in an agent pool
.DESCRIPTION
    Retrieves agents registered to an agent pool
.PARAMETER AgentPoolId
    The agent pool ID
.PARAMETER LastPingSince
    Only list agents that reported at this time or later
.PARAMETER AllPages
    Switch to retrieve all pages of results
.EXAMPLE
    Get-TfcAgent -AgentPoolId "apool-abc123"
.EXAMPLE
    Get-TfcAgent -AgentPoolId "apool-123" -LastPingSince (Get-Date).AddHours(-1) -AllPages
.OUTPUTS
    PSCustomObject representing agents in the pool
#>
function Get-TfcAgent {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [datetime]$LastPingSince,

        [Parameter(Mandatory = $false)]
        [switch]$AllPages
    )

    Write-Verbose "Getting agents for pool: $AgentPoolId"
    $uri = "/agent-pools/$AgentPoolId/agents" + (ConvertTo-FilterQuery ([ordered]@{
        'filter[last-ping-since]' = $LastPingSince
    }))
    return Invoke-TfcApi -Uri $uri -AllPages:$AllPages
}
