<#
.SYNOPSIS
    Converts the parameters of the organization functions to attributes of the API
#>
function ConvertTo-OrganizationAttribute {
    [OutputType([hashtable])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, object]]$Parameters
    )

    $names = @{
        AggregatedCommitStatusEnabled    = 'aggregated-commit-status-enabled'
        AllowForceDeleteWorkspaces       = 'allow-force-delete-workspaces'
        AssessmentsEnforced              = 'assessments-enforced'
        CollaboratorAuthPolicy           = 'collaborator-auth-policy'
        CostEstimationEnabled            = 'cost-estimation-enabled'
        DefaultAgentPoolId               = 'default-agent-pool-id'
        DefaultExecutionMode             = 'default-execution-mode'
        Email                            = 'email'
        EnforceHyok                      = 'enforce-hyok'
        NewName                          = 'name'
        OwnersTeamSamlRoleId             = 'owners-team-saml-role-id'
        RecoverableItemsEnabled          = 'recoverable-items-enabled'
        SendPassingStatuses              = 'send-passing-statuses-for-untriggered-speculative-plans'
        SessionRemember                  = 'session-remember'
        SessionTimeout                   = 'session-timeout'
        SpeculativePlanManagementEnabled = 'speculative-plan-management-enabled'
        StacksDefaultAgentPoolId         = 'stacks-default-agent-pool-id'
        StacksDefaultExecutionMode       = 'stacks-default-execution-mode'
        UserTokensEnabled                = 'user-tokens-enabled'
    }

    $attributes = @{}
    foreach ($name in $names.Keys) {
        if ($Parameters.ContainsKey($name)) { $attributes[$names[$name]] = $Parameters[$name] }
    }
    return $attributes
}
