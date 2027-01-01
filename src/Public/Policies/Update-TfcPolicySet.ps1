<#
.SYNOPSIS
    Updates an existing policy set
.DESCRIPTION
    Updates a policy set's metadata or targeting
.PARAMETER PolicySetId
    The policy set ID
.PARAMETER Name
    Optional new name
.PARAMETER Description
    Optional new description
.PARAMETER Global
    Optional global setting
.PARAMETER Overridable
    Optional overridable setting
.PARAMETER AgentEnabled
    Whether the policies run in the agent, which Sentinel policies need to be overridable. Only for the kind sentinel
.PARAMETER PolicyToolVersion
    The version of Sentinel or OPA that evaluates the policies, such as 0.40.0
.PARAMETER VcsRepo
    The repository with the policies, as a hashtable with identifier, branch, oauth-token-id and so on
.PARAMETER PoliciesPath
    The folder in the repository that has the policies
.PARAMETER TagMatchingLogic
    Whether any or all tag selectors must match a workspace. Add selectors with Add-TfcPolicySetTagSelector
.EXAMPLE
    Update-TfcPolicySet -PolicySetId "polset-123" -Global
.OUTPUTS
    PSCustomObject representing the updated policy set
#>
function Update-TfcPolicySet {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$PolicySetId,
        [Parameter(Mandatory = $false)]
        [string]$Name,
        [Parameter(Mandatory = $false)]
        [string]$Description,
        [Parameter(Mandatory = $false)]
        [bool]$Global,
        [Parameter(Mandatory = $false)]
        [bool]$Overridable,

        [Parameter(Mandatory = $false)]
        [bool]$AgentEnabled,

        [Parameter(Mandatory = $false)]
        [string]$PolicyToolVersion,

        [Parameter(Mandatory = $false)]
        [hashtable]$VcsRepo,

        [Parameter(Mandatory = $false)]
        [string]$PoliciesPath,

        [Parameter(Mandatory = $false)]
        [ValidateSet("any", "all")]
        [string]$TagMatchingLogic
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "policy-sets"
            attributes = @{}
        }
    }

    if ($PSBoundParameters.ContainsKey('Name')) { $body.data.attributes.name = $Name }
    if ($PSBoundParameters.ContainsKey('Description')) { $body.data.attributes.description = $Description }
    if ($PSBoundParameters.ContainsKey('Global')) { $body.data.attributes.global = $Global }
    if ($PSBoundParameters.ContainsKey('Overridable')) { $body.data.attributes.overridable = $Overridable }

    if ($PSBoundParameters.ContainsKey('AgentEnabled')) { $body.data.attributes.'agent-enabled' = $AgentEnabled }
    if ($PSBoundParameters.ContainsKey('PolicyToolVersion')) { $body.data.attributes.'policy-tool-version' = $PolicyToolVersion }
    if ($VcsRepo) { $body.data.attributes.'vcs-repo' = $VcsRepo }
    if ($PSBoundParameters.ContainsKey('PoliciesPath')) { $body.data.attributes.'policies-path' = $PoliciesPath }
    if ($TagMatchingLogic) { $body.data.attributes.'tag-selector-matching-logic' = $TagMatchingLogic }

    $jsonBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy Set '$PolicySetId'", "Update")) {
        Write-Verbose "Updating policy set: $PolicySetId"
        return Invoke-TfcApi -Uri "/policy-sets/$PolicySetId" -Method PATCH -Body $jsonBody
    }
}
