<#
.SYNOPSIS
    Creates a new policy set
.DESCRIPTION
    Creates a policy set to group policies and target workspaces or projects
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The policy set name
.PARAMETER Description
    Optional policy set description
.PARAMETER Global
    Whether this is a global policy set (applies to all workspaces)
.PARAMETER Kind
    Policy kind: sentinel, opa or tfpolicy
.PARAMETER Overridable
    Whether policy checks can be overridden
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
.PARAMETER WorkspaceIds
    The IDs of the workspaces that the policy set applies to
.PARAMETER ProjectIds
    The IDs of the projects that the policy set applies to
.PARAMETER StackIds
    The IDs of the Stacks that the policy set applies to (only for the kind tfpolicy)
.PARAMETER ExcludedWorkspaceIds
    The IDs of the workspaces that the policy set leaves out
.PARAMETER ExcludedProjectIds
    The IDs of the projects that a global policy set leaves out
.PARAMETER ExcludedStackIds
    The IDs of the Stacks that the policy set leaves out (only for the kind tfpolicy)
.PARAMETER ScopingType
    What decides where the policy set applies: explicit for the lists of IDs, tag for -TagSelectors
.PARAMETER TagSelectors
    The tags of the workspaces that the policy set applies to (needs -TagMatchingLogic), each a hashtable with key and value, such as @{ key = "env"; value = "prod" }.
    A global policy set leaves workspaces out with exclude = $true. A workspace or project must have the tag already
.PARAMETER PolicyUpdatePatterns
    Patterns for the files of the repository whose changes update the policy set, such as "policies/**/*"
.EXAMPLE
    New-TfcPolicySet -OrganizationName "my-org" -Name "production-policies" -Kind "sentinel"
.EXAMPLE
    New-TfcPolicySet -OrganizationName "my-org" -Name "production" -Kind "sentinel" -TagMatchingLogic "any" -TagSelectors @{ key = "env"; value = "prod" }
.OUTPUTS
    PSCustomObject representing the created policy set
#>
function New-TfcPolicySet {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $true)]
        [string]$Name,
        [Parameter(Mandatory = $false)]
        [string]$Description,
        [Parameter(Mandatory = $false)]
        [switch]$Global,
        [Parameter(Mandatory = $true)]
        [ValidateSet("sentinel", "opa", "tfpolicy")]
        [string]$Kind,
        [Parameter(Mandatory = $false)]
        [switch]$Overridable,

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
        [string]$TagMatchingLogic,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$WorkspaceIds,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$ProjectIds,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$StackIds,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$ExcludedWorkspaceIds,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$ExcludedProjectIds,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$ExcludedStackIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('explicit', 'tag')]
        [string]$ScopingType,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [hashtable[]]$TagSelectors,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$PolicyUpdatePatterns
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "policy-sets"
            attributes = @{
                name = $Name
                kind = $Kind
                global = $Global.IsPresent
                overridable = $Overridable.IsPresent
            }
        }
    }

    if ($Description) {
        $body.data.attributes.description = $Description
    }

    if ($PSBoundParameters.ContainsKey('AgentEnabled')) { $body.data.attributes.'agent-enabled' = $AgentEnabled }
    if ($PolicyToolVersion) { $body.data.attributes.'policy-tool-version' = $PolicyToolVersion }
    if ($VcsRepo) { $body.data.attributes.'vcs-repo' = $VcsRepo }
    if ($PoliciesPath) { $body.data.attributes.'policies-path' = $PoliciesPath }
    if ($TagMatchingLogic) { $body.data.attributes.'tag-selector-matching-logic' = $TagMatchingLogic }

    $scope = ConvertTo-PolicySetScope -Parameters $PSBoundParameters
    $body.data.attributes += $scope.attributes
    if ($scope.relationships.Count -gt 0) { $body.data.relationships = $scope.relationships }

    $jsonBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy Set '$Name'", "Create")) {
        Write-Verbose "Creating policy set: $Name in organization $OrganizationName"
        return Invoke-TfcApi -Uri "/organizations/$OrganizationName/policy-sets" -Method POST -Body $jsonBody
    }
}
