# For each function one or more calls, with the request that they must send:
#   arguments   the parameters of the call
#   request     the method and the address, or a list when the function sends several requests
#   body        the body of the request that has one
#   current     what the API answers to a GET, for a function that reads before it writes
#   result      $true when the function returns $true and not the answer, because the API answers without content
@{
    # Workspaces and projects
    'Get-TfcRemoteStateConsumer' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/relationships/remote-state-consumers' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; AllPages = $true }; request = 'GET /workspaces/ws-1/relationships/remote-state-consumers (all pages)' }
    )
    'Add-TfcRemoteStateConsumer' = @{
        arguments = @{ WorkspaceId = 'ws-1'; ConsumerWorkspaceIds = 'ws-2', 'ws-3' }; result = $true
        request = 'POST /workspaces/ws-1/relationships/remote-state-consumers'
        body = '{"data":[{"type":"workspaces","id":"ws-2"},{"type":"workspaces","id":"ws-3"}]}'
    }
    'Set-TfcRemoteStateConsumer' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-1'; ConsumerWorkspaceIds = 'ws-2' }; result = $true
            request = 'PATCH /workspaces/ws-1/relationships/remote-state-consumers'
            body = '{"data":[{"type":"workspaces","id":"ws-2"}]}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-1'; ConsumerWorkspaceIds = @() }; result = $true
            request = 'PATCH /workspaces/ws-1/relationships/remote-state-consumers'
            body = '{"data":[]}'
        }
    )
    'Remove-TfcRemoteStateConsumer' = @{
        arguments = @{ WorkspaceId = 'ws-1'; ConsumerWorkspaceIds = 'ws-2' }; result = $true
        request = 'DELETE /workspaces/ws-1/relationships/remote-state-consumers'
        body = '{"data":[{"type":"workspaces","id":"ws-2"}]}'
    }
    'Remove-TfcWorkspaceTag' = @{
        arguments = @{ Organization = 'my-org'; Workspace = 'app'; Tags = 'old', 'unused' }; result = $true
        request = 'GET /organizations/my-org/workspaces/app', 'DELETE /workspaces/x-answer/relationships/tags'
        body = '{"data":[{"type":"tags","attributes":{"name":"old"}},{"type":"tags","attributes":{"name":"unused"}}]}'
    }
    'Get-TfcWorkspaceTagBinding' = @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/relationships/tag-bindings' }
    'Get-TfcWorkspaceEffectiveTagBinding' = @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/effective-tag-bindings' }
    'Set-TfcWorkspaceTagBinding' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-1'; TagBindings = @{ key = 'env'; value = 'test' } }
            request = 'POST /workspaces/ws-1/relationships/tag-bindings', 'GET /workspaces/ws-1/relationships/tag-bindings'
            body = '{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}}]}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-1'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'team'; value = 'a' }; Replace = $true }
            request = 'PATCH /workspaces/ws-1/relationships/tag-bindings', 'GET /workspaces/ws-1/relationships/tag-bindings'
            body = '{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"team","value":"a"}}]}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-1'; TagBindings = @(); Replace = $true }
            request = 'PATCH /workspaces/ws-1/relationships/tag-bindings', 'GET /workspaces/ws-1/relationships/tag-bindings'
            body = '{"data":[]}'
        }
    )
    'Set-TfcProjectTagBinding' = @(
        @{
            # not the documented address: that one removes the other tags
            arguments = @{ ProjectId = 'prj-1'; TagBindings = @{ key = 'env'; value = 'test' } }
            request = 'PATCH /projects/prj-1/tag-bindings'
            body = '{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}}]}'
        }
        @{
            arguments = @{ ProjectId = 'prj-1'; TagBindings = @(); Replace = $true }
            request = 'PATCH /projects/prj-1/relationships/tag-bindings', 'GET /projects/prj-1/relationships/tag-bindings'
            body = '{"data":[]}'
        }
    )
    'Get-TfcProjectTagBinding' = @{ arguments = @{ ProjectId = 'prj-1' }; request = 'GET /projects/prj-1/relationships/tag-bindings' }
    'Show-TfcWorkspace' = @(
        @{ arguments = @{ Organization = 'my-org'; WorkspaceName = 'app' }; request = 'GET /organizations/my-org/workspaces/app' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; Include = 'outputs', 'readme' }; request = 'GET /workspaces/ws-1?include=outputs,readme' }
    )
    'Remove-TfcWorkspaceSafely' = @(
        @{
            arguments = @{ Organization = 'my-org'; WorkspaceName = 'app' }; result = $true
            request = 'GET /organizations/my-org/workspaces/app', 'POST /workspaces/x-answer/actions/safe-delete'
        }
        @{
            arguments = @{ Organization = 'my-org'; WorkspaceName = 'app'; Force = $true }; result = $true
            request = 'GET /organizations/my-org/workspaces/app', 'DELETE /workspaces/x-answer'
        }
    )

    # Run tasks
    'Get-TfcWorkspaceRunTaskDetails' = @{ arguments = @{ WorkspaceId = 'ws-1'; WorkspaceTaskId = 'wstask-1' }; request = 'GET /workspaces/ws-1/tasks/wstask-1' }
    'Get-TfcRunTaskStageDetails' = @{ arguments = @{ TaskStageId = 'ts-1' }; request = 'GET /task-stages/ts-1' }
    'Set-TfcRunTaskStageOverride' = @{ arguments = @{ TaskStageId = 'ts-1' }; request = 'POST /task-stages/ts-1/actions/override' }
    'Get-TfcRunTaskConfig' = @(
        @{ arguments = @{ Organization = 'my-org'; ProjectId = 'prj-1' }; request = 'GET /organizations/my-org/task-configs?filter[target_type]=projects&filter[target_id]=prj-1' }
        @{ arguments = @{ Organization = 'my-org'; ProjectId = 'prj-1'; AllPages = $true }; request = 'GET /organizations/my-org/task-configs?filter[target_type]=projects&filter[target_id]=prj-1 (all pages)' }
    )
    'New-TfcRunTaskConfig' = @(
        @{
            arguments = @{ Organization = 'my-org'; RunTaskId = 'task-1'; EnforcementLevel = 'advisory'; Global = $true }
            request = 'GET /organizations/my-org', 'POST /organizations/my-org/task-configs'
            body = '{"data":{"type":"task-configs","attributes":{"global":true,"enforcement-level":"advisory","allowed-stages":["post_plan"]},"relationships":{"task":{"data":{"type":"tasks","id":"task-1"}},"owner":{"data":{"type":"organizations","id":"x-answer"}}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; RunTaskId = 'task-1'; EnforcementLevel = 'mandatory'; Stages = 'pre_plan', 'pre_apply'; ProjectIds = 'prj-1', 'prj-2' }
            request = 'GET /organizations/my-org', 'POST /organizations/my-org/task-configs'
            body = '{"data":{"type":"task-configs","attributes":{"global":false,"enforcement-level":"mandatory","allowed-stages":["pre_plan","pre_apply"]},"relationships":{"task":{"data":{"type":"tasks","id":"task-1"}},"owner":{"data":{"type":"organizations","id":"x-answer"}},"projects":{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]}}}}'
        }
    )
    'Update-TfcRunTaskConfig' = @(
        @{
            # an update replaces everything, so it must repeat what stays
            arguments = @{ TaskConfigId = 'taskcfg-1'; EnforcementLevel = 'advisory' }
            current = @{ id = 'taskcfg-1'; attributes = @{ global = $false; 'enforcement-level' = 'mandatory'; 'allowed-stages' = @('pre_plan', 'post_plan') }; relationships = @{ projects = @{ data = @(@{ id = 'prj-1' }, @{ id = 'prj-2' }) } } }
            request = 'GET /task-configs/taskcfg-1', 'PATCH /task-configs/taskcfg-1'
            body = '{"data":{"type":"task-configs","id":"taskcfg-1","attributes":{"global":false,"enforcement-level":"advisory","allowed-stages":["pre_plan","post_plan"]},"relationships":{"projects":{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]}}}}'
        }
        @{
            arguments = @{ TaskConfigId = 'taskcfg-1'; Stages = 'pre_apply'; ProjectIds = 'prj-3' }
            current = @{ id = 'taskcfg-1'; attributes = @{ global = $false; 'enforcement-level' = 'mandatory'; 'allowed-stages' = @('pre_plan', 'post_plan') }; relationships = @{ projects = @{ data = @(@{ id = 'prj-1' }, @{ id = 'prj-2' }) } } }
            request = 'GET /task-configs/taskcfg-1', 'PATCH /task-configs/taskcfg-1'
            body = '{"data":{"type":"task-configs","id":"taskcfg-1","attributes":{"global":false,"enforcement-level":"mandatory","allowed-stages":["pre_apply"]},"relationships":{"projects":{"data":[{"type":"projects","id":"prj-3"}]}}}}'
        }
        @{
            arguments = @{ TaskConfigId = 'taskcfg-1'; Global = $true }
            current = @{ id = 'taskcfg-1'; attributes = @{ global = $false; 'enforcement-level' = 'mandatory'; 'allowed-stages' = @('pre_plan', 'post_plan') }; relationships = @{ projects = @{ data = @(@{ id = 'prj-1' }, @{ id = 'prj-2' }) } } }
            request = 'GET /task-configs/taskcfg-1', 'PATCH /task-configs/taskcfg-1'
            body = '{"data":{"type":"task-configs","id":"taskcfg-1","attributes":{"global":true,"enforcement-level":"mandatory","allowed-stages":["pre_plan","post_plan"]}}}'
        }
    )
    'Remove-TfcRunTaskConfig' = @{ arguments = @{ TaskConfigId = 'taskcfg-1' }; result = $true; request = 'DELETE /task-configs/taskcfg-1' }

    # Plans and state
    'Get-TfcPlanSanitized' = @(
        @{ arguments = @{ PlanId = 'plan-1' }; request = 'GET /plans/plan-1/sanitized-plan' }
        @{ arguments = @{ RunId = 'run-1' }; request = 'GET /runs/run-1/plan/sanitized-plan' }
    )
    'Get-TfcPlanJson' = @(
        @{ arguments = @{ PlanId = 'plan-1' }; request = 'GET /plans/plan-1/json-output' }
        @{ arguments = @{ RunId = 'run-1' }; request = 'GET /runs/run-1/plan/json-output' }
    )
    'Get-TfcCurrentStateVersionOutput' = @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/current-state-version-outputs' }

    # Policies
    'Add-TfcPolicySetWorkspaceExclusion' = @{
        arguments = @{ PolicySetId = 'polset-1'; WorkspaceIds = 'x-1', 'x-2' }; result = $true
        request = 'POST /policy-sets/polset-1/relationships/workspace-exclusions'
        body = '{"data":[{"type":"workspaces","id":"x-1"},{"type":"workspaces","id":"x-2"}]}'
    }
    'Remove-TfcPolicySetWorkspaceExclusion' = @{
        arguments = @{ PolicySetId = 'polset-1'; WorkspaceIds = 'x-1', 'x-2' }; result = $true
        request = 'DELETE /policy-sets/polset-1/relationships/workspace-exclusions'
        body = '{"data":[{"type":"workspaces","id":"x-1"},{"type":"workspaces","id":"x-2"}]}'
    }
    'Add-TfcPolicySetProjectExclusion' = @{
        arguments = @{ PolicySetId = 'polset-1'; ProjectIds = 'x-1', 'x-2' }; result = $true
        request = 'POST /policy-sets/polset-1/relationships/project-exclusions'
        body = '{"data":[{"type":"projects","id":"x-1"},{"type":"projects","id":"x-2"}]}'
    }
    'Remove-TfcPolicySetProjectExclusion' = @{
        arguments = @{ PolicySetId = 'polset-1'; ProjectIds = 'x-1', 'x-2' }; result = $true
        request = 'DELETE /policy-sets/polset-1/relationships/project-exclusions'
        body = '{"data":[{"type":"projects","id":"x-1"},{"type":"projects","id":"x-2"}]}'
    }
    'Set-TfcPolicySetStack' = @{
        arguments = @{ PolicySetId = 'polset-1'; StackIds = 'x-1', 'x-2' }; result = $true
        request = 'POST /policy-sets/polset-1/relationships/stacks'
        body = '{"data":[{"type":"stacks","id":"x-1"},{"type":"stacks","id":"x-2"}]}'
    }
    'Remove-TfcPolicySetStack' = @{
        arguments = @{ PolicySetId = 'polset-1'; StackIds = 'x-1', 'x-2' }; result = $true
        request = 'DELETE /policy-sets/polset-1/relationships/stacks'
        body = '{"data":[{"type":"stacks","id":"x-1"},{"type":"stacks","id":"x-2"}]}'
    }
    'Add-TfcPolicySetStackExclusion' = @{
        arguments = @{ PolicySetId = 'polset-1'; StackIds = 'x-1', 'x-2' }; result = $true
        request = 'POST /policy-sets/polset-1/relationships/stack-exclusions'
        body = '{"data":[{"type":"stacks","id":"x-1"},{"type":"stacks","id":"x-2"}]}'
    }
    'Remove-TfcPolicySetStackExclusion' = @{
        arguments = @{ PolicySetId = 'polset-1'; StackIds = 'x-1', 'x-2' }; result = $true
        request = 'DELETE /policy-sets/polset-1/relationships/stack-exclusions'
        body = '{"data":[{"type":"stacks","id":"x-1"},{"type":"stacks","id":"x-2"}]}'
    }
    'Add-TfcPolicySetTagSelector' = @(
        @{
            arguments = @{ PolicySetId = 'polset-1'; TagSelectors = @{ key = 'env'; value = 'test' } }; result = $true
            request = 'POST /policy-sets/polset-1/tag-selectors'
            body = '{"data":[{"tag-key":"env","tag-value":"test","is-exclude":false}]}'
        }
        @{
            arguments = @{ PolicySetId = 'polset-1'; TagSelectors = @{ key = 'sandbox' }; Exclude = $true }; result = $true
            request = 'POST /policy-sets/polset-1/tag-selectors'
            body = '{"data":[{"tag-key":"sandbox","tag-value":null,"is-exclude":true}]}'
        }
    )
    'Remove-TfcPolicySetTagSelector' = @{
        arguments = @{ PolicySetId = 'polset-1'; TagSelectors = @{ key = 'env'; value = 'test' } }; result = $true
        request = 'DELETE /policy-sets/polset-1/tag-selectors'
        body = '{"data":[{"tag-key":"env","tag-value":"test","is-exclude":false}]}'
    }
    'New-TfcPolicySetVersion' = @{ arguments = @{ PolicySetId = 'polset-1' }; request = 'POST /policy-sets/polset-1/versions' }
    'Get-TfcPolicySetVersion' = @{ arguments = @{ PolicySetVersionId = 'polsetver-1' }; request = 'GET /policy-set-versions/polsetver-1' }
    'New-TfcPolicySet' = @{
        arguments = @{ OrganizationName = 'my-org'; Name = 'set'; Kind = 'sentinel'; AgentEnabled = $true; PolicyToolVersion = '0.40.0'; VcsRepo = @{ identifier = 'org/repo' }; PoliciesPath = '/policies'; TagMatchingLogic = 'any' }
        request = 'POST /organizations/my-org/policy-sets'
        body = '{"data":{"type":"policy-sets","attributes":{"name":"set","kind":"sentinel","global":false,"overridable":false,"agent-enabled":true,"policy-tool-version":"0.40.0","vcs-repo":{"identifier":"org/repo"},"policies-path":"/policies","tag-selector-matching-logic":"any"}}}'
    }
    'Update-TfcPolicySet' = @{
        arguments = @{ PolicySetId = 'polset-1'; AgentEnabled = $false; PolicyToolVersion = '0.40.0'; VcsRepo = @{ identifier = 'org/repo' }; PoliciesPath = '/policies'; TagMatchingLogic = 'all' }
        request = 'PATCH /policy-sets/polset-1'
        body = '{"data":{"type":"policy-sets","attributes":{"agent-enabled":false,"policy-tool-version":"0.40.0","vcs-repo":{"identifier":"org/repo"},"policies-path":"/policies","tag-selector-matching-logic":"all"}}}'
    }
    'Update-TfcPolicy' = @{
        arguments = @{ PolicyId = 'pol-1'; EnforcementLevel = 'mandatory'; Query = 'data.t.deny' }
        request = 'PATCH /policies/pol-1'
        body = '{"data":{"type":"policies","attributes":{"enforcement-level":"mandatory","query":"data.t.deny"}}}'
    }
    'Get-TfcTerraformPolicyEvaluation' = @{ arguments = @{ RunId = 'run-1'; AllPages = $true }; request = 'GET /runs/run-1/tf-policy-evaluations (all pages)' }
    'Get-TfcTerraformPolicyEvaluationDetails' = @{ arguments = @{ EvaluationId = 'tfpeval-1' }; request = 'GET /tf-policy-evaluations/tfpeval-1' }
    'Set-TfcTerraformPolicyOverride' = @(
        @{ arguments = @{ EvaluationId = 'tfpeval-1'; Comment = 'ok' }; request = 'POST /tf-policy-evaluations/tfpeval-1/actions/override'; body = '{"comment":"ok"}' }
        @{ arguments = @{ EvaluationId = 'tfpeval-1' }; request = 'POST /tf-policy-evaluations/tfpeval-1/actions/override'; body = '{"comment":null}' }
    )
    'Get-TfcTerraformPolicySetOutcome' = @(
        @{ arguments = @{ EvaluationId = 'tfpeval-1' }; request = 'GET /tf-policy-evaluations/tfpeval-1/tf-policy-set-outcomes' }
        @{
            arguments = @{ EvaluationId = 'tfpeval-1'; Status = 'failed'; EnforcementLevel = 'mandatory'; AllPages = $true }
            request = 'GET /tf-policy-evaluations/tfpeval-1/tf-policy-set-outcomes?filter[0][status]=failed&filter[0][enforcement_level]=mandatory (all pages)'
        }
    )
    'Get-TfcTerraformPolicySetOutcomeDetails' = @{ arguments = @{ OutcomeId = 'tfpsout-1' }; request = 'GET /tf-policy-set-outcomes/tfpsout-1' }
    'Get-TfcPrewrittenPolicy' = @(
        @{ arguments = @{ OrganizationName = 'my-org' }; request = 'GET /ootb-policies?organization_name=my-org' }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'a b&c'; Kind = 'sentinel'; Provider = 'aws', 'gcp'; Service = 's3'; GovernedResource = 'aws_s3_bucket'; Library = 'cis-aws'; ExcludePolicySetId = 'polset-1'; AllPages = $true }
            request = 'GET /ootb-policies?organization_name=my-org&search[name]=a%20b%26c&filter[kind]=sentinel&filter[provider]=aws%2Cgcp&filter[service]=s3&filter[governed-resources]=aws_s3_bucket&filter[library]=cis-aws&filter[exclude_policy_set]=polset-1 (all pages)'
        }
    )
    'Get-TfcPrewrittenPolicyFilterOption' = @{ arguments = @{ OrganizationName = 'my-org'; Kind = 'tfpolicy' }; request = 'GET /ootb-policies/filter-options?organization_name=my-org&filter[kind]=tfpolicy' }
    'Get-TfcPrewrittenPolicyDetails' = @{ arguments = @{ OrganizationName = 'my-org'; PolicyId = 'ootbpol-1' }; request = 'GET /ootb-policies/ootbpol-1?organization_name=my-org' }

    # Stacks
    'New-TfcStackConfiguration' = @(
        @{
            arguments = @{ StackId = 'st-1' }; request = 'POST /stacks/st-1/stack-configurations?source=manual'
            body = '{"data":{"type":"stack-configurations","attributes":{"speculative":false,"destroy-all":false}}}'
        }
        @{
            arguments = @{ StackId = 'st-1'; Source = 'reuse'; Speculative = $true; DestroyAll = $true }; request = 'POST /stacks/st-1/stack-configurations?source=reuse'
            body = '{"data":{"type":"stack-configurations","attributes":{"speculative":true,"destroy-all":true}}}'
        }
    )
    'Get-TfcStackConfigurationDetails' = @{ arguments = @{ StackConfigurationId = 'stc-1' }; request = 'GET /stack-configurations/stc-1' }
    'Get-TfcStackConfigurationSummary' = @{ arguments = @{ StackId = 'st-1'; AllPages = $true }; request = 'GET /stacks/st-1/stack-configuration-summaries (all pages)' }
    'Get-TfcStackDeploymentGroupSummary' = @{ arguments = @{ StackConfigurationId = 'stc-1'; AllPages = $true }; request = 'GET /stack-configurations/stc-1/stack-deployment-group-summaries (all pages)' }
    'Start-TfcStackDeploymentGroup' = @{ arguments = @{ StackDeploymentGroupId = 'sdg-1' }; result = $true; request = 'POST /stack-deployment-groups/sdg-1/start' }
    'Stop-TfcStackDeploymentGroup' = @{ arguments = @{ StackDeploymentGroupId = 'sdg-1' }; result = $true; request = 'POST /stack-deployment-groups/sdg-1/cancel' }
    'Get-TfcStackPolicyEvaluation' = @{ arguments = @{ StackPolicyEvaluationId = 'speval-1' }; request = 'GET /stack-policy-evaluations/speval-1' }
    'Get-TfcStackPolicySetOutcome' = @(
        @{ arguments = @{ StackPolicyEvaluationId = 'speval-1' }; request = 'GET /stack-policy-evaluations/speval-1/stack-policy-set-outcomes' }
        @{
            arguments = @{ StackPolicyEvaluationId = 'speval-1'; Status = 'failed'; EnforcementLevel = 'mandatory'; AllPages = $true }
            request = 'GET /stack-policy-evaluations/speval-1/stack-policy-set-outcomes?filter[0][status]=failed&filter[0][enforcement_level]=mandatory (all pages)'
        }
    )
    'Get-TfcStackState' = @{ arguments = @{ StackId = 'st-1'; AllPages = $true }; request = 'GET /stacks/st-1/stack-states (all pages)' }
    'Get-TfcStackStateDetails' = @{ arguments = @{ StackStateId = 'sts-1' }; request = 'GET /stack-states/sts-1' }
    'Get-TfcStackStateDescription' = @{ arguments = @{ StackStateId = 'sts-1' }; request = 'GET /stack-states/sts-1/description' }
    'Get-TfcStackDeploymentRun' = @(
        @{ arguments = @{ StackDeploymentGroupId = 'sdg-1' }; request = 'GET /stack-deployment-groups/sdg-1/stack-deployment-runs' }
        @{ arguments = @{ StackDeploymentGroupId = 'sdg-1'; Status = 'failed', 'running'; LatestOnly = $true; AllPages = $true }; request = 'GET /stack-deployment-groups/sdg-1/stack-deployment-runs?filter[status]=failed,running&filter[latest_only]=true (all pages)' }
        @{ arguments = @{ StackConfigurationId = 'stc-1'; Status = 'failed' }; request = 'GET /stack-configurations/stc-1/stack-deployment-runs?filter[status]=failed' }
        @{ arguments = @{ StackId = 'st-1'; DeploymentName = 'test' }; request = 'GET /stacks/st-1/stack-deployments/test/stack-deployment-runs' }
    )
    'Get-TfcStackDeploymentStep' = @(
        @{ arguments = @{ StackDeploymentRunId = 'sdr-1' }; request = 'GET /stack-deployment-runs/sdr-1/stack-deployment-steps' }
        @{ arguments = @{ StackDeploymentRunId = 'sdr-1'; Include = 'stack_operation.policy_evaluation', 'stack_state' }; request = 'GET /stack-deployment-runs/sdr-1/stack-deployment-steps?include=stack_operation.policy_evaluation,stack_state' }
    )
    'Get-TfcStackDeploymentStepDetails' = @(
        @{ arguments = @{ StackDeploymentStepId = 'sds-1' }; request = 'GET /stack-deployment-steps/sds-1' }
        @{ arguments = @{ StackDeploymentStepId = 'sds-1'; Include = 'stack_approval' }; request = 'GET /stack-deployment-steps/sds-1?include=stack_approval' }
    )

    # Explorer and change requests
    'Invoke-TfcExplorerQuery' = @(
        @{
            arguments = @{ Organization = 'my-org'; Type = 'workspaces'; AllPages = $true; Filter = @{ Field = 'workspace_created_at'; Operator = 'is_within'; Value = '2026-01-01', '2026-02-01' }, @{ Field = 'drifted'; Operator = 'is_empty' } }
            request = 'GET /organizations/my-org/explorer?type=workspaces&filter%5B0%5D%5Bworkspace_created_at%5D%5Bis_within%5D%5B0%5D=2026-01-01&filter%5B0%5D%5Bworkspace_created_at%5D%5Bis_within%5D%5B1%5D=2026-02-01&filter%5B1%5D%5Bdrifted%5D%5Bis_empty%5D%5B0%5D= (all pages)'
        }
        @{ arguments = @{ Organization = 'my-org'; Type = 'modules'; Sort = '-name'; Field = 'name', 'version' }; request = 'GET /organizations/my-org/explorer?type=modules&sort=-name&fields=name%2Cversion' }
    )
    'Get-TfcExplorerView' = @{ arguments = @{ Organization = 'my-org'; AllPages = $true }; request = 'GET /organizations/my-org/explorer/views (all pages)' }
    'Get-TfcExplorerViewDetails' = @{ arguments = @{ Organization = 'my-org'; ViewId = 'sq-1' }; request = 'GET /organizations/my-org/explorer/views/sq-1' }
    'Invoke-TfcExplorerView' = @{ arguments = @{ Organization = 'my-org'; ViewId = 'sq-1'; AllPages = $true }; request = 'GET /organizations/my-org/explorer/views/sq-1/results (all pages)' }
    'New-TfcExplorerView' = @(
        @{
            arguments = @{ Organization = 'my-org'; Name = 'view'; Type = 'workspaces'; Filter = @{ Field = 'drifted'; Operator = 'is'; Value = 'true' }; Sort = '-workspace_name'; Field = 'workspace_name' }
            request = 'POST /organizations/my-org/explorer/views'
            body = '{"data":{"type":"explorer-saved-queries","attributes":{"name":"view","query-type":"workspaces","query":{"type":"workspaces","filter":[{"drifted":{"is":["true"]}}],"sort":["-workspace_name"],"fields":{"workspaces":["workspace_name"]}}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'view'; Type = 'modules' }; request = 'POST /organizations/my-org/explorer/views'
            body = '{"data":{"type":"explorer-saved-queries","attributes":{"name":"view","query-type":"modules","query":{"type":"modules"}}}}'
        }
    )
    'Update-TfcExplorerView' = @(
        @{
            # Everything that is not given stays. The API returns the names of a filter with hyphens, but takes them with underscores.
            arguments = @{ Organization = 'my-org'; ViewId = 'sq-1'; Name = 'new' }
            current = @{ id = 'sq-1'; attributes = @{ name = 'old'; query = @{ type = 'workspaces'; fields = @{ workspaces = @() }; filter = @(@{ 'workspace-name' = @{ 'does-not-contain' = @('a-b', 'c') } }, @{ drifted = @{ is = @('true') } }); sort = @('-workspace_name') } } }
            request = 'GET /organizations/my-org/explorer/views/sq-1', 'PATCH /organizations/my-org/explorer/views/sq-1'
            body = '{"data":{"id":"sq-1","type":"explorer-saved-queries","attributes":{"name":"new","query":{"type":"workspaces","fields":{"workspaces":[]},"filter":[{"workspace_name":{"does_not_contain":["a-b","c"]}},{"drifted":{"is":["true"]}}],"sort":["-workspace_name"]}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; ViewId = 'sq-1'; Filter = @(); Sort = 'drifted'; Field = 'drifted' }
            current = @{ id = 'sq-1'; attributes = @{ name = 'old'; query = @{ type = 'workspaces'; fields = @{ workspaces = @() }; filter = @(@{ drifted = @{ is = @('true') } }); sort = @('-workspace_name') } } }
            request = 'GET /organizations/my-org/explorer/views/sq-1', 'PATCH /organizations/my-org/explorer/views/sq-1'
            body = '{"data":{"id":"sq-1","type":"explorer-saved-queries","attributes":{"name":"old","query":{"type":"workspaces","filter":[],"sort":["drifted"],"fields":{"workspaces":["drifted"]}}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; ViewId = 'sq-1'; Sort = 'version' }
            current = @{ id = 'sq-1'; attributes = @{ name = 'old'; query = @{ type = 'tf_versions'; fields = @{ 'tf-versions' = @('version', 'workspace_count') }; filter = @(); sort = @() } } }
            request = 'GET /organizations/my-org/explorer/views/sq-1', 'PATCH /organizations/my-org/explorer/views/sq-1'
            body = '{"data":{"id":"sq-1","type":"explorer-saved-queries","attributes":{"name":"old","query":{"type":"tf_versions","fields":{"tf_versions":["version","workspace_count"]},"filter":[],"sort":["version"]}}}}'
        }
    )
    'Remove-TfcExplorerView' = @{ arguments = @{ Organization = 'my-org'; ViewId = 'sq-1' }; result = $true; request = 'DELETE /organizations/my-org/explorer/views/sq-1' }
    'Get-TfcChangeRequest' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/change-requests' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; Archived = $false; AllPages = $true }; request = 'GET /workspaces/ws-1/change-requests?archive=false (all pages)' }
    )
    'Close-TfcChangeRequest' = @{ arguments = @{ ChangeRequestId = 'wscr-1' }; request = 'POST /change-requests/wscr-1/actions/archive' }
}
