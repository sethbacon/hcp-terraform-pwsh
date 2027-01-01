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
}
