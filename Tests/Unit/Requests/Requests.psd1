# For each function one or more calls, with the request that they must send:
#   arguments   the parameters of the call
#   request     the method and the address, or a list when the function sends several requests
#   body        the body of the request that has one
#   current     what the API answers to a GET, for a function that reads before it writes
#   result      $true when the function returns $true and not the answer, because the API answers without content
@{
    # Variables of a workspace: what is not given is not sent, so that it stays as it is
    'Set-TfcWorkspaceVariable' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size'; Value = '1'; Category = 'terraform' }; current = @(@{ id = 'var-1'; attributes = @{ key = 'size'; category = 'env' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'POST /workspaces/ws-abcdefghijklmnop/vars'
            body = '{"data":{"type":"vars","attributes":{"key":"size","value":"1","category":"terraform"},"relationships":{"workspace":{"data":{"id":"ws-abcdefghijklmnop","type":"workspaces"}}}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size'; Value = '1'; Category = 'terraform' }; current = @(@{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-1'
            body = '{"data":{"type":"vars","attributes":{"key":"size","value":"1","category":"terraform"},"relationships":{"workspace":{"data":{"id":"ws-abcdefghijklmnop","type":"workspaces"}}}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size'; Value = '[1]'; Category = 'terraform'; HCL = $true; Sensitive = $false; Description = 'd' }; current = @(@{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-1'
            body = '{"data":{"type":"vars","attributes":{"key":"size","value":"[1]","category":"terraform","hcl":true,"sensitive":false,"description":"d"},"relationships":{"workspace":{"data":{"id":"ws-abcdefghijklmnop","type":"workspaces"}}}}}'
        }
    )
    'Update-TfcWorkspaceVariable' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size'; Value = '1'; Category = 'terraform' }; current = @(@{ id = 'var-0'; attributes = @{ key = 'SIZE'; category = 'terraform' } }, @{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-1'
            body = '{"data":{"id":"var-1","type":"vars","attributes":{"value":"1","category":"terraform"}}}'
        }
        @{
            # the category chooses between two variables with the same name
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size'; Value = '1'; Category = 'env' }; current = @(@{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } }, @{ id = 'var-2'; attributes = @{ key = 'size'; category = 'env' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-2'
            body = '{"data":{"id":"var-2","type":"vars","attributes":{"value":"1","category":"env"}}}'
        }
        @{
            # and changes the category of the only one
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size'; Category = 'env' }; current = @(@{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-1'
            body = '{"data":{"id":"var-1","type":"vars","attributes":{"category":"env"}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; VariableId = 'var-9'; Value = '' }; request = 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-9'
            body = '{"data":{"id":"var-9","type":"vars","attributes":{"value":""}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; VariableId = 'var-9'; Key = 'new'; Value = '[1]'; Category = 'terraform'; HCL = $true; Sensitive = $true; Description = '' }; request = 'PATCH /workspaces/ws-abcdefghijklmnop/vars/var-9'
            body = '{"data":{"id":"var-9","type":"vars","attributes":{"key":"new","value":"[1]","category":"terraform","hcl":true,"sensitive":true,"description":""}}}'
        }
    )
    'Remove-TfcWorkspaceVariable' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Key = 'size' }; result = $true; current = @(@{ id = 'var-0'; attributes = @{ key = 'SIZE'; category = 'terraform' } }, @{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } })
            request = 'GET /workspaces/ws-abcdefghijklmnop/vars', 'DELETE /workspaces/ws-abcdefghijklmnop/vars/var-1'
        }
        @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; VariableId = 'var-9' }; result = $true; request = 'DELETE /workspaces/ws-abcdefghijklmnop/vars/var-9' }
    )

    # Workspaces and projects
    'New-TfcProject' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 'n'; StacksDefaultExecutionMode = 'agent'; StacksDefaultAgentPoolId = 'apool-1' }; request = 'POST /organizations/my-org/projects'; body = '{"data":{"type":"projects","attributes":{"name":"n","stacks-default-execution-mode":"agent"},"relationships":{"stacks-default-agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}}' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'p' }; request = 'POST /organizations/my-org/projects'; body = '{"data":{"type":"projects","attributes":{"name":"p"}}}' }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'p'; DefaultExecutionMode = 'agent'; DefaultAgentPoolId = 'apool-1'; TagBindings = @(@{ key = 'env'; value = 'test' }, @{ key = 'x' }) }; request = 'POST /organizations/my-org/projects'
            body = '{"data":{"type":"projects","attributes":{"name":"p","default-execution-mode":"agent"},"relationships":{"default-agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}},"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"x","value":""}}]}}}}'
        }
    )
    'Update-TfcProject' = @(
        @{ arguments = @{ ProjectId = 'prj-1'; StacksDefaultExecutionMode = 'agent'; StacksDefaultAgentPoolId = 'apool-1'; DefaultExecutionMode = 'inherit' }; request = 'PATCH /projects/prj-1'; body = '{"data":{"type":"projects","attributes":{"stacks-default-execution-mode":"agent","setting-overwrites":{"default-execution-mode":false,"default-agent-pool":false}},"relationships":{"stacks-default-agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}}' }
        @{ arguments = @{ ProjectId = 'prj-1'; StacksDefaultExecutionMode = 'inherit'; DefaultExecutionMode = 'local'; DefaultAgentPoolId = '' }; request = 'PATCH /projects/prj-1'; body = '{"data":{"type":"projects","attributes":{"default-execution-mode":"local","setting-overwrites":{"stacks-default-execution-mode":false,"stacks-default-agent-pool":false}},"relationships":{"default-agent-pool":{"data":null}}}}' }
        @{ arguments = @{ ProjectId = 'prj-1'; Name = 'p' }; request = 'PATCH /projects/prj-1'; body = '{"data":{"type":"projects","attributes":{"name":"p"}}}' }
        @{
            arguments = @{ ProjectId = 'prj-1'; TagBindings = @(@{ key = 'env'; value = 'test' }) }; request = 'PATCH /projects/prj-1'
            body = '{"data":{"type":"projects","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}}]}}}}'
        }
        @{ arguments = @{ ProjectId = 'prj-1'; TagBindings = @() }; request = 'PATCH /projects/prj-1'; body = '{"data":{"type":"projects","relationships":{"tag-bindings":{"data":[]}}}}' }
    )
    'New-TfcTeam' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 't' }; request = 'POST /organizations/my-org/teams'; body = '{"data":{"type":"teams","attributes":{"name":"t","visibility":"secret"}}}' }
        @{
            arguments = @{ Organization = 'my-org'; Name = 't'; SsoTeamId = 'group-1'; AllowMemberTokenManagement = $false }; request = 'POST /organizations/my-org/teams'
            body = '{"data":{"type":"teams","attributes":{"name":"t","visibility":"secret","sso-team-id":"group-1","allow-member-token-management":false}}}'
        }
    )
    'Update-TfcTeam' = @(
        @{ arguments = @{ TeamId = 'team-1'; AllowTeamTokenManagement = $false }; request = 'PATCH /teams/team-1'; body = '{"data":{"type":"teams","id":"team-1","attributes":{"allow-team-token-management":false}}}' }
        @{ arguments = @{ TeamId = 'team-1'; SsoTeamId = 'group-1' }; request = 'PATCH /teams/team-1'; body = '{"data":{"type":"teams","id":"team-1","attributes":{"sso-team-id":"group-1"}}}' }
        @{ arguments = @{ TeamId = 'team-1'; AllowMemberTokenManagement = $false }; request = 'PATCH /teams/team-1'; body = '{"data":{"type":"teams","id":"team-1","attributes":{"allow-member-token-management":false}}}' }
    )
    'New-TfcStack' = @(
        @{ arguments = @{ OrganizationName = 'my-org'; Name = 's'; ProjectId = 'prj-1'; VcsRepo = @{ identifier = 'o/r'; 'github-app-installation-id' = 'ghain-1' } }; request = 'POST /stacks'; body = '{"data":{"type":"stacks","attributes":{"name":"s","vcs-repo":{"identifier":"o/r","github-app-installation-id":"ghain-1"}},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}}}}}' }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 's'; ProjectId = 'prj-1'; VcsRepoIdentifier = 'o/r'; OAuthTokenId = 'ot-1' }; request = 'POST /stacks'
            body = '{"data":{"type":"stacks","attributes":{"name":"s","vcs-repo":{"identifier":"o/r","oauth-token-id":"ot-1"}},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 's'; ProjectId = 'prj-1'; Description = 'd'; WorkingDirectory = 'envs'; TriggerPatterns = 'a/*', 'b/*'; SpeculativeEnabled = $true; DebuggingMode = $true; ExecutionMode = 'agent'; AgentPoolId = 'apool-1' }; request = 'POST /stacks'
            body = '{"data":{"type":"stacks","attributes":{"name":"s","description":"d","working-directory":"envs","trigger-patterns":["a/*","b/*"],"speculative-enabled":true,"debugging-mode":true,"execution-mode":"agent"},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}},"agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 's'; ExecutionMode = 'inherit' }; current = @{ relationships = @{ 'default-project' = @{ data = @{ id = 'prj-0' } } } }
            request = 'GET /organizations/my-org', 'POST /stacks'
            body = '{"data":{"type":"stacks","attributes":{"name":"s","setting-overwrites":{"execution-mode":false,"agent-pool":false}},"relationships":{"project":{"data":{"type":"projects","id":"prj-0"}}}}}'
        }
    )
    'Update-TfcStack' = @(
        @{ arguments = @{ StackId = 'st-1'; Description = '' }; request = 'PATCH /stacks/st-1'; body = '{"data":{"type":"stacks","attributes":{"description":""}}}' }
        @{ arguments = @{ StackId = 'st-1'; SpeculativeEnabled = $false }; request = 'PATCH /stacks/st-1'; body = '{"data":{"type":"stacks","attributes":{"speculative-enabled":false}}}' }
        @{ arguments = @{ StackId = 'st-1'; ProjectId = 'prj-2' }; request = 'PATCH /stacks/st-1'; body = '{"data":{"type":"stacks","attributes":{},"relationships":{"project":{"data":{"type":"projects","id":"prj-2"}}}}}' }
        @{
            arguments = @{ StackId = 'st-1'; Name = 'n'; WorkingDirectory = ''; TriggerPatterns = @('a/*'); DebuggingMode = $false; ExecutionMode = 'agent'; AgentPoolId = 'apool-1'; VcsRepo = @{ identifier = 'o/r'; branch = 'main' } }; request = 'PATCH /stacks/st-1'
            body = '{"data":{"type":"stacks","attributes":{"name":"n","working-directory":"","trigger-patterns":["a/*"],"debugging-mode":false,"execution-mode":"agent","vcs-repo":{"identifier":"o/r","branch":"main"}},"relationships":{"agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}}'
        }
        @{ arguments = @{ StackId = 'st-1'; ExecutionMode = 'inherit' }; request = 'PATCH /stacks/st-1'; body = '{"data":{"type":"stacks","attributes":{"setting-overwrites":{"execution-mode":false,"agent-pool":false}}}}' }
    )
    'Lock-TfcWorkspace' = @(
        @{
            arguments = @{ Organization = 'my-org'; Name = 'my-ws' }; current = @{ id = 'ws-1' }
            request = 'GET /organizations/my-org/workspaces/my-ws', 'POST /workspaces/ws-1/actions/lock'
            body = '{"reason":"Locked via API"}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'my-ws'; Reason = 'Maintenance' }; current = @{ id = 'ws-1' }
            request = 'GET /organizations/my-org/workspaces/my-ws', 'POST /workspaces/ws-1/actions/lock'
            body = '{"reason":"Maintenance"}'
        }
    )
    'Unlock-TfcWorkspace' = @{
        arguments = @{ Organization = 'my-org'; Name = 'my-ws' }; current = @{ id = 'ws-1' }
        request = 'GET /organizations/my-org/workspaces/my-ws', 'POST /workspaces/ws-1/actions/unlock'
    }
    'Add-TfcTagWorkspace' = @{
        arguments = @{ TagId = 'tag-1'; WorkspaceIds = 'ws-1', 'ws-2' }; request = 'POST /tags/tag-1/relationships/workspaces'
        body = '{"data":[{"type":"workspaces","id":"ws-1"},{"type":"workspaces","id":"ws-2"}]}'
    }
    'Add-TfcWorkspaceTeamAccess' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; TeamId = 'team-1'; Access = 'write' }; request = 'POST /team-workspaces'
            body = '{"data":{"type":"team-workspaces","attributes":{"access":"write"},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}},"team":{"data":{"type":"teams","id":"team-1"}}}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; TeamId = 'team-1'; Access = 'custom'; Runs = 'plan'; WorkspaceLocking = $false }; request = 'POST /team-workspaces'
            body = '{"data":{"type":"team-workspaces","attributes":{"access":"custom","runs":"plan","workspace-locking":false},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}},"team":{"data":{"type":"teams","id":"team-1"}}}}}'
        }
    )
    'Add-TfcWorkspaceRunTask' = @(
        @{
        arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; RunTaskId = 'task-1'; EnforcementLevel = 'mandatory'; Stage = 'pre_plan' }; request = 'POST /workspaces/ws-abcdefghijklmnop/tasks'
        body = '{"data":{"type":"workspace-tasks","attributes":{"enforcement-level":"mandatory","stage":"pre_plan"},"relationships":{"task":{"data":{"type":"tasks","id":"task-1"}}}}}'
    }
        @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; RunTaskId = 'task-1'; EnforcementLevel = 'advisory'; Stages = 'pre_plan', 'post_plan' }; request = 'POST /workspaces/ws-abcdefghijklmnop/tasks'; body = '{"data":{"type":"workspace-tasks","attributes":{"enforcement-level":"advisory","stages":["pre_plan","post_plan"]},"relationships":{"task":{"data":{"type":"tasks","id":"task-1"}}}}}' }
    )
    'Test-TfcNotificationConfiguration' = @{ arguments = @{ NotificationConfigurationId = 'nc-1' }; request = 'POST /notification-configurations/nc-1/actions/verify' }
    'Test-TfcHYOKConfiguration' = @{ arguments = @{ ConfigurationId = 'hyokc-1' }; request = 'POST /hyok-configurations/hyokc-1/actions/test' }
    'Test-TfcHYOKConfigurationNew' = @{
        arguments = @{ Organization = 'my-org'; Name = 'key'; KekId = 'kek'; AgentPoolId = 'apool-1'; OidcConfigurationType = 'vault'; OidcConfiguration = @{ address = 'a'; role = 'r' } }
        request = 'POST /organizations/my-org/hyok-configurations/test'
        body = '{"hyok-configuration":{"data":{"type":"hyok-configurations","attributes":{"name":"key","primary":false,"kek-id":"kek","kms-options":{}},"relationships":{"organization":{"data":{"type":"organizations","id":"my-org"}},"agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}},"oidc-configuration":{"data":{"type":"vault-oidc-configurations","attributes":{"address":"a","role":"r"},"relationships":{"organization":{"data":{"type":"organizations","id":"my-org"}}}}}}'
    }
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
            # The API refuses null as the value.
            arguments = @{ WorkspaceId = 'ws-1'; TagBindings = @{ key = 'env' } }
            request = 'POST /workspaces/ws-1/relationships/tag-bindings', 'GET /workspaces/ws-1/relationships/tag-bindings'
            body = '{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":""}}]}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-1'; TagBindings = @(); Replace = $true }
            request = 'PATCH /workspaces/ws-1/relationships/tag-bindings', 'GET /workspaces/ws-1/relationships/tag-bindings'
            body = '{"data":[]}'
        }
    )
    'Set-TfcProjectTagBinding' = @(
        @{
            arguments = @{ ProjectId = 'prj-1'; TagBindings = @{ key = 'env'; value = 'test' } }
            request = 'POST /projects/prj-1/relationships/tag-bindings', 'GET /projects/prj-1/relationships/tag-bindings'
            body = '{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}}]}'
        }
        @{
            arguments = @{ ProjectId = 'prj-1'; TagBindings = @{ key = 'env' } }
            request = 'POST /projects/prj-1/relationships/tag-bindings', 'GET /projects/prj-1/relationships/tag-bindings'
            body = '{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":""}}]}'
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
    'Invoke-TfcNoCodeWorkspaceUpgrade' = @(
        @{ arguments = @{ NoCodeModuleId = 'nocode-1'; WorkspaceId = 'ws-1' }; request = 'POST /no-code-modules/nocode-1/workspaces/ws-1/upgrade' }
        @{
            arguments = @{ NoCodeModuleId = 'nocode-1'; WorkspaceId = 'ws-1'; Message = 'to 2.0.0' }
            request = 'POST /no-code-modules/nocode-1/workspaces/ws-1/upgrade'; body = '{"data":{"type":"workspaces","attributes":{"message":"to 2.0.0"}}}'
        }
        @{
            arguments = @{ NoCodeModuleId = 'nocode-1'; WorkspaceId = 'ws-1'; Variables = @{ a = 'x' }; SensitiveVariables = @{ b = 'y${' } }
            request = 'POST /no-code-modules/nocode-1/workspaces/ws-1/upgrade'
            body = '{"data":{"type":"workspaces","relationships":{"vars":{"data":[{"type":"vars","attributes":{"key":"a","value":"x","category":"terraform","hcl":false,"sensitive":false}},{"type":"vars","attributes":{"key":"b","value":"\"y$${\"","category":"terraform","hcl":true,"sensitive":true}}]}}}}'
        }
    )
    'New-TfcRegistryModuleTestVariable' = @(
        @{ arguments = @{ Organization = 'my-org'; ModuleName = 'n'; ProviderName = 'aws'; Key = 'K'; Description = 'd' }; request = 'POST /organizations/my-org/tests/registry-modules/private/my-org/n/aws/vars'; body = '{"data":{"type":"vars","attributes":{"key":"K","value":"","category":"env","hcl":false,"sensitive":false,"description":"d"}}}' }
        @{
            arguments = @{ Organization = 'org'; ModuleName = 'vpc'; ProviderName = 'aws'; Key = 'TF_VAR_region'; Value = 'us-east-1' }
            request = 'POST /organizations/org/tests/registry-modules/private/org/vpc/aws/vars'
            body = '{"data":{"type":"vars","attributes":{"key":"TF_VAR_region","value":"us-east-1","category":"env","hcl":false,"sensitive":false}}}'
        }
        @{
            arguments = @{ Organization = 'org'; ModuleName = 'vpc'; ProviderName = 'aws'; Key = 'TF_VAR_region'; Value = 'us-east-1'; Category = 'env' }
            request = 'POST /organizations/org/tests/registry-modules/private/org/vpc/aws/vars'
            body = '{"data":{"type":"vars","attributes":{"key":"TF_VAR_region","value":"us-east-1","category":"env","hcl":false,"sensitive":false}}}'
        }
    )
    'New-TfcNoCodeWorkspace' = @(
        @{
            arguments = @{ NoCodeModuleId = 'nocode-1'; Name = 'app' }; request = 'POST /no-code-modules/nocode-1/workspaces'
            body = '{"data":{"type":"workspaces","attributes":{"name":"app"}}}'
        }
        @{
            arguments = @{
                NoCodeModuleId = 'nocode-1'; Name = 'app'; ProjectId = 'prj-1'; Description = 'test'; AutoApply = $true; ExecutionMode = 'agent'; AgentPoolId = 'apool-1'
                TerraformVersion = '1.14.0'; Message = 'first run'; SourceName = 'my tool'; SourceUrl = 'https://example.com'
            }
            request = 'POST /no-code-modules/nocode-1/workspaces'
            body = '{"data":{"type":"workspaces","attributes":{"name":"app","description":"test","auto_apply":true,"execution-mode":"agent","agent-pool-id":"apool-1","terraform-version":"1.14.0","message":"first run","source-name":"my tool","source-url":"https://example.com"},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}}}}}'
        }
        # A text is sent as it is, anything else as HCL, and so is a text that HCP Terraform would evaluate
        @{
            arguments = @{
                NoCodeModuleId = 'nocode-1'; Name = 'app'; Variables = @{ a = 'x ${y} "z"'; a2 = 'x "z"'; b = 3; c = $false; d = @('one') }; SensitiveVariables = @{ e = 'secret'; f = @{ k = '${v}' }; g = '%{x'; h = '5$ {y}%' }
            }
            request = 'POST /no-code-modules/nocode-1/workspaces'
            body = '{"data":{"type":"workspaces","attributes":{"name":"app"},"relationships":{"vars":{"data":[{"type":"vars","attributes":{"key":"a","value":"\"x $${y} \\\"z\\\"\"","category":"terraform","hcl":true,"sensitive":false}},{"type":"vars","attributes":{"key":"a2","value":"x \"z\"","category":"terraform","hcl":false,"sensitive":false}},{"type":"vars","attributes":{"key":"b","value":"3","category":"terraform","hcl":true,"sensitive":false}},{"type":"vars","attributes":{"key":"c","value":"false","category":"terraform","hcl":true,"sensitive":false}},{"type":"vars","attributes":{"key":"d","value":"[\"one\"]","category":"terraform","hcl":true,"sensitive":false}},{"type":"vars","attributes":{"key":"e","value":"secret","category":"terraform","hcl":false,"sensitive":true}},{"type":"vars","attributes":{"key":"f","value":"{\"k\":\"$${v}\"}","category":"terraform","hcl":true,"sensitive":true}},{"type":"vars","attributes":{"key":"g","value":"\"%%{x\"","category":"terraform","hcl":true,"sensitive":true}},{"type":"vars","attributes":{"key":"h","value":"5$ {y}%","category":"terraform","hcl":false,"sensitive":true}}]}}}}'
        }
    )
    'New-TfcWorkspace' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 'n'; TriggerPrefixes = '/modules', '/shared'; ProjectRemoteState = $true }; request = 'POST /organizations/my-org/workspaces'; body = '{"data":{"type":"workspaces","attributes":{"name":"n","terraform-version":"latest","auto-apply":false,"trigger-prefixes":["/modules","/shared"],"project-remote-state":true}}}' }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'app' }; request = 'POST /organizations/my-org/workspaces'
            body = '{"data":{"type":"workspaces","attributes":{"name":"app","terraform-version":"latest","auto-apply":false}}}'
        }
        @{
            arguments = @{
                Organization = 'my-org'; Name = 'app'; ProjectId = 'prj-1'; ExecutionMode = 'agent'; AgentPoolId = 'apool-1'; AutoApplyRunTrigger = $true; QueueAllRuns = $true
                SpeculativeEnabled = $false; FileTriggersEnabled = $true; TriggerPatterns = 'modules/**'; GlobalRemoteState = $true; AllowDestroyPlan = $false; AssessmentsEnabled = $true
                AutoDestroyAt = '2027-03-01T10:00:00Z'; AutoDestroyActivityDuration = '14d'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'team' }
                SourceName = 'my tool'; SourceUrl = 'https://example.com'; HyokEnabled = $true
            }
            request = 'POST /organizations/my-org/workspaces'
            body = '{"data":{"type":"workspaces","attributes":{"name":"app","terraform-version":"latest","auto-apply":false,"execution-mode":"agent","agent-pool-id":"apool-1","auto-apply-run-trigger":true,"queue-all-runs":true,"speculative-enabled":false,"file-triggers-enabled":true,"trigger-patterns":["modules/**"],"global-remote-state":true,"allow-destroy-plan":false,"assessments-enabled":true,"auto-destroy-at":"2027-03-01T10:00:00Z","auto-destroy-activity-duration":"14d","source-name":"my tool","source-url":"https://example.com","hyok-enabled":true},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}},"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"team","value":""}}]}}}}'
        }
    )
    'Update-TfcWorkspace' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 'n'; TriggerPrefixes = @(); ProjectRemoteState = $false }; request = 'PATCH /organizations/my-org/workspaces/n'; body = '{"data":{"type":"workspaces","attributes":{"trigger-prefixes":[],"project-remote-state":false}}}' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'app'; Description = ''; WorkingDirectory = '' }; request = 'PATCH /organizations/my-org/workspaces/app'; body = '{"data":{"type":"workspaces","attributes":{"description":"","working-directory":""}}}' }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'app'; ProjectId = 'prj-1' }; request = 'PATCH /organizations/my-org/workspaces/app'
            body = '{"data":{"type":"workspaces","attributes":{},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}}}}}'
        }
        @{
            arguments = @{
                Organization = 'my-org'; Name = 'app'; ExecutionMode = 'local'; VcsRepo = @{ branch = 'main' }; GlobalRemoteState = $false; AllowDestroyPlan = $true; AutoDestroyAt = '2027-03-01T10:00:00Z'
            }
            request = 'PATCH /organizations/my-org/workspaces/app'
            body = '{"data":{"type":"workspaces","attributes":{"execution-mode":"local","vcs-repo":{"branch":"main"},"global-remote-state":false,"allow-destroy-plan":true,"auto-destroy-at":"2027-03-01T10:00:00Z"}}}'
        }
        # What goes back to the setting of the project, or is removed
        @{
            arguments = @{ Organization = 'my-org'; Name = 'app'; ExecutionMode = 'inherit'; TriggerPatterns = @(); AutoDestroyAt = $null; AutoDestroyActivityDuration = '' }
            request = 'PATCH /organizations/my-org/workspaces/app'
            body = '{"data":{"type":"workspaces","attributes":{"setting-overwrites":{"execution-mode":false,"agent-pool":false},"trigger-patterns":[],"auto-destroy-at":null,"auto-destroy-activity-duration":null}}}'
        }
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
        @{ arguments = @{ Organization = 'my-org'; ProjectId = 'prj-1'; AllPages = $true }; request = 'GET /organizations/my-org/task-configs?filter[target_type]=projects&filter[target_id]=prj-1 (all pages)' }
        @{ arguments = @{ Organization = 'my-org'; RunTaskId = 'task-1' }; request = 'GET /organizations/my-org/task-configs/for-owner?q[task_id]=task-1&q[owner_type]=organizations&q[owner_id]=my-org' }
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
        @{ arguments = @{ PlanId = 'plan-1'; Redacted = $true }; request = 'GET /plans/plan-1/json-output-redacted' }
        @{ arguments = @{ RunId = 'run-1' }; request = 'GET /runs/run-1/plan/json-output' }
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
    'New-TfcPolicySet' = @(
        @{
        arguments = @{ OrganizationName = 'my-org'; Name = 'set'; Kind = 'sentinel'; AgentEnabled = $true; PolicyToolVersion = '0.40.0'; VcsRepo = @{ identifier = 'org/repo' }; PoliciesPath = '/policies'; TagMatchingLogic = 'any' }
        request = 'POST /organizations/my-org/policy-sets'
        body = '{"data":{"type":"policy-sets","attributes":{"name":"set","kind":"sentinel","global":false,"overridable":false,"agent-enabled":true,"policy-tool-version":"0.40.0","vcs-repo":{"identifier":"org/repo"},"policies-path":"/policies","tag-selector-matching-logic":"any"}}}'
    }
        @{ arguments = @{ OrganizationName = 'my-org'; Name = 'n'; Kind = 'tfpolicy'; WorkspaceIds = 'ws-1'; ProjectIds = 'prj-1', 'prj-2'; StackIds = 'st-1'; ExcludedWorkspaceIds = 'ws-2'; ExcludedProjectIds = 'prj-3'; ExcludedStackIds = 'st-2'; ScopingType = 'explicit'; PolicyUpdatePatterns = 'policies/**/*' }; request = 'POST /organizations/my-org/policy-sets'; body = '{"data":{"type":"policy-sets","attributes":{"name":"n","kind":"tfpolicy","global":false,"overridable":false,"scoping-type":"explicit","policy-update-patterns":["policies/**/*"]},"relationships":{"workspaces":{"data":[{"type":"workspaces","id":"ws-1"}]},"projects":{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]},"stacks":{"data":[{"type":"stacks","id":"st-1"}]},"workspace-exclusions":{"data":[{"type":"workspaces","id":"ws-2"}]},"project-exclusions":{"data":[{"type":"projects","id":"prj-3"}]},"stack-exclusions":{"data":[{"type":"stacks","id":"st-2"}]}}}}' }
        @{ arguments = @{ OrganizationName = 'my-org'; Name = 'n'; Kind = 'tfpolicy'; TagSelectors = @{ key = 'env'; value = 'prod' }, @{ key = 'old'; exclude = $true } }; request = 'POST /organizations/my-org/policy-sets'; body = '{"data":{"type":"policy-sets","attributes":{"name":"n","kind":"tfpolicy","global":false,"overridable":false,"tag-selectors":[{"tag-key":"env","tag-value":"prod","is-exclude":false},{"tag-key":"old","tag-value":null,"is-exclude":true}]}}}' }
    )
    'Update-TfcPolicySet' = @(
        @{ arguments = @{ PolicySetId = 'polset-1'; WorkspaceIds = 'ws-1'; ProjectIds = 'prj-1', 'prj-2'; StackIds = 'st-1'; ExcludedWorkspaceIds = 'ws-2'; ExcludedProjectIds = 'prj-3'; ExcludedStackIds = 'st-2'; ScopingType = 'explicit'; PolicyUpdatePatterns = 'policies/**/*' }; request = 'PATCH /policy-sets/polset-1'; body = '{"data":{"type":"policy-sets","attributes":{"scoping-type":"explicit","policy-update-patterns":["policies/**/*"]},"relationships":{"workspaces":{"data":[{"type":"workspaces","id":"ws-1"}]},"projects":{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]},"stacks":{"data":[{"type":"stacks","id":"st-1"}]},"workspace-exclusions":{"data":[{"type":"workspaces","id":"ws-2"}]},"project-exclusions":{"data":[{"type":"projects","id":"prj-3"}]},"stack-exclusions":{"data":[{"type":"stacks","id":"st-2"}]}}}}' }
        @{ arguments = @{ PolicySetId = 'polset-1'; WorkspaceIds = @(); ScopingType = 'tag'; TagSelectors = @{ key = 'env'; value = 'prod' }, @{ key = 'old'; exclude = $true } }; request = 'PATCH /policy-sets/polset-1'; body = '{"data":{"type":"policy-sets","attributes":{"scoping-type":"tag","tag-selectors":[{"tag-key":"env","tag-value":"prod","is-exclude":false},{"tag-key":"old","tag-value":null,"is-exclude":true}]},"relationships":{"workspaces":{"data":[]}}}}' }
        @{
        arguments = @{ PolicySetId = 'polset-1'; AgentEnabled = $false; PolicyToolVersion = '0.40.0'; VcsRepo = @{ identifier = 'org/repo' }; PoliciesPath = '/policies'; TagMatchingLogic = 'all' }
        request = 'PATCH /policy-sets/polset-1'
        body = '{"data":{"type":"policy-sets","attributes":{"agent-enabled":false,"policy-tool-version":"0.40.0","vcs-repo":{"identifier":"org/repo"},"policies-path":"/policies","tag-selector-matching-logic":"all"}}}'
    }
        @{ arguments = @{ PolicySetId = 'polset-1'; Description = ''; PolicyToolVersion = ''; PoliciesPath = '' }; request = 'PATCH /policy-sets/polset-1'; body = '{"data":{"type":"policy-sets","attributes":{"description":"","policy-tool-version":"","policies-path":""}}}' }
    )
    'Update-TfcPolicy' = @(
        @{
        arguments = @{ PolicyId = 'pol-1'; EnforcementLevel = 'mandatory'; Query = 'data.t.deny' }
        request = 'PATCH /policies/pol-1'
        body = '{"data":{"type":"policies","attributes":{"enforcement-level":"mandatory","query":"data.t.deny"}}}'
    }
        @{ arguments = @{ PolicyId = 'pol-1'; Description = ''; Query = '' }; request = 'PATCH /policies/pol-1'; body = '{"data":{"type":"policies","attributes":{"description":"","query":""}}}' }
    )
    'Get-TfcTerraformPolicyEvaluation' = @{ arguments = @{ RunId = 'run-1'; AllPages = $true }; request = 'GET /runs/run-1/tf-policy-evaluations (all pages)' }
    'Get-TfcTerraformPolicyEvaluationDetails' = @(
        @{ arguments = @{ EvaluationId = 'tfpeval-1' }; request = 'GET /tf-policy-evaluations/tfpeval-1' }
        @{ arguments = @{ EvaluationId = 'tfpeval-1'; Include = 'tf_policy_set_outcomes' }; request = 'GET /tf-policy-evaluations/tfpeval-1?include=tf_policy_set_outcomes' }
    )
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
        @{ arguments = @{ OrganizationName = 'my-org'; Sort = '-name'; Include = 'ootb-policy-libraries' }; request = 'GET /ootb-policies?organization_name=my-org&sort=-name&include=ootb-policy-libraries' }
        @{ arguments = @{ OrganizationName = 'my-org' }; request = 'GET /ootb-policies?organization_name=my-org' }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'a b&c'; Kind = 'sentinel'; Provider = 'aws', 'gcp'; Service = 's3'; GovernedResource = 'aws_s3_bucket'; Library = 'cis-aws'; ExcludePolicySetId = 'polset-1'; AllPages = $true }
            request = 'GET /ootb-policies?organization_name=my-org&search[name]=a%20b%26c&filter[kind]=sentinel&filter[provider]=aws%2Cgcp&filter[service]=s3&filter[governed-resources]=aws_s3_bucket&filter[library]=cis-aws&filter[exclude_policy_set]=polset-1 (all pages)'
        }
    )
    'Get-TfcPrewrittenPolicyFilterOption' = @{ arguments = @{ OrganizationName = 'my-org'; Kind = 'tfpolicy' }; request = 'GET /ootb-policies/filter-options?organization_name=my-org&filter[kind]=tfpolicy' }
    'Get-TfcPrewrittenPolicyDetails' = @(
        @{ arguments = @{ OrganizationName = 'my-org'; PolicyId = 'ootbpol-1' }; request = 'GET /ootb-policies/ootbpol-1?organization_name=my-org' }
        @{ arguments = @{ OrganizationName = 'my-org'; PolicyId = 'ootbpol-1'; Include = 'ootb-policy-libraries' }; request = 'GET /ootb-policies/ootbpol-1?organization_name=my-org&include=ootb-policy-libraries' }
    )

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
    'Get-TfcStackPolicyEvaluation' = @(
        @{ arguments = @{ StackPolicyEvaluationId = 'speval-1' }; request = 'GET /stack-policy-evaluations/speval-1' }
        @{ arguments = @{ StackPolicyEvaluationId = 'speval-1'; Include = 'stack_policy_set_outcomes' }; request = 'GET /stack-policy-evaluations/speval-1?include=stack_policy_set_outcomes' }
    )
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
        @{ arguments = @{ StackConfigurationId = 'stc-1'; Search = 'a b'; Sort = '-deployment' }; request = 'GET /stack-configurations/stc-1/stack-deployment-runs?q=a%20b&sort=-deployment' }
        @{ arguments = @{ StackDeploymentGroupId = 'sdg-1' }; request = 'GET /stack-deployment-groups/sdg-1/stack-deployment-runs' }
        @{ arguments = @{ StackDeploymentGroupId = 'sdg-1'; Status = 'failed', 'running'; LatestOnly = $true; AllPages = $true }; request = 'GET /stack-deployment-groups/sdg-1/stack-deployment-runs?filter[status]=failed,running&filter[latest_only]=true (all pages)' }
        @{ arguments = @{ StackConfigurationId = 'stc-1'; Status = 'failed' }; request = 'GET /stack-configurations/stc-1/stack-deployment-runs?filter[status]=failed' }
        @{ arguments = @{ StackId = 'st-1'; DeploymentName = 'test' }; request = 'GET /stacks/st-1/stack-deployments/test/stack-deployment-runs' }
    )
    'Get-TfcStackDeploymentStep' = @(
        @{ arguments = @{ StackDeploymentRunId = 'sdr-1'; Sort = '-order'; AllPages = $true }; request = 'GET /stack-deployment-runs/sdr-1/stack-deployment-steps?sort=-order (all pages)' }
        @{ arguments = @{ StackDeploymentRunId = 'sdr-1' }; request = 'GET /stack-deployment-runs/sdr-1/stack-deployment-steps' }
        @{ arguments = @{ StackDeploymentRunId = 'sdr-1'; Include = 'stack_operation.policy_evaluation', 'stack_state' }; request = 'GET /stack-deployment-runs/sdr-1/stack-deployment-steps?include=stack_operation.policy_evaluation%2Cstack_state' }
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

    # Registry
    'New-TfcRegistryModule' = @(
        @{ arguments = @{ Organization = 'my-org'; VcsRepoIdentifier = 'o/r'; OAuthTokenId = 'ot-1'; Branch = 'main'; InitialVersion = '1.0.0'; TestConfig = @{ 'tests-enabled' = $true }; NoCode = $true }; request = 'POST /organizations/my-org/registry-modules/vcs'; body = '{"data":{"type":"registry-modules","attributes":{"vcs-repo":{"identifier":"o/r","oauth-token-id":"ot-1","display-identifier":"o/r","branch":"main"},"initial-version":"1.0.0","test-config":{"tests-enabled":true},"no-code":true}}}' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'n'; Provider = 'aws'; NoCode = $false }; request = 'POST /organizations/my-org/registry-modules'; body = '{"data":{"type":"registry-modules","attributes":{"name":"n","provider":"aws","registry-name":"private","no-code":false}}}' }
        @{
            arguments = @{ Organization = 'my-org'; VcsRepoIdentifier = 'my-org/vpc'; OAuthTokenId = 'ot-1' }; request = 'POST /organizations/my-org/registry-modules/vcs'
            body = '{"data":{"type":"registry-modules","attributes":{"vcs-repo":{"identifier":"my-org/vpc","oauth-token-id":"ot-1","display-identifier":"my-org/vpc"}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws' }; request = 'POST /organizations/my-org/registry-modules'
            body = '{"data":{"type":"registry-modules","attributes":{"name":"vpc","provider":"aws","registry-name":"private"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws'; Namespace = 'terraform-aws-modules' }; request = 'POST /organizations/my-org/registry-modules'
            body = '{"data":{"type":"registry-modules","attributes":{"name":"vpc","provider":"aws","registry-name":"public","namespace":"terraform-aws-modules"}}}'
        }
    )
    'New-TfcRegistryProvider' = @(
        @{
            arguments = @{ Organization = 'my-org'; Name = 'own' }; request = 'POST /organizations/my-org/registry-providers'
            body = '{"data":{"type":"registry-providers","attributes":{"name":"own","namespace":"my-org","registry-name":"private"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'aws'; Namespace = 'hashicorp' }; request = 'POST /organizations/my-org/registry-providers'
            body = '{"data":{"type":"registry-providers","attributes":{"name":"aws","namespace":"hashicorp","registry-name":"public"}}}'
        }
    )
    'Remove-TfcRegistryModule' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws' }; request = 'DELETE /organizations/my-org/registry-modules/private/my-org/vpc/aws' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws'; Namespace = 'terraform-aws-modules' }; request = 'DELETE /organizations/my-org/registry-modules/public/terraform-aws-modules/vpc' }
    )
    'Remove-TfcRegistryProvider' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 'own' }; request = 'DELETE /organizations/my-org/registry-providers/private/my-org/own' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'aws'; Namespace = 'hashicorp' }; request = 'DELETE /organizations/my-org/registry-providers/public/hashicorp/aws' }
    )
    'Get-TfcRegistryModuleTagBinding' = @{ arguments = @{ ModuleId = 'mod-1'; AllPages = $true }; request = 'GET /registry-modules/mod-1/tag-bindings (all pages)' }
    'Set-TfcRegistryModuleTagBinding' = @(
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'k' } }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws'
            body = '{"data":{"type":"registry-modules","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"k","value":""}}]}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; TagBindings = @() }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws'
            body = '{"data":{"type":"registry-modules","relationships":{"tag-bindings":{"data":[]}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; RegistryName = 'public'; Namespace = 'hashicorp'; TagBindings = @() }; request = 'PATCH /organizations/my-org/registry-modules/public/hashicorp/vpc/aws'
            body = '{"data":{"type":"registry-modules","relationships":{"tag-bindings":{"data":[]}}}}'
        }
    )
    'Get-TfcRegistryModuleVersionTagBinding' = @{ arguments = @{ ModuleVersionId = 'modver-1'; AllPages = $true }; request = 'GET /registry-module-versions/modver-1/tag-bindings (all pages)' }
    'Set-TfcRegistryModuleVersionTagBinding' = @(
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.0.0'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'k' } }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws/1.0.0'
            body = '{"data":{"type":"registry-module-versions","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"k","value":""}}]}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.0.0'; TagBindings = @() }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws/1.0.0'
            body = '{"data":{"type":"registry-module-versions","relationships":{"tag-bindings":{"data":[]}}}}'
        }
    )
    'Update-TfcRegistryModuleVersion' = @(
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.0.0'; Status = 'Deprecated'; Reason = 'old'; Link = 'https://example.com/' }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws/1.0.0'
            body = '{"data":{"type":"module-versions","attributes":{"deprecation":{"deprecated-status":"Deprecated","reason":"old","link":"https://example.com/"}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.0.0'; Status = 'Undeprecated' }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws/1.0.0'
            body = '{"data":{"type":"module-versions","attributes":{"deprecation":{"deprecated-status":"Undeprecated"}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.0.0'; Status = 'Revoked'; Reason = 'old'; Link = 'https://example.com/' }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws/1.0.0'
            body = '{"data":{"type":"module-versions","attributes":{"revocation":{"status":"Revoked","message":"old","link":"https://example.com/"}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.0.0'; Status = 'Unrevoked' }; request = 'PATCH /organizations/my-org/registry-modules/private/my-org/vpc/aws/1.0.0'
            body = '{"data":{"type":"module-versions","attributes":{"revocation":{"status":"Unrevoked"}}}}'
        }
    )
    'Get-TfcRegistryProviderTagBinding' = @{ arguments = @{ ProviderId = 'prov-1'; AllPages = $true }; request = 'GET /registry-providers/prov-1/tag-bindings (all pages)' }
    'Set-TfcRegistryProviderTagBinding' = @(
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'own'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'k' } }; request = 'PATCH /organizations/my-org/registry-providers/private/my-org/own'
            body = '{"data":{"type":"registry-providers","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"k","value":""}}]}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'own'; TagBindings = @() }; request = 'PATCH /organizations/my-org/registry-providers/private/my-org/own'
            body = '{"data":{"type":"registry-providers","relationships":{"tag-bindings":{"data":[]}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'own'; RegistryName = 'public'; Namespace = 'hashicorp'; TagBindings = @() }; request = 'PATCH /organizations/my-org/registry-providers/public/hashicorp/own'
            body = '{"data":{"type":"registry-providers","relationships":{"tag-bindings":{"data":[]}}}}'
        }
    )
    'Get-TfcRegistryProviderVersionTagBinding' = @{ arguments = @{ ProviderVersionId = 'provver-1'; AllPages = $true }; request = 'GET /registry-provider-versions/provver-1/tag-bindings (all pages)' }
    'Set-TfcRegistryProviderVersionTagBinding' = @(
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'own'; Version = '1.0.0'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'k' } }; request = 'PATCH /organizations/my-org/registry-providers/private/my-org/own/versions/1.0.0'
            body = '{"data":{"type":"registry-provider-versions","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"k","value":""}}]}}}}'
        }
        @{
            arguments = @{ OrganizationName = 'my-org'; Name = 'own'; Version = '1.0.0'; TagBindings = @() }; request = 'PATCH /organizations/my-org/registry-providers/private/my-org/own/versions/1.0.0'
            body = '{"data":{"type":"registry-provider-versions","relationships":{"tag-bindings":{"data":[]}}}}'
        }
    )
    'Get-TfcRegistryProviderPlatformDetails' = @{ arguments = @{ OrganizationName = 'my-org'; Name = 'own'; Version = '1.0.0'; Os = 'linux'; Arch = 'amd64' }; request = 'GET /organizations/my-org/registry-providers/private/my-org/own/versions/1.0.0/platforms/linux/amd64' }
    'Add-TfcRegistryTagBinding' = @{
        arguments = @{ Type = 'modules'; Id = 'mod-1', 'mod-2'; TagBindings = @{ key = 'env'; value = 'test' } }; request = 'POST /tag-bindings/bulk-actions/add'
        body = '{"data":{"type":"tag-binding-bulk-actions","relationships":{"targets":{"data":[{"id":"mod-1","type":"registry-modules"},{"id":"mod-2","type":"registry-modules"}]},"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}}]}}}}'
    }
    'Get-TfcRegistryTagBindingStatus' = @{ arguments = @{ BulkActionId = 'bulktagging-1' }; request = 'GET /tag-bindings/bulk-actions/bulktagging-1' }
    'Get-TfcRegistryComponent' = @(
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/registry-components' }
        @{ arguments = @{ Organization = 'my-org'; Search = 'a b'; AllPages = $true }; request = 'GET /organizations/my-org/registry-components?q=a%20b (all pages)' }
    )
    'Get-TfcRegistryComponentDetails' = @{ arguments = @{ ComponentId = 'comp-1' }; request = 'GET /registry-components/comp-1' }
    'New-TfcRegistryComponent' = @(
        @{
            arguments = @{ Organization = 'my-org'; Name = 'eks' }; request = 'POST /organizations/my-org/registry-components'
            body = '{"data":{"type":"registry-components","attributes":{"name":"eks"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; VcsRepoIdentifier = 'my-org/eks'; OAuthTokenId = 'ot-1' }; request = 'POST /organizations/my-org/registry-components'
            body = '{"data":{"type":"registry-components","attributes":{"vcs-repo":{"identifier":"my-org/eks","display_identifier":"my-org/eks","oauth-token-id":"ot-1"}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'eks'; VcsRepoIdentifier = 'my-org/mono'; GitHubAppInstallationId = 'ghain-1'; SourceDirectory = 'eks'; TagPrefix = 'eks/' }; request = 'POST /organizations/my-org/registry-components'
            body = '{"data":{"type":"registry-components","attributes":{"name":"eks","vcs-repo":{"identifier":"my-org/mono","display_identifier":"my-org/mono","github-app-installation-id":"ghain-1","source-directory":"eks","tag-prefix":"eks/"}}}}'
        }
    )
    'Remove-TfcRegistryComponent' = @{ arguments = @{ ComponentId = 'comp-1' }; result = $true; request = 'DELETE /registry-components/comp-1' }
    'Get-TfcRegistryComponentVersion' = @{ arguments = @{ ComponentId = 'comp-1'; AllPages = $true }; request = 'GET /registry-components/comp-1/versions (all pages)' }
    'New-TfcRegistryComponentVersion' = @{
        arguments = @{ ComponentId = 'comp-1'; Version = '1.0.0' }; request = 'POST /registry-components/comp-1/versions'
        body = '{"data":{"type":"registry-component-versions","attributes":{"version":"1.0.0"}}}'
    }
    'Remove-TfcRegistryComponentVersion' = @{ arguments = @{ ComponentId = 'comp-1'; Version = '1.0.0' }; result = $true; request = 'DELETE /registry-components/comp-1/versions/1.0.0' }
    'Get-TfcRegistryComponentTagBinding' = @{ arguments = @{ ComponentId = 'comp-1'; AllPages = $true }; request = 'GET /registry-components/comp-1/tag-bindings (all pages)' }
    'Set-TfcRegistryComponentTagBinding' = @(
        @{
            arguments = @{ ComponentId = 'comp-1'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'k' } }; request = 'PATCH /registry-components/comp-1'
            body = '{"data":{"type":"registry-components","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"k","value":""}}]}}}}'
        }
        @{
            arguments = @{ ComponentId = 'comp-1'; TagBindings = @() }; request = 'PATCH /registry-components/comp-1'
            body = '{"data":{"type":"registry-components","relationships":{"tag-bindings":{"data":[]}}}}'
        }
    )
    'Get-TfcRegistryComponentVersionTagBinding' = @{ arguments = @{ ComponentVersionId = 'compver-1'; AllPages = $true }; request = 'GET /registry-component-versions/compver-1/tag-bindings (all pages)' }
    'Set-TfcRegistryComponentVersionTagBinding' = @(
        @{
            arguments = @{ ComponentId = 'comp-1'; Version = '1.0.0'; TagBindings = @{ key = 'env'; value = 'test' }, @{ key = 'k' } }; request = 'PATCH /registry-components/comp-1/versions/1.0.0'
            body = '{"data":{"type":"registry-component-versions","relationships":{"tag-bindings":{"data":[{"type":"tag-bindings","attributes":{"key":"env","value":"test"}},{"type":"tag-bindings","attributes":{"key":"k","value":""}}]}}}}'
        }
        @{
            arguments = @{ ComponentId = 'comp-1'; Version = '1.0.0'; TagBindings = @() }; request = 'PATCH /registry-components/comp-1/versions/1.0.0'
            body = '{"data":{"type":"registry-component-versions","relationships":{"tag-bindings":{"data":[]}}}}'
        }
    )

    # Users, tokens and Git access
    'Get-TfcUser' = @{ arguments = @{ UserId = 'user-1' }; request = 'GET /users/user-1' }
    'Get-TfcSSHKeyDetails' = @{ arguments = @{ SSHKeyId = 'sshkey-1' }; request = 'GET /ssh-keys/sshkey-1' }
    'Get-TfcNotificationConfigurationDetails' = @{ arguments = @{ NotificationConfigurationId = 'nc-1' }; request = 'GET /notification-configurations/nc-1' }
    'Get-TfcProject' = @(
        @{ arguments = @{ ProjectId = 'prj-1' }; request = 'GET /projects/prj-1' }
        @{ arguments = @{ Organization = 'my-org'; Search = 'net'; CanCreateWorkspace = $true; CanUpdate = $true; CanMoveStack = $true; Tag = @{ env = 'prod' }; Sort = '-name' }; request = 'GET /organizations/my-org/projects?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=net&filter[permissions][create-workspace]=true&filter[permissions][update]=true&filter[permissions][move-stack]=true&filter[tagged][0][key]=env&filter[tagged][0][value]=prod&sort=-name' }
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/projects?page%5Bsize%5D=20&page%5Bnumber%5D=1' }
    )
    'Get-TfcCostEstimate' = @{ arguments = @{ CostEstimateId = 'ce-1' }; request = 'GET /cost-estimates/ce-1' }
    'Get-TfcFeatureSet' = @(
        @{ arguments = @{ AllPages = $true }; request = 'GET /feature-sets (all pages)' }
        @{ arguments = @{}; request = 'GET /feature-sets' }
        @{ arguments = @{ OrganizationName = 'my-org' }; request = 'GET /organizations/my-org/feature-sets' }
    )
    'Get-TfcSubscription' = @(
        @{ arguments = @{ OrganizationName = 'my-org' }; request = 'GET /organizations/my-org/subscription' }
        @{ arguments = @{ SubscriptionId = 'sub-1' }; request = 'GET /subscriptions/sub-1' }
    )
    'Get-TfcGitHubAppInstallation' = @(
        @{ arguments = @{ OrganizationName = 'my-org'; AllPages = $true }; request = 'GET /organizations/my-org/github-app-installations (all pages)' }
        @{ arguments = @{ Name = 'my-org'; AllPages = $true }; request = 'GET /github-app/installations?filter%5Bname%5D=my-org (all pages)' }
        @{ arguments = @{ OrganizationName = 'my-org' }; request = 'GET /organizations/my-org/github-app-installations' }
        @{ arguments = @{}; request = 'GET /github-app/installations' }
        @{ arguments = @{ Name = 'a&b'; GitHubInstallationId = 54810170 }; request = 'GET /github-app/installations?filter%5Bname%5D=a%26b&filter%5Binstallation_id%5D=54810170' }
    )
    'Add-TfcTeamMember' = @(
        @{
            arguments = @{ TeamId = 'team-1'; OrganizationMembershipIds = 'ou-1' }; result = $true
            request = 'POST /teams/team-1/relationships/organization-memberships'; body = '{"data":[{"type":"organization-memberships","id":"ou-1"}]}'
        }
        @{
            arguments = @{ TeamId = 'team-1'; Usernames = 'ann', 'bob' }; result = $true
            request = 'POST /teams/team-1/relationships/users'; body = '{"data":[{"type":"users","id":"ann"},{"type":"users","id":"bob"}]}'
        }
    )
    'Remove-TfcTeamMember' = @(
        @{
            arguments = @{ TeamId = 'team-1'; OrganizationMembershipIds = 'ou-1' }; result = $true
            request = 'DELETE /teams/team-1/relationships/organization-memberships'; body = '{"data":[{"type":"organization-memberships","id":"ou-1"}]}'
        }
        @{
            arguments = @{ TeamId = 'team-1'; Usernames = 'ann' }; result = $true
            request = 'DELETE /teams/team-1/relationships/users'; body = '{"data":[{"type":"users","id":"ann"}]}'
        }
    )
    'Get-TfcOrganizationToken' = @(
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/authentication-token' }
        @{ arguments = @{ Organization = 'my-org'; AuditTrails = $true }; request = 'GET /organizations/my-org/authentication-token?token=audit-trails' }
    )
    'New-TfcOrganizationToken' = @(
        @{
            arguments = @{ Organization = 'my-org' }; request = 'POST /organizations/my-org/authentication-token'
            body = '{"data":{"type":"authentication-tokens","attributes":{}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; AuditTrails = $true; ExpiredAt = '2027-12-31T00:00:00Z' }; request = 'POST /organizations/my-org/authentication-token?token=audit-trails'
            body = '{"data":{"type":"authentication-tokens","attributes":{"expired-at":"2027-12-31T00:00:00Z"}}}'
        }
    )
    'Remove-TfcOrganizationToken' = @(
        @{ arguments = @{ Organization = 'my-org' }; result = $true; request = 'DELETE /organizations/my-org/authentication-token' }
        @{ arguments = @{ Organization = 'my-org'; AuditTrails = $true }; result = $true; request = 'DELETE /organizations/my-org/authentication-token?token=audit-trails' }
    )
    'Get-TfcMetricsToken' = @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/metrics-tokens' }
    'New-TfcMetricsToken' = @(
        @{
            arguments = @{ Organization = 'my-org'; Name = 'grafana' }; request = 'POST /organizations/my-org/metrics-tokens'
            body = '{"data":{"type":"metrics-tokens","attributes":{"name":"grafana"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'grafana'; ExpiresAt = '2027-12-31T01:00:00+01:00' }; request = 'POST /organizations/my-org/metrics-tokens'
            body = '{"data":{"type":"metrics-tokens","attributes":{"name":"grafana","expires-at":"2027-12-31T00:00:00Z"}}}'
        }
    )
    'Remove-TfcMetricsToken' = @{ arguments = @{ Organization = 'my-org'; TokenId = 'abc' }; result = $true; request = 'DELETE /organizations/my-org/metrics-tokens/abc' }
    'Add-TfcOAuthClientProject' = @{
        arguments = @{ OAuthClientId = 'oc-1'; ProjectIds = 'prj-1', 'prj-2' }; result = $true; request = 'POST /oauth-clients/oc-1/relationships/projects'
        body = '{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]}'
    }
    'Remove-TfcOAuthClientProject' = @{
        arguments = @{ OAuthClientId = 'oc-1'; ProjectIds = 'prj-1' }; result = $true; request = 'DELETE /oauth-clients/oc-1/relationships/projects'
        body = '{"data":[{"type":"projects","id":"prj-1"}]}'
    }
    'New-TfcOAuthClient' = @(
        @{
            arguments = @{ Organization = 'my-org'; ServiceProvider = 'github'; HttpUrl = 'https://github.com'; ApiUrl = 'https://api.github.com'; Key = 'k'; Secret = 's' }
            request = 'POST /organizations/my-org/oauth-clients'
            body = '{"data":{"type":"oauth-clients","attributes":{"service-provider":"github","http-url":"https://github.com","api-url":"https://api.github.com","key":"k","secret":"s"}}}'
        }
        @{
            arguments = @{
                Organization = 'my-org'; ServiceProvider = 'ado_services'; HttpUrl = 'https://dev.azure.com'; ApiUrl = 'https://dev.azure.com'; Name = 'ado'
                OAuthTokenString = 't'; AdoOrganizationName = 'my-company'; AgentPoolId = 'apool-1'
            }
            request = 'POST /organizations/my-org/oauth-clients'
            body = '{"data":{"type":"oauth-clients","attributes":{"service-provider":"ado_services","http-url":"https://dev.azure.com","api-url":"https://dev.azure.com","name":"ado","oauth-token-string":"t","ado-org-name":"my-company"},"relationships":{"agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; ServiceProvider = 'ado_server'; HttpUrl = 'https://ado.example'; ApiUrl = 'https://ado.example'; OAuthTokenString = 't'; PrivateKey = 'p'; RsaPublicKey = 'r' }
            request = 'POST /organizations/my-org/oauth-clients'
            body = '{"data":{"type":"oauth-clients","attributes":{"service-provider":"ado_server","http-url":"https://ado.example","api-url":"https://ado.example","oauth-token-string":"t","private-key":"p","rsa-public-key":"r"}}}'
        }
    )
    'Update-TfcOAuthClient' = @(
        @{ arguments = @{ OAuthClientId = 'oc-1'; Name = ''; RsaPublicKey = ''; AdoOrganizationName = '' }; request = 'PATCH /oauth-clients/oc-1'; body = '{"data":{"type":"oauth-clients","id":"oc-1","attributes":{"name":"","rsa-public-key":"","ado-org-name":""}}}' }
        @{
            arguments = @{ OAuthClientId = 'oc-1'; OAuthTokenString = 't'; RsaPublicKey = 'r'; AdoOrganizationName = 'my-company' }; request = 'PATCH /oauth-clients/oc-1'
            body = '{"data":{"type":"oauth-clients","id":"oc-1","attributes":{"oauth-token-string":"t","rsa-public-key":"r","ado-org-name":"my-company"}}}'
        }
        @{
            arguments = @{ OAuthClientId = 'oc-1'; OrganizationScoped = $false }; request = 'PATCH /oauth-clients/oc-1'
            body = '{"data":{"type":"oauth-clients","id":"oc-1","attributes":{"organization-scoped":false}}}'
        }
    )

    # Runs
    'New-TfcRun' = @(
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop' }; request = 'POST /runs'
            body = '{"data":{"type":"runs","attributes":{"is-destroy":false,"auto-apply":false},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}}}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; PlanOnly = $true; TerraformVersion = '1.14.0'; ReplaceAddrs = 'a.b'; NoRefresh = $true; AllowConfigGeneration = $true; DebuggingMode = $true }
            request = 'POST /runs'
            body = '{"data":{"type":"runs","attributes":{"is-destroy":false,"auto-apply":false,"plan-only":true,"terraform-version":"1.14.0","replace-addrs":["a.b"],"refresh":false,"allow-config-generation":true,"debugging-mode":true},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}}}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; RefreshOnly = $true; SavePlan = $true; AllowEmptyApply = $true }; request = 'POST /runs'
            body = '{"data":{"type":"runs","attributes":{"is-destroy":false,"auto-apply":false,"refresh-only":true,"save-plan":true,"allow-empty-apply":true},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}}}}}'
        }
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; ActionAddress = 'action.a.b' }; request = 'POST /runs'
            body = '{"data":{"type":"runs","attributes":{"is-destroy":false,"auto-apply":false,"invoke-action-addrs":["action.a.b"]},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}}}}}'
        }
        # A value for a variable is HCL, in which a text needs quotes and ${ and %{ must be doubled.
        @{
            arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Variables = @{ a = 'x "y"'; b = 3; c = $true; d = @('one'); e = @{ k = 'v' }; f = '${a} %{b} $c' } }; request = 'POST /runs'
            body = '{"data":{"type":"runs","attributes":{"is-destroy":false,"auto-apply":false,"variables":[{"key":"a","value":"\"x \\\"y\\\"\""},{"key":"b","value":"3"},{"key":"c","value":"true"},{"key":"d","value":"[\"one\"]"},{"key":"e","value":"{\"k\":\"v\"}"},{"key":"f","value":"\"$${a} %%{b} $c\""}]},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}}}}}'
        }
    )

    # Terraform actions
    'Get-TfcTerraformAction' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/terraform-actions' }
        @{
            arguments = @{ WorkspaceId = 'ws-1'; Provider = 'aws'; ModuleAddress = 'system:root_module'; InvokedSince = '2027-01-01T00:00:00Z'; InvokedUntil = '2027-01-02T00:00:00Z'; AllPages = $true }
            request = 'GET /workspaces/ws-1/terraform-actions?filter[provider]=aws&filter[module_address]=system%3Aroot_module&filter[last_invocation][invoked_at][gte]=2027-01-01T00%3A00%3A00Z&filter[last_invocation][invoked_at][lte]=2027-01-02T00%3A00%3A00Z (all pages)'
        }
    )
    'Get-TfcTerraformActionDetails' = @{ arguments = @{ ActionId = 'action-1' }; request = 'GET /terraform-actions/action-1' }
    'Get-TfcTerraformActionFilterOption' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/terraform-actions/filter-options' }
        @{ arguments = @{ ActionId = 'action-1' }; request = 'GET /terraform-actions/action-1/invocations/filter-options' }
    )
    'Get-TfcTerraformActionRunSummary' = @(
        @{ arguments = @{ ActionId = 'action-1' }; request = 'GET /terraform-actions/action-1/invocations/run-summary' }
        @{
            arguments = @{ ActionId = 'action-1'; RunId = 'run-1'; InvocationMethod = 'direct', 'lifecycle'; Status = 'not_successful'; InvokedBy = 'a', 'system:not_a_user'; Source = 'terraform+cloud'; InvokedSince = '2027-01-01T00:00:00Z'; InvokedUntil = '2027-01-02T00:00:00Z'; AllPages = $true }
            request = 'GET /terraform-actions/action-1/invocations/run-summary?filter[run][id]=run-1&filter[invocation_method]=direct%2Clifecycle&filter[aggregate_invocation_status]=not_successful&filter[invoked_by]=a%2Csystem%3Anot_a_user&filter[source]=terraform%2Bcloud&filter[invoked_at][gte]=2027-01-01T00%3A00%3A00Z&filter[invoked_at][lte]=2027-01-02T00%3A00%3A00Z (all pages)'
        }
    )
    'Get-TfcTerraformActionInvocation' = @(
        @{ arguments = @{ ActionId = 'action-1'; RunId = 'run-1' }; request = 'GET /terraform-actions/action-1/runs/run-1/invocations' }
        @{ arguments = @{ ActionId = 'action-1'; RunId = 'run-1'; Status = 'failed', 'not_invoked'; Query = 'a b'; AllPages = $true }; request = 'GET /terraform-actions/action-1/runs/run-1/invocations?filter[status]=failed%2Cnot_invoked&q=a%20b (all pages)' }
    )
    'Get-TfcTerraformActionResourceGroup' = @(
        @{ arguments = @{ ActionId = 'action-1'; RunId = 'run-1' }; request = 'GET /terraform-actions/action-1/runs/run-1/invocations/lifecycle-resource-groups' }
        @{ arguments = @{ ActionId = 'action-1'; RunId = 'run-1'; Status = 'successful'; Query = 'web'; AllPages = $true }; request = 'GET /terraform-actions/action-1/runs/run-1/invocations/lifecycle-resource-groups?filter[aggregate_status]=successful&q=web (all pages)' }
    )

    # Provider sets
    'Get-TfcProviderSet' = @(
        @{ arguments = @{ Organization = 'my-org'; Search = 'aws' }; request = 'GET /organizations/my-org/provider-sets?q=aws' }
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/provider-sets' }
        @{ arguments = @{ Organization = 'my-org'; AllPages = $true }; request = 'GET /organizations/my-org/provider-sets (all pages)' }
    )
    'Get-TfcProviderSetDetails' = @(
        @{ arguments = @{ ProviderSetId = 'provset-1' }; request = 'GET /provider-sets/provset-1' }
        @{ arguments = @{ ProviderSetId = 'provset-1' }; request = 'GET /provider-sets/provset-1' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'our aws' }; request = 'GET /organizations/my-org/provider-sets/our%20aws' }
    )
    'New-TfcProviderSet' = @(
        @{
            arguments = @{ Organization = 'my-org'; Name = 'aws'; ProviderSource = 'registry.terraform.io/hashicorp/aws'; Configuration = 'provider "aws" {}'; Global = $true; Priority = $true; Description = 'd' }
            request = 'POST /organizations/my-org/provider-sets'
            body = '{"data":{"type":"provider-sets","attributes":{"name":"aws","provider-source":"registry.terraform.io/hashicorp/aws","configuration-hcl":"provider \"aws\" {}","global":true,"priority":true,"description":"d"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; Name = 'aws'; ProviderSource = 'registry.terraform.io/hashicorp/aws'; Configuration = 'provider "aws" {}'; ProjectIds = 'prj-1', 'prj-2'; WorkspaceIds = 'ws-1' }
            request = 'POST /organizations/my-org/provider-sets'
            body = '{"data":{"type":"provider-sets","attributes":{"name":"aws","provider-source":"registry.terraform.io/hashicorp/aws","configuration-hcl":"provider \"aws\" {}","global":false,"priority":false},"relationships":{"projects":{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]},"workspaces":{"data":[{"type":"workspaces","id":"ws-1"}]}}}}'
        }
    )
    'Update-TfcProviderSet' = @(
        @{ arguments = @{ ProviderSetId = 'provset-1'; Configuration = '' }; request = 'PATCH /provider-sets/provset-1'; body = '{"data":{"type":"provider-sets","attributes":{"configuration-hcl":""}}}' }
        @{
            arguments = @{ ProviderSetId = 'provset-1'; Name = 'n'; ProviderSource = 's'; Configuration = 'c'; Description = ''; Global = $false; Priority = $false }; request = 'PATCH /provider-sets/provset-1'
            body = '{"data":{"type":"provider-sets","attributes":{"name":"n","provider-source":"s","configuration-hcl":"c","description":"","global":false,"priority":false}}}'
        }
        @{
            arguments = @{ ProviderSetId = 'provset-1'; ProjectIds = @(); WorkspaceIds = 'ws-1' }; request = 'PATCH /provider-sets/provset-1'
            body = '{"data":{"type":"provider-sets","attributes":{},"relationships":{"projects":{"data":[]},"workspaces":{"data":[{"type":"workspaces","id":"ws-1"}]}}}}'
        }
    )
    'Remove-TfcProviderSet' = @{ arguments = @{ ProviderSetId = 'provset-1' }; result = $true; request = 'DELETE /provider-sets/provset-1' }

    # Terraform Enterprise
    'Get-TfcToolVersion' = @(
        @{ arguments = @{ Tool = 'terraform' }; request = 'GET /admin/terraform-versions' }
        @{ arguments = @{ Tool = 'OPA'; AllPages = $true }; request = 'GET /admin/opa-versions (all pages)' }
        @{ arguments = @{ Tool = 'sentinel'; Version = '0.22.1' }; request = 'GET /admin/sentinel-versions?filter%5Bversion%5D=0.22.1' }
        @{ arguments = @{ Tool = 'terraform'; Search = '1.1' }; request = 'GET /admin/terraform-versions?search%5Bversion%5D=1.1' }
        @{ arguments = @{ Tool = 'tfpolicy'; ToolVersionId = 'tool-1' }; request = 'GET /admin/tfpolicy-versions/tool-1' }
    )
    'New-TfcToolVersion' = @(
        @{
            arguments = @{ Tool = 'Terraform'; Version = '1.17.2'; Archs = @{ url = 'https://example.com/a.zip'; sha = 'abc'; os = 'linux'; arch = 'arm64' } }; request = 'POST /admin/terraform-versions'
            body = '{"data":{"type":"terraform-versions","attributes":{"version":"1.17.2","archs":[{"url":"https://example.com/a.zip","sha":"abc","os":"linux","arch":"arm64"}]}}}'
        }
        @{
            arguments = @{ Tool = 'opa'; Version = '1.0.0'; Archs = @{ url = 'https://example.com/a.zip'; sha = 'abc'; os = 'linux'; arch = 'arm64' }; Official = $true; Enabled = $false; Beta = $true; Deprecated = $true; DeprecatedReason = 'old' }; request = 'POST /admin/opa-versions'
            body = '{"data":{"type":"opa-versions","attributes":{"version":"1.0.0","archs":[{"url":"https://example.com/a.zip","sha":"abc","os":"linux","arch":"arm64"}],"official":true,"enabled":false,"beta":true,"deprecated":true,"deprecated-reason":"old"}}}'
        }
    )
    'Update-TfcToolVersion' = @(
        @{
            arguments = @{ Tool = 'sentinel'; ToolVersionId = 'tool-1'; Enabled = $false }; request = 'PATCH /admin/sentinel-versions/tool-1'
            body = '{"data":{"type":"sentinel-versions","attributes":{"enabled":false}}}'
        }
        @{
            arguments = @{ Tool = 'tfpolicy'; ToolVersionId = 'tool-1'; Version = '0.3.1'; Archs = @{ url = 'https://example.com/a.zip'; sha = 'abc'; os = 'linux'; arch = 'arm64' }; Official = $false; Beta = $false; Deprecated = $false; DeprecatedReason = '' }; request = 'PATCH /admin/tfpolicy-versions/tool-1'
            body = '{"data":{"type":"tfpolicy-versions","attributes":{"version":"0.3.1","archs":[{"url":"https://example.com/a.zip","sha":"abc","os":"linux","arch":"arm64"}],"official":false,"beta":false,"deprecated":false,"deprecated-reason":""}}}'
        }
    )
    'Remove-TfcToolVersion' = @{ arguments = @{ Tool = 'opa'; ToolVersionId = 'tool-1' }; result = $true; request = 'DELETE /admin/opa-versions/tool-1' }

    # SCIM
    'Get-TfcSCIMConfiguration' = @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/scim-configuration' }
    'New-TfcSCIMConfiguration' = @(
        @{ arguments = @{ Organization = 'my-org' }; request = 'POST /organizations/my-org/scim-configuration'; body = '{"data":{"type":"scim-configurations","attributes":{"enabled":true}}}' }
        @{ arguments = @{ Organization = 'my-org'; Disabled = $true }; request = 'POST /organizations/my-org/scim-configuration'; body = '{"data":{"type":"scim-configurations","attributes":{"enabled":false}}}' }
    )
    'Enable-TfcSCIMConfiguration' = @{ arguments = @{ Organization = 'my-org' }; request = 'PUT /organizations/my-org/scim-configuration/actions/enable' }
    'Disable-TfcSCIMConfiguration' = @{ arguments = @{ Organization = 'my-org' }; request = 'PUT /organizations/my-org/scim-configuration/actions/disable' }
    'Remove-TfcSCIMConfiguration' = @{ arguments = @{ Organization = 'my-org' }; result = $true; request = 'DELETE /organizations/my-org/scim-configuration' }
    'Get-TfcSCIMToken' = @(
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1' }; request = 'GET /scim-configurations/scimconf-1/authentication-tokens' }
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1'; AllPages = $true }; request = 'GET /scim-configurations/scimconf-1/authentication-tokens (all pages)' }
    )
    'New-TfcSCIMToken' = @(
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1' }; request = 'POST /scim-configurations/scimconf-1/authentication-tokens'; body = '{"data":{"type":"authentication-tokens","attributes":{}}}' }
        @{
            arguments = @{ SCIMConfigurationId = 'scimconf-1'; Description = 'idp'; ExpiresAt = '2027-03-01T00:00:00Z' }; request = 'POST /scim-configurations/scimconf-1/authentication-tokens'
            body = '{"data":{"type":"authentication-tokens","attributes":{"description":"idp","expired-at":"2027-03-01T00:00:00Z"}}}'
        }
    )

    # OIDC configurations for HYOK
    'New-TfcOIDCConfiguration' = @(
        @{
            arguments = @{ Organization = 'my-org'; RoleArn = 'arn:aws:iam::1:role/x' }; request = 'POST /organizations/my-org/oidc-configurations'
            body = '{"data":{"type":"aws-oidc-configurations","attributes":{"role-arn":"arn:aws:iam::1:role/x"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; ClientId = 'c'; SubscriptionId = 's'; TenantId = 't' }; request = 'POST /organizations/my-org/oidc-configurations'
            body = '{"data":{"type":"azure-oidc-configurations","attributes":{"client-id":"c","subscription-id":"s","tenant-id":"t"}}}'
        }
        @{
            arguments = @{ Organization = 'my-org'; ServiceAccountEmail = 'e'; WorkloadProviderName = 'w'; ProjectNumber = '1' }; request = 'POST /organizations/my-org/oidc-configurations'
            body = '{"data":{"type":"gcp-oidc-configurations","attributes":{"service-account-email":"e","workload-provider-name":"w","project-number":"1"}}}'
        }
        @{ arguments = @{ Organization = 'my-org'; VaultAddress = 'a'; VaultRole = 'r' }; request = 'POST /organizations/my-org/oidc-configurations'; body = '{"data":{"type":"vault-oidc-configurations","attributes":{"address":"a","role":"r"}}}' }
        @{
            arguments = @{ Organization = 'my-org'; VaultAddress = 'a'; VaultRole = 'r'; VaultNamespace = 'n'; VaultAuthPath = 'p'; VaultCACertificate = 'x' }; request = 'POST /organizations/my-org/oidc-configurations'
            body = '{"data":{"type":"vault-oidc-configurations","attributes":{"address":"a","role":"r","namespace":"n","auth-path":"p","encoded-cacert":"x"}}}'
        }
    )
    'Get-TfcOIDCConfiguration' = @{ arguments = @{ OidcConfigurationId = 'awsoidc-1' }; request = 'GET /oidc-configurations/awsoidc-1' }
    'Remove-TfcOIDCConfiguration' = @{ arguments = @{ OidcConfigurationId = 'awsoidc-1' }; result = $true; request = 'DELETE /oidc-configurations/awsoidc-1' }

    # Lists: the filters, and the pages after the first one
    'Get-TfcAdminUser' = @(
        @{ arguments = @{ Email = 'a@example.com'; Admin = $false; Suspended = $true; AllPages = $true }; request = 'GET /admin/users?q=a%40example.com&filter[admin]=false&filter[suspended]=true (all pages)' }
        @{ arguments = @{ Username = 'mona' }; request = 'GET /admin/users?q=mona' }
    )
    'Get-TfcAgentPool' = @{ arguments = @{ Organization = 'my-org'; Search = 'a b'; AllowedWorkspaceName = 'ws'; AllowedProjectName = 'prj'; AllowedStackName = 'st'; Sort = '-created-at' }; request = 'GET /organizations/my-org/agent-pools?q=a%20b&filter[allowed_workspaces][name]=ws&filter[allowed_projects][name]=prj&filter[allowed_stacks][name]=st&sort=-created-at' }
    'Get-TfcAgent' = @{ arguments = @{ AgentPoolId = 'apool-1'; LastPingSince = '2027-01-01T00:00:00Z'; AllPages = $true }; request = 'GET /agent-pools/apool-1/agents?filter[last-ping-since]=2027-01-01T00%3A00%3A00Z (all pages)' }
    'Get-TfcAgentToken' = @{ arguments = @{ AgentPoolId = 'apool-1'; Sort = '-created-at'; AllPages = $true }; request = 'GET /agent-pools/apool-1/authentication-tokens?sort=-created-at (all pages)' }
    'Get-TfcGroupMemberRole' = @{ arguments = @{ ResourceType = 'projects'; ResourceId = 'prj-1'; Search = 'dev'; Sort = 'name'; AllPages = $true }; request = 'GET /member-roles/projects/prj-1?q=dev&sort=name (all pages)' }
    'Get-TfcGroupMemberRoleDetails' = @{ arguments = @{ ResourceType = 'projects'; ResourceId = 'prj-1'; GroupId = 'iam.group:1' }; request = 'GET /member-roles/projects/prj-1?filter[member_type]=groups&filter[group_id]=iam.group%3A1&filter[member_id]=iam.group%3A1' }
    'Get-TfcOrganizationMembership' = @(
        @{ arguments = @{ OrganizationName = 'my-org'; Search = 'mona'; Status = 'invited'; Email = 'a@example.com', 'b@example.com'; AllPages = $true }; request = 'GET /organizations/my-org/organization-memberships?q=mona&filter[status]=invited&filter[email]=a%40example.com%2Cb%40example.com (all pages)' }
        @{ arguments = @{ OrganizationName = 'my-org'; MembershipId = 'ou-1' }; request = 'GET /organization-memberships/ou-1' }
    )
    'Get-TfcOrganizationTag' = @{ arguments = @{ OrganizationName = 'my-org'; Search = 'env'; ExcludeWorkspaceId = 'ws-1' }; request = 'GET /organizations/my-org/tags?q=env&filter[exclude][taggable][id]=ws-1' }
    'Get-TfcOrganization' = @(
        @{ arguments = @{ Search = 'my' }; request = 'GET /organizations?q=my' }
        @{ arguments = @{ SearchName = 'my'; SearchEmail = '@example.com'; AllPages = $true }; request = 'GET /organizations?q[name]=my&q[email]=%40example.com (all pages)' }
    )
    'Get-TfcPolicy' = @{ arguments = @{ OrganizationName = 'my-org'; Search = 'deny'; Kind = 'opa'; AllPages = $true }; request = 'GET /organizations/my-org/policies?search[name]=deny&filter[kind]=opa (all pages)' }
    'Get-TfcPolicySet' = @(
        @{ arguments = @{ OrganizationName = 'my-org'; Search = 'deny'; Kind = 'tfpolicy'; Versioned = $false; Include = 'policies', 'projects'; AllPages = $true }; request = 'GET /organizations/my-org/policy-sets?search[name]=deny&filter[kind]=tfpolicy&filter[versioned]=false&include=policies%2Cprojects (all pages)' }
        @{ arguments = @{ OrganizationName = 'my-org'; Versioned = $true }; request = 'GET /organizations/my-org/policy-sets?filter[versioned]=true' }
        @{ arguments = @{ OrganizationName = 'my-org'; PolicySetId = 'polset-1'; Include = 'policies' }; request = 'GET /policy-sets/polset-1?include=policies' }
    )
    'Get-TfcPolicySetOutcome' = @{ arguments = @{ PolicyEvaluationId = 'poleval-1'; Status = 'failed'; EnforcementLevel = 'mandatory' }; request = 'GET /policy-evaluations/poleval-1/policy-set-outcomes?page%5Bsize%5D=20&page%5Bnumber%5D=1&filter[0][status]=failed&filter[0][enforcementLevel]=mandatory' }
    'Get-TfcRegistryModule' = @(
        @{ arguments = @{ Organization = 'my-org'; Search = 'vpc'; RegistryName = 'public'; Provider = 'aws' }; request = 'GET /organizations/my-org/registry-modules?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=vpc&filter[registry_name]=public&filter[provider]=aws' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws' }; request = 'GET /organizations/my-org/registry-modules/private/my-org/vpc/aws' }
    )
    'Get-TfcRegistryProvider' = @{ arguments = @{ Organization = 'my-org'; Search = 'aws'; RegistryName = 'public' }; request = 'GET /organizations/my-org/registry-providers?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=aws&filter[registry_name]=public' }
    'Get-TfcRegistryModuleVersion' = @{ arguments = @{ OrganizationName = 'my-org'; RegistryName = 'private'; Namespace = 'my-org'; Name = 'vpc'; Provider = 'aws'; Tag = @{ env = 'prod'; approved = '' }; AllPages = $true }; request = 'GET /organizations/my-org/registry-modules/private/my-org/vpc/aws/versions?filter[tagged][0][key]=approved&filter[tagged][1][key]=env&filter[tagged][1][value]=prod (all pages)' }
    'Get-TfcRegistryProviderVersion' = @{ arguments = @{ OrganizationName = 'my-org'; RegistryName = 'private'; Namespace = 'my-org'; Name = 'own'; Tag = @{ env = 'prod' }; AllPages = $true }; request = 'GET /organizations/my-org/registry-providers/private/my-org/own/versions?filter[tagged][0][key]=env&filter[tagged][0][value]=prod (all pages)' }
    'Find-TfcRegistryModule' = @{ arguments = @{ OrganizationName = 'my-org'; Query = 'vpc'; AllPages = $true }; request = 'GET /organizations/my-org/registry-modules?q=vpc&page%5Bnumber%5D=1&page%5Bsize%5D=20 (all pages)' }
    'Find-TfcRegistryProvider' = @{ arguments = @{ OrganizationName = 'my-org'; Query = 'aws'; AllPages = $true }; request = 'GET /organizations/my-org/registry-providers?q=aws&page%5Bnumber%5D=1&page%5Bsize%5D=20 (all pages)' }
    'Get-TfcRegistryModuleTestRun' = @{ arguments = @{ Organization = 'my-org'; ModuleName = 'vpc'; ProviderName = 'aws'; Source = 'tfe-api', 'tfe-cli'; AllPages = $true }; request = 'GET /organizations/my-org/tests/registry-modules/private/my-org/vpc/aws/test-runs?filter[source]=tfe-api%2Ctfe-cli (all pages)' }
    'Get-TfcRun' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Status = 'errored', 'canceled'; StatusGroup = 'final'; Operation = 'destroy'; Source = 'tfe-ui', 'tfe-api'; AgentPoolName = 'p 1'; Timeframe = 'year'; Search = 'a&b'; SearchUser = 'mona'; SearchCommit = 'abc' }; request = 'GET /workspaces/ws-abcdefghijklmnop/runs?page%5Bsize%5D=20&page%5Bnumber%5D=1&filter[status]=errored%2Ccanceled&filter[status_group]=final&filter[operation]=destroy&filter[source]=tfe-ui%2Ctfe-api&filter[agent_pool_names]=p%201&filter[timeframe]=year&search[basic]=a%26b&search[user]=mona&search[commit]=abc' }
    'Get-TfcOrganizationRun' = @{ arguments = @{ Organization = 'my-org'; Status = 'errored', 'canceled'; StatusGroup = 'final'; Operation = 'destroy'; Source = 'tfe-ui', 'tfe-api'; AgentPoolName = 'p 1'; WorkspaceName = 'app', 'db'; Timeframe = 'year'; Search = 'a&b'; SearchUser = 'mona'; SearchCommit = 'abc' }; request = 'GET /organizations/my-org/runs?page%5Bsize%5D=20&page%5Bnumber%5D=1&filter[status]=errored%2Ccanceled&filter[status_group]=final&filter[operation]=destroy&filter[source]=tfe-ui%2Ctfe-api&filter[agent_pool_names]=p%201&filter[workspace_names]=app%2Cdb&filter[timeframe]=year&search[basic]=a%26b&search[user]=mona&search[commit]=abc' }
    'Get-TfcStackDeploymentGroup' = @(
        @{ arguments = @{ StackConfigurationId = 'stc-1'; Status = 'failed', 'pending'; Search = 'a'; Sort = '-status-priority'; AllPages = $true }; request = 'GET /stack-configurations/stc-1/stack-deployment-groups?filter[status]=failed%2Cpending&q=a&sort=-status-priority (all pages)' }
        @{ arguments = @{ StackConfigurationId = 'stc-1'; Name = 'a' }; request = 'GET /stack-configurations/stc-1/stack-deployment-groups/a' }
    )
    'Get-TfcStackDeployment' = @{ arguments = @{ StackId = 'st-1'; Search = 'a'; Sort = '-deployment' }; request = 'GET /stacks/st-1/stack-deployments?page%5Bnumber%5D=1&page%5Bsize%5D=20&q=a&sort=-deployment' }
    'Get-TfcStack' = @{ arguments = @{ OrganizationName = 'my-org'; Sort = '-latest-configuration.updated-at' }; request = 'GET /organizations/my-org/stacks?page%5Bnumber%5D=1&page%5Bsize%5D=20&sort=-latest-configuration.updated-at' }
    'Get-TfcRunTask' = @{ arguments = @{ Organization = 'my-org'; Include = 'workspace_tasks' }; request = 'GET /organizations/my-org/tasks?include=workspace_tasks' }
    'Get-TfcRunTaskDetails' = @{ arguments = @{ TaskId = 'task-1'; Include = 'workspace_tasks', 'workspace_tasks.workspace' }; request = 'GET /tasks/task-1?include=workspace_tasks%2Cworkspace_tasks.workspace' }
    'Get-TfcNoCodeModule' = @{ arguments = @{ NoCodeModuleId = 'nocode-1'; Include = 'variable_options' }; request = 'GET /no-code-modules/nocode-1?include=variable_options' }
    'Get-TfcOrganizationTeamToken' = @{ arguments = @{ Organization = 'my-org'; Search = 'dev'; Status = 'expired', 'expiring_in_7_days'; Sort = '-expired-at'; AllPages = $true }; request = 'GET /organizations/my-org/team-tokens?q=dev&filter[expiry_status]=expired%2Cexpiring_in_7_days&sort=-expired-at (all pages)' }
    'Get-TfcTeam' = @{ arguments = @{ Organization = 'my-org'; Search = 'dev'; Name = 'a', 'b' }; request = 'GET /organizations/my-org/teams?q=dev&filter[names]=a%2Cb' }
    'Get-TfcVCSEvent' = @{ arguments = @{ Organization = 'my-org'; OAuthClientId = 'oc-1', 'oc-2'; Include = 'oauth_client' }; request = 'GET /organizations/my-org/vcs-events?filter%5Boauth_client_external_ids%5D=oc-1,oc-2&include=oauth_client' }
    'Get-TfcWorkspace' = @(
        @{ arguments = @{ Organization = 'my-org'; Search = 'app'; NamePattern = '*-prod'; ProjectId = 'prj-1'; Tag = @{ env = 'prod' }; TagName = 'a', 'b'; ExcludeTagName = 'old'; CurrentRunStatus = 'errored', 'applied'; Sort = '-current-run.created-at' }; request = 'GET /organizations/my-org/workspaces?page%5Bsize%5D=20&page%5Bnumber%5D=1&search[name]=app&search[wildcard-name]=%2A-prod&filter[project][id]=prj-1&filter[tagged][0][key]=env&filter[tagged][0][value]=prod&search[tags]=a%2Cb&search[exclude-tags]=old&filter[current-run][status]=errored%2Capplied&sort=-current-run.created-at' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'app' }; request = 'GET /organizations/my-org/workspaces/app' }
    )
    'Get-TfcVariableSet' = @{ arguments = @{ Organization = 'my-org'; Search = 'aws' }; request = 'GET /organizations/my-org/varsets?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=aws' }
    'Get-TfcProjectVariableSet' = @{ arguments = @{ ProjectId = 'prj-1'; Search = 'aws' }; request = 'GET /projects/prj-1/varsets?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=aws' }
    'Get-TfcWorkspaceVariableSet' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1'; Search = 'aws' }; request = 'GET /workspaces/ws-1/varsets?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=aws' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; Available = $true; Search = 'aws'; AllPages = $true }; request = 'GET /workspaces/ws-1/applicable-varsets?page%5Bsize%5D=20&page%5Bnumber%5D=1&q=aws (all pages)' }
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/varsets?page%5Bsize%5D=20&page%5Bnumber%5D=1' }
    )
    'Get-TfcGPGKey' = @{ arguments = @{ RegistryName = 'private'; Namespace = 'my-org'; PageSize = 100; PageNumber = 2 }; request = 'GET https://app.terraform.io/api/registry/private/v2/gpg-keys?filter%5Bnamespace%5D=my-org&page%5Bsize%5D=100&page%5Bnumber%5D=2' }
    'Get-TfcAssessmentResult' = @{ arguments = @{ WorkspaceId = 'ws-1'; AllPages = $true }; request = 'GET /workspaces/ws-1/assessment-results (all pages)' }
    'Get-TfcComment' = @{ arguments = @{ RunId = 'run-1'; AllPages = $true }; request = 'GET /runs/run-1/comments (all pages)' }
    'Get-TfcHYOKKeyVersionRefresh' = @{ arguments = @{ ConfigurationId = 'hyokc-1'; AllPages = $true }; request = 'GET /hyok-configurations/hyokc-1/hyok-customer-key-versions?refresh=true (all pages)' }
    'Get-TfcIPAllowListRange' = @{ arguments = @{ IPAllowListId = 'cidrl-1'; AllPages = $true }; request = 'GET /cidr-range-lists/cidrl-1/relationships/cidr-ranges (all pages)' }
    'Get-TfcNotificationConfiguration' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; AllPages = $true }; request = 'GET /workspaces/ws-abcdefghijklmnop/notification-configurations (all pages)' }
    'Get-TfcProjectNotificationConfiguration' = @{ arguments = @{ ProjectId = 'prj-1'; AllPages = $true }; request = 'GET /projects/prj-1/notification-configurations (all pages)' }
    'Get-TfcTeamNotificationConfiguration' = @{ arguments = @{ TeamId = 'team-1'; AllPages = $true }; request = 'GET /teams/team-1/notification-configurations (all pages)' }
    'Get-TfcOAuthClient' = @{ arguments = @{ Organization = 'my-org'; AllPages = $true }; request = 'GET /organizations/my-org/oauth-clients (all pages)' }
    'Get-TfcOAuthToken' = @(
        @{ arguments = @{ OAuthClientId = 'oc-1'; AllPages = $true }; request = 'GET /oauth-clients/oc-1/oauth-tokens (all pages)' }
        @{ arguments = @{ OAuthClientId = 'oc-1'; AllPages = $true }; request = 'GET /oauth-clients/oc-1/oauth-tokens (all pages)' }
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/oauth-tokens' }
        @{ arguments = @{ Organization = 'my-org'; Provider = 'github'; AllPages = $true }; request = 'GET /organizations/my-org/oauth-tokens?filter[provider]=github (all pages)' }
    )
    'Get-TfcPolicyCheck' = @{ arguments = @{ RunId = 'run-1'; AllPages = $true }; request = 'GET /runs/run-1/policy-checks (all pages)' }
    'Get-TfcPolicyEvaluationTask' = @{ arguments = @{ TaskStageId = 'ts-1'; AllPages = $true }; request = 'GET /task-stages/ts-1/policy-evaluations (all pages)' }
    'Get-TfcPolicySetParameter' = @{ arguments = @{ PolicySetId = 'polset-1'; AllPages = $true }; request = 'GET /policy-sets/polset-1/parameters (all pages)' }
    'Get-TfcProjectTeamAccess' = @{ arguments = @{ ProjectId = 'prj-1'; AllPages = $true }; request = 'GET /team-projects?filter%5Bproject%5D%5Bid%5D=prj-1 (all pages)' }
    'Get-TfcSSHKey' = @{ arguments = @{ Organization = 'my-org'; AllPages = $true }; request = 'GET /organizations/my-org/ssh-keys (all pages)' }
    'Get-TfcStackConfiguration' = @{ arguments = @{ StackId = 'st-1'; AllPages = $true }; request = 'GET /stacks/st-1/stack-configurations (all pages)' }
    'Get-TfcStackConfigurationDiagnostic' = @{ arguments = @{ StackConfigurationId = 'stc-1'; AllPages = $true }; request = 'GET /stack-configurations/stc-1/stack-diagnostics (all pages)' }
    'Get-TfcStackDeploymentStepDiagnostic' = @{ arguments = @{ StackDeploymentStepId = 'sds-1'; AllPages = $true }; request = 'GET /stack-deployment-steps/sds-1/stack-diagnostics (all pages)' }
    'Get-TfcStateVersionOutput' = @{ arguments = @{ StateVersionId = 'sv-1'; AllPages = $true }; request = 'GET /state-versions/sv-1/outputs (all pages)' }
    'Get-TfcTeamAccess' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; AllPages = $true }; request = 'GET /team-workspaces?filter%5Bworkspace%5D%5Bid%5D=ws-abcdefghijklmnop (all pages)' }
    'Get-TfcTeamMember' = @{ arguments = @{ TeamId = 'team-1'; AllPages = $true }; request = 'GET /teams/team-1/relationships/organization-memberships (all pages)' }
    'Get-TfcVariableSetVariable' = @{ arguments = @{ VariableSetId = 'varset-1'; AllPages = $true }; request = 'GET /varsets/varset-1/relationships/vars (all pages)' }
    'Get-TfcWorkspaceResource' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; AllPages = $true }; request = 'GET /workspaces/ws-abcdefghijklmnop/resources (all pages)' }
    'Get-TfcWorkspaceRunTask' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; AllPages = $true }; request = 'GET /workspaces/ws-abcdefghijklmnop/tasks (all pages)' }

    # Values that are cleared
    'Update-TfcVariableSetVariable' = @(
        @{ arguments = @{ VariableSetId = 'varset-1'; VariableId = 'var-1'; Value = ''; Description = '' }; request = 'PATCH /varsets/varset-1/relationships/vars/var-1'; body = '{"data":{"type":"vars","id":"var-1","attributes":{"value":"","description":""}}}' }
        @{ arguments = @{ VariableSetId = 'varset-1'; VariableId = 'var-1'; Key = 'k'; Value = 'v'; Category = 'env'; Sensitive = $false }; request = 'PATCH /varsets/varset-1/relationships/vars/var-1'; body = '{"data":{"type":"vars","id":"var-1","attributes":{"key":"k","value":"v","category":"env","sensitive":false}}}' }
    )
    'Update-TfcPolicySetParameter' = @{ arguments = @{ PolicySetId = 'polset-1'; ParameterId = 'var-1'; Value = '' }; request = 'PATCH /policy-sets/polset-1/parameters/var-1'; body = '{"data":{"type":"vars","id":"var-1","attributes":{"value":""}}}' }

    # More options
    'New-TfcAgentPool' = @{ arguments = @{ Organization = 'my-org'; Name = 'n'; OrganizationScoped = $false; AllowedWorkspaces = 'ws-1', 'ws-2'; AllowedStacks = 'st-1'; AllowedModules = 'mod-1'; ExcludedStacks = 'st-2'; ExcludedModules = 'mod-2'; AllowedProjects = 'prj-1'; ExcludedWorkspaces = 'ws-3' }; request = 'POST /organizations/my-org/agent-pools'; body = '{"data":{"type":"agent-pools","attributes":{"name":"n","organization-scoped":false},"relationships":{"allowed-workspaces":{"data":[{"type":"workspaces","id":"ws-1"},{"type":"workspaces","id":"ws-2"}]},"allowed-stacks":{"data":[{"type":"stacks","id":"st-1"}]},"allowed-modules":{"data":[{"type":"registry-modules","id":"mod-1"}]},"excluded-stacks":{"data":[{"type":"stacks","id":"st-2"}]},"excluded-modules":{"data":[{"type":"registry-modules","id":"mod-2"}]},"allowed-projects":{"data":[{"type":"projects","id":"prj-1"}]},"excluded-workspaces":{"data":[{"type":"workspaces","id":"ws-3"}]}}}}' }
    'Update-TfcAgentPool' = @(
        @{ arguments = @{ AgentPoolId = 'apool-1'; AllowedWorkspaces = 'ws-1', 'ws-2'; AllowedStacks = 'st-1'; AllowedModules = 'mod-1'; ExcludedStacks = 'st-2'; ExcludedModules = 'mod-2'; AllowedProjects = 'prj-1'; ExcludedWorkspaces = 'ws-3' }; request = 'PATCH /agent-pools/apool-1'; body = '{"data":{"type":"agent-pools","relationships":{"allowed-workspaces":{"data":[{"type":"workspaces","id":"ws-1"},{"type":"workspaces","id":"ws-2"}]},"allowed-stacks":{"data":[{"type":"stacks","id":"st-1"}]},"allowed-modules":{"data":[{"type":"registry-modules","id":"mod-1"}]},"excluded-stacks":{"data":[{"type":"stacks","id":"st-2"}]},"excluded-modules":{"data":[{"type":"registry-modules","id":"mod-2"}]},"allowed-projects":{"data":[{"type":"projects","id":"prj-1"}]},"excluded-workspaces":{"data":[{"type":"workspaces","id":"ws-3"}]}}}}' }
        @{ arguments = @{ AgentPoolId = 'apool-1'; AllowedStacks = @() }; request = 'PATCH /agent-pools/apool-1'; body = '{"data":{"type":"agent-pools","relationships":{"allowed-stacks":{"data":[]}}}}' }
    )
    'New-TfcOrganization' = @{ arguments = @{ Name = 'my-org'; Email = 'a@example.com'; SessionTimeout = 60; DefaultExecutionMode = 'agent'; DefaultAgentPoolId = 'apool-1'; AssessmentsEnforced = $true; CostEstimationEnabled = $false; AllowForceDeleteWorkspaces = $true; AggregatedCommitStatusEnabled = $false; SendPassingStatuses = $true; SpeculativePlanManagementEnabled = $false; OwnersTeamSamlRoleId = 'owners'; EnforceHyok = $false; UserTokensEnabled = $true }; request = 'POST /organizations'; body = '{"data":{"type":"organizations","attributes":{"name":"my-org","email":"a@example.com","session-timeout":60,"default-execution-mode":"agent","default-agent-pool-id":"apool-1","assessments-enforced":true,"cost-estimation-enabled":false,"allow-force-delete-workspaces":true,"aggregated-commit-status-enabled":false,"send-passing-statuses-for-untriggered-speculative-plans":true,"speculative-plan-management-enabled":false,"owners-team-saml-role-id":"owners","enforce-hyok":false,"user-tokens-enabled":true}}}' }
    'Update-TfcOrganization' = @(
        @{ arguments = @{ Organization = 'my-org'; RecoverableItemsEnabled = $true }; request = 'PATCH /organizations/my-org'; body = '{"data":{"type":"organizations","attributes":{"recoverable-items-enabled":true}}}' }
        @{ arguments = @{ Organization = 'my-org'; NewName = 'our-org'; StacksDefaultExecutionMode = 'agent'; StacksDefaultAgentPoolId = 'apool-2'; DefaultExecutionMode = 'agent'; DefaultAgentPoolId = 'apool-1'; AssessmentsEnforced = $true; CostEstimationEnabled = $false; AllowForceDeleteWorkspaces = $true; AggregatedCommitStatusEnabled = $false; SendPassingStatuses = $true; SpeculativePlanManagementEnabled = $false; OwnersTeamSamlRoleId = 'owners'; EnforceHyok = $false; UserTokensEnabled = $true }; request = 'PATCH /organizations/my-org'; body = '{"data":{"type":"organizations","attributes":{"name":"our-org","stacks-default-execution-mode":"agent","stacks-default-agent-pool-id":"apool-2","default-execution-mode":"agent","default-agent-pool-id":"apool-1","assessments-enforced":true,"cost-estimation-enabled":false,"allow-force-delete-workspaces":true,"aggregated-commit-status-enabled":false,"send-passing-statuses-for-untriggered-speculative-plans":true,"speculative-plan-management-enabled":false,"owners-team-saml-role-id":"owners","enforce-hyok":false,"user-tokens-enabled":true}}}' }
        @{ arguments = @{ Organization = 'my-org'; Email = 'a@example.com'; SessionTimeout = 60; SessionRemember = 90; CollaboratorAuthPolicy = 'password' }; request = 'PATCH /organizations/my-org'; body = '{"data":{"type":"organizations","attributes":{"email":"a@example.com","session-timeout":60,"session-remember":90,"collaborator-auth-policy":"password"}}}' }
    )
    'New-TfcStateVersion' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; StateData = '{}'; MD5 = 'm'; JsonState = '{"values":1}'; JsonStateOutputs = '{"x":2}'; RunId = 'run-1' }; request = 'POST /workspaces/ws-abcdefghijklmnop/state-versions'; body = '{"data":{"type":"state-versions","attributes":{"state":"e30=","md5":"m","force":false,"json-state":"eyJ2YWx1ZXMiOjF9","json-state-outputs":"eyJ4IjoyfQ=="},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}},"run":{"data":{"type":"runs","id":"run-1"}}}}}' }
    'New-TfcNotificationConfiguration' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; DestinationType = 'generic'; Name = 'n'; Url = 'https://example.com'; Token = 's' }; request = 'POST /workspaces/ws-abcdefghijklmnop/notification-configurations'; body = '{"data":{"type":"notification-configurations","attributes":{"destination-type":"generic","name":"n","enabled":true,"url":"https://example.com","token":"s"}}}' }
    'New-TfcTeamNotificationConfiguration' = @{ arguments = @{ TeamId = 'team-1'; DestinationType = 'email'; Name = 'n'; EmailAllMembers = $true }; request = 'POST /teams/team-1/notification-configurations'; body = '{"data":{"type":"notification-configurations","attributes":{"destination-type":"email","name":"n","enabled":true,"email_all_members":true}}}' }
    'New-TfcProjectNotificationConfiguration' = @{ arguments = @{ ProjectId = 'prj-1'; DestinationType = 'email'; Name = 'n'; EmailAllMembers = $false }; request = 'POST /projects/prj-1/notification-configurations'; body = '{"data":{"type":"notification-configurations","attributes":{"destination-type":"email","name":"n","enabled":true,"email_all_members":false}}}' }
    'Update-TfcNotificationConfiguration' = @(
        @{ arguments = @{ NotificationConfigurationId = 'nc-1'; Token = '' }; request = 'PATCH /notification-configurations/nc-1'; body = '{"data":{"type":"notification-configurations","attributes":{"token":""}}}' }
        @{ arguments = @{ NotificationConfigurationId = 'nc-1'; EmailUserIds = 'user-1', 'user-2' }; request = 'PATCH /notification-configurations/nc-1'; body = '{"data":{"type":"notification-configurations","attributes":{},"relationships":{"users":{"data":[{"type":"users","id":"user-1"},{"type":"users","id":"user-2"}]}}}}' }
    )
    'New-TfcRegistryModuleVersion' = @{ arguments = @{ OrganizationName = 'my-org'; RegistryName = 'private'; Namespace = 'my-org'; Name = 'n'; Provider = 'aws'; Version = '1.0.0'; CommitSha = 'abc' }; request = 'POST /organizations/my-org/registry-modules/private/my-org/n/aws/versions'; body = '{"data":{"type":"registry-module-versions","attributes":{"version":"1.0.0","commit-sha":"abc"}}}' }
    'New-TfcRegistryModuleTestRun' = @{ arguments = @{ Organization = 'my-org'; ModuleName = 'n'; ProviderName = 'aws'; Filters = 'tests/a.tftest.hcl'; TestDirectory = 'checks'; Variables = @{ size = 3; region = 'us-east-1' }; Detailed = $true }; request = 'POST /organizations/my-org/tests/registry-modules/private/my-org/n/aws/test-runs'; body = '{"data":{"type":"test-runs","attributes":{"filters":["tests/a.tftest.hcl"],"test-directory":"checks","variables":[{"key":"region","value":"\"us-east-1\""},{"key":"size","value":"3"}],"verbose":true}}}' }
    'Add-TfcProjectTeamAccess' = @{ arguments = @{ ProjectId = 'prj-1'; TeamId = 'team-1'; Access = 'custom'; SettingsAccess = 'update'; TeamsAccess = 'manage'; WorkspaceCreateAccess = $true; WorkspaceDeleteAccess = $false; WorkspaceMoveAccess = $true; RunTasksAccess = $false; RunsAccess = 'plan'; WorkspaceLockingAccess = $true }; request = 'POST /team-projects'; body = '{"data":{"type":"team-projects","attributes":{"access":"custom","project-access":{"settings":"update","teams":"manage"},"workspace-access":{"create":true,"delete":false,"move":true,"run-tasks":false,"runs":"plan","locking":true}},"relationships":{"project":{"data":{"type":"projects","id":"prj-1"}},"team":{"data":{"type":"teams","id":"team-1"}}}}}' }
    'Update-TfcProjectTeamAccess' = @(
        @{ arguments = @{ TeamProjectId = 'tprj-1'; Access = 'custom'; SettingsAccess = 'update'; TeamsAccess = 'manage'; WorkspaceCreateAccess = $true; WorkspaceDeleteAccess = $false; WorkspaceMoveAccess = $true; RunTasksAccess = $false; RunsAccess = 'plan'; WorkspaceLockingAccess = $true }; request = 'PATCH /team-projects/tprj-1'; body = '{"data":{"type":"team-projects","attributes":{"access":"custom","project-access":{"settings":"update","teams":"manage"},"workspace-access":{"create":true,"delete":false,"move":true,"run-tasks":false,"runs":"plan","locking":true}}}}' }
        @{ arguments = @{ TeamProjectId = 'tprj-1'; VariablesAccess = 'read'; StateVersionsAccess = 'read-outputs'; SentinelMocksAccess = 'read' }; request = 'PATCH /team-projects/tprj-1'; body = '{"data":{"type":"team-projects","attributes":{"workspace-access":{"variables":"read","state-versions":"read-outputs","sentinel-mocks":"read"}}}}' }
    )
    'New-TfcReservedTagKey' = @{ arguments = @{ Organization = 'my-org'; Key = 'env'; DisableOverrides = $true }; request = 'POST /organizations/my-org/reserved-tag-keys'; body = '{"data":{"type":"reserved-tag-keys","attributes":{"key":"env","disable-overrides":true}}}' }
    'Update-TfcReservedTagKey' = @{ arguments = @{ ReservedTagId = 'rtk-1'; Key = 'env'; DisableOverrides = $false }; request = 'PATCH /reserved-tag-keys/rtk-1'; body = '{"data":{"type":"reserved-tag-keys","id":"rtk-1","attributes":{"key":"env","disable-overrides":false}}}' }
    'Update-TfcWorkspaceRunTask' = @{ arguments = @{ WorkspaceId = 'ws-1'; WorkspaceTaskId = 'wstask-1'; Stages = 'pre_apply' }; request = 'PATCH /workspaces/ws-1/tasks/wstask-1'; body = '{"data":{"type":"workspace-tasks","attributes":{"stages":["pre_apply"]}}}' }
    'New-TfcQuery' = @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; Variables = @{ size = 3; region = 'us-east-1' }; GenerateConfigOut = $false; PolicyEvaluationOptIn = $false; PolicyPaths = './policies' }; request = 'POST /queries'; body = '{"data":{"type":"queries","attributes":{"source":"tfe-api","variables":[{"key":"region","value":"\"us-east-1\""},{"key":"size","value":"3"}],"generate-config-out":false,"policy-evaluation-opt-in":false,"policy-paths":["./policies"]},"relationships":{"workspace":{"data":{"type":"workspaces","id":"ws-abcdefghijklmnop"}}}}}' }
    'New-TfcNoCodeModule' = @{ arguments = @{ OrganizationName = 'my-org'; RegistryModuleId = 'mod-1'; Name = 'n'; VersionPin = '1.0.1'; VariableOptions = @{ region = 'us-east-1', 'eu-west-1'; size = 1, 3; spot = $true } }; request = 'POST /organizations/my-org/no-code-modules'; body = '{"data":{"type":"no-code-modules","attributes":{"enabled":true,"version-pin":"1.0.1"},"relationships":{"registry-module":{"data":{"type":"registry-modules","id":"mod-1"}},"variable-options":{"data":[{"type":"variable-options","attributes":{"variable-name":"region","variable-type":"string","options":["us-east-1","eu-west-1"]}},{"type":"variable-options","attributes":{"variable-name":"size","variable-type":"number","options":[1,3]}},{"type":"variable-options","attributes":{"variable-name":"spot","variable-type":"bool","options":[true]}}]}}}}' }
    'Confirm-TfcNoCodeWorkspaceUpgrade' = @{ arguments = @{ NoCodeModuleId = 'nocode-1'; WorkspaceId = 'ws-1'; UpgradeId = 'run-1'; Message = 'go' }; request = 'POST /no-code-modules/nocode-1/workspaces/ws-1/upgrade/run-1'; body = '{"data":{"type":"workspaces","attributes":{"message":"go"}}}' }

    # A policy, whose code goes into a second request
    'New-TfcPolicy' = @{ arguments = @{ OrganizationName = 'my-org'; Name = 'n'; Kind = 'sentinel'; EnforcementLevel = 'advisory'; PolicyCode = ' '; PolicySetIds = 'polset-1' }; request = 'POST /organizations/my-org/policies', 'PUT /policies/x-answer/upload'; body = '{"data":{"type":"policies","attributes":{"name":"n","kind":"sentinel","enforcement-level":"advisory"},"relationships":{"policy-sets":{"data":[{"type":"policy-sets","id":"polset-1"}]}}}}' }

    # The description of a test variable
    'Update-TfcRegistryModuleTestVariable' = @{ arguments = @{ Organization = 'my-org'; ModuleName = 'n'; ProviderName = 'aws'; VariableId = 'var-1'; Description = '' }; request = 'PATCH /organizations/my-org/tests/registry-modules/private/my-org/n/aws/vars/var-1'; body = '{"data":{"type":"vars","id":"var-1","attributes":{"description":""}}}' }

    # Provider sets, variables, plans and Stacks
    'Set-TfcProviderSetProject' = @{ arguments = @{ ProviderSetId = 'provset-1'; ProjectIds = 'prj-1', 'prj-2' }; request = 'POST /provider-sets/provset-1/relationships/projects'; body = '{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]}'; result = $true }
    'Remove-TfcProviderSetProject' = @{ arguments = @{ ProviderSetId = 'provset-1'; ProjectIds = 'prj-1', 'prj-2' }; request = 'DELETE /provider-sets/provset-1/relationships/projects'; body = '{"data":[{"type":"projects","id":"prj-1"},{"type":"projects","id":"prj-2"}]}'; result = $true }
    'Get-TfcProjectProviderSet' = @{ arguments = @{ ProjectId = 'prj-1'; AllPages = $true }; request = 'GET /projects/prj-1/provider-sets (all pages)' }
    'Set-TfcProviderSetWorkspace' = @{ arguments = @{ ProviderSetId = 'provset-1'; WorkspaceIds = 'ws-1', 'ws-2' }; request = 'POST /provider-sets/provset-1/relationships/workspaces'; body = '{"data":[{"type":"workspaces","id":"ws-1"},{"type":"workspaces","id":"ws-2"}]}'; result = $true }
    'Remove-TfcProviderSetWorkspace' = @{ arguments = @{ ProviderSetId = 'provset-1'; WorkspaceIds = 'ws-1', 'ws-2' }; request = 'DELETE /provider-sets/provset-1/relationships/workspaces'; body = '{"data":[{"type":"workspaces","id":"ws-1"},{"type":"workspaces","id":"ws-2"}]}'; result = $true }
    'Get-TfcWorkspaceProviderSet' = @{ arguments = @{ WorkspaceId = 'ws-1'; AllPages = $true }; request = 'GET /workspaces/ws-1/provider-sets (all pages)' }
    'Get-TfcPlanJsonSchema' = @(
        @{ arguments = @{ PlanId = 'plan-1' }; request = 'GET /plans/plan-1/json-schema' }
        @{ arguments = @{ RunId = 'run-1' }; request = 'GET /runs/run-1/plan/json-schema' }
    )
    'Get-TfcPolicyCheckOutput' = @{ arguments = @{ PolicyCheckId = 'polchk-1' }; request = 'GET /policy-checks/polchk-1/output' }
    'Get-TfcAssessmentResultJsonOutput' = @(
        @{ arguments = @{ AssessmentResultId = 'asmtres-1' }; request = 'GET /assessment-results/asmtres-1/json-output' }
        @{ arguments = @{ AssessmentResultId = 'asmtres-1'; Sanitized = $true }; request = 'GET /assessment-results/asmtres-1/sanitized-plan' }
    )
    'Get-TfcWorkspaceVariable' = @(
        @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop' }; request = 'GET /workspaces/ws-abcdefghijklmnop/vars' }
        @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; IncludeVariableSets = $true }; request = 'GET /workspaces/ws-abcdefghijklmnop/all-vars' }
        @{ arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; VariableId = 'var-1' }; request = 'GET /workspaces/ws-abcdefghijklmnop/vars/var-1' }
    )
    'Get-TfcStackOutputConsumer' = @(
        @{ arguments = @{ StackId = 'st-1'; Direction = 'downstream' }; request = 'GET /stacks/st-1/stack-output-consumers/downstream' }
        @{ arguments = @{ StackId = 'st-1'; Direction = 'upstream'; Sort = '-deployment'; AllPages = $true }; request = 'GET /stacks/st-1/stack-output-consumers/upstream?sort=-deployment (all pages)' }
    )
    'Get-TfcStackOutputSummary' = @{ arguments = @{ StackId = 'st-1' }; request = 'GET /stacks/st-1/latest-output-summary' }
    'Get-TfcStackPublishedOutput' = @{ arguments = @{ StackConfigurationId = 'stc-1'; AllPages = $true }; request = 'GET /stack-configurations/stc-1/stack-published-outputs (all pages)' }
    'Get-TfcStackDiagnosticDetails' = @{ arguments = @{ StackDiagnosticId = 'stf-1' }; request = 'GET /stack-diagnostics/stf-1' }
    'Invoke-TfcStackDeploymentStepFail' = @(
        @{ arguments = @{ StackDeploymentStepId = 'sds-1'; Reason = 'It hangs' }; request = 'POST /stack-deployment-steps/sds-1/fail'; body = '{"reason":"It hangs"}' }
        @{ arguments = @{ StackDeploymentStepId = 'sds-1' }; request = 'POST /stack-deployment-steps/sds-1/fail' }
    )

    # Repositories and run tasks
    'Get-TfcOAuthTokenRepository' = @(
        @{ arguments = @{ OAuthTokenId = 'ot-1' }; request = 'GET /oauth-tokens/ot-1/authorized-repos?page[number]=1&page[size]=20' }
        @{ arguments = @{ OAuthTokenId = 'ot-1'; VcsOrganization = 'my devops'; PageNumber = 2; PageSize = 50 }; request = 'GET /oauth-tokens/ot-1/authorized-repos?organization=my%20devops&page[number]=2&page[size]=50' }
    )
    'Get-TfcOAuthTokenVcsOrganization' = @{ arguments = @{ OAuthTokenId = 'ot-1' }; request = 'GET /oauth-tokens/ot-1/vcs-organizations' }
    'Get-TfcVcsRepository' = @{ arguments = @{ Organization = 'my-org'; OAuthTokenId = 'ot-1'; Repository = 'me/app' }; request = 'GET /organizations/my-org/vcs/repo?oauth_token_id=ot-1&identifier=me%2Fapp' }
    'Get-TfcVcsRepositoryDirectory' = @(
        @{ arguments = @{ Organization = 'my-org'; OAuthTokenId = 'ot-1'; Repository = 'me/app' }; request = 'GET /organizations/my-org/vcs/tree?oauth_token_id=ot-1&identifier=me%2Fapp' }
        @{ arguments = @{ Organization = 'my-org'; OAuthTokenId = 'ot-1'; Repository = 'me/app'; Branch = 'feat/a' }; request = 'GET /organizations/my-org/vcs/tree?oauth_token_id=ot-1&identifier=me%2Fapp&branch=feat%2Fa' }
    )
    'Get-TfcGitHubAppRepository' = @{ arguments = @{ OrganizationName = 'my-org'; InstallationId = 'ghain-1'; AllPages = $true }; request = 'GET /organizations/my-org/github-app-installations/ghain-1/repos (all pages)' }
    'Get-TfcGitHubAppOAuthToken' = @{ arguments = @{ UserId = 'user-1'; AllPages = $true }; request = 'GET /users/user-1/github-app-oauth-tokens (all pages)' }
    'Add-TfcGitHubAppInstallation' = @{ arguments = @{ OrganizationName = 'my-org'; InstallationId = 'ghain-1' }; request = 'POST /organizations/my-org/github-app-installations/ghain-1/link-account'; result = $true }
    'Get-TfcRunTaskIntegration' = @(
        @{ arguments = @{ AllPages = $true }; request = 'GET /tasks/integrations (all pages)' }
        @{ arguments = @{ Search = 'cloud'; IncludeInactive = $true }; request = 'GET /tasks/integrations?search=cloud&include_inactive=true' }
    )
    'Get-TfcRunTaskWorkspace' = @{ arguments = @{ RunTaskId = 'task-1'; Include = 'workspace'; AllPages = $true }; request = 'GET /tasks/task-1/relationships/workspace-tasks?include=workspace (all pages)' }
    'Get-TfcRunTaskResultOutcome' = @(
        @{ arguments = @{ TaskResultId = 'taskrs-1'; AllPages = $true }; request = 'GET /task-results/taskrs-1/outcomes (all pages)' }
        @{ arguments = @{ OutcomeId = 'taskrso-1' }; request = 'GET /task-result-outcomes/taskrso-1' }
        @{ arguments = @{ OutcomeId = 'taskrso-1'; Body = $true }; request = 'GET /task-result-outcomes/taskrso-1/body' }
    )
    'Get-TfcRunTaskResultBody' = @{ arguments = @{ TaskResultId = 'taskrs-1' }; request = 'GET /task-results/taskrs-1/body' }

    # Token rules, recoverable items, HYOK and the registry
    'Get-TfcTokenTtlPolicy' = @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/token-ttl-policies' }
    'Set-TfcTokenTtlPolicy' = @{ arguments = @{ Organization = 'my-org'; TokenType = 'team', 'audit_trails'; MaxTtl = '90.12:00:00' }; request = 'PATCH /organizations/my-org/token-ttl-policies'; body = '{"data":{"type":"organization-token-ttl-policies","attributes":{"token-ttl-policies":[{"token-type":"team","max-ttl-ms":7819200000},{"token-type":"audit_trails","max-ttl-ms":7819200000}]}}}' }
    'Remove-TfcOrganizationTeamToken' = @{ arguments = @{ Organization = 'my-org'; TokenIds = 'at-1', 'at-2' }; request = 'DELETE /organizations/my-org/team-tokens'; body = '{"data":[{"type":"authentication-tokens","id":"at-1"},{"type":"authentication-tokens","id":"at-2"}]}'; result = $true }
    'New-TfcTeamToken' = @(
        @{ arguments = @{ TeamId = 'team-1'; ExpiredAt = '2027-12-31T00:00:00Z' }; request = 'POST /teams/team-1/authentication-token'; body = '{"data":{"type":"authentication-tokens","attributes":{"expired-at":"2027-12-31T00:00:00Z"}}}' }
        @{ arguments = @{ TeamId = 'team-1'; Description = 'deployment' }; request = 'POST /teams/team-1/authentication-tokens'; body = '{"data":{"type":"authentication-tokens","attributes":{"description":"deployment"}}}' }
    )
    'Get-TfcRecoverableItem' = @(
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/recoverable-items' }
        @{ arguments = @{ Organization = 'my-org'; Search = 'my app'; Type = 'workspaces'; HasResources = $true; ExpiresAfter = '2027-01-31T12:00:00Z'; Sort = '-expires_at'; Include = 'recoverable', 'project'; AllPages = $true }; request = 'GET /organizations/my-org/recoverable-items?filter[search]=my%20app&filter[recoverable_type]=workspaces&filter[having_managed_resources]=true&filter[expires_after]=2027-01-31T12%3A00%3A00Z&sort=-expires_at&include=recoverable%2Cproject (all pages)' }
    )
    'Restore-TfcRecoverableItem' = @{ arguments = @{ RecoverableItemId = 'x-1' }; request = 'POST /recoverable-items/x-1/actions/recover'; result = $true }
    'Remove-TfcRecoverableItem' = @{ arguments = @{ RecoverableItemId = 'x-1' }; request = 'POST /recoverable-items/x-1/actions/permanently-delete'; result = $true }
    'Update-TfcHYOKConfiguration' = @(
        @{ arguments = @{ ConfigurationId = 'hyokc-1'; Name = 'a'; KekId = 'k'; KmsOptions = @{ 'key-region' = 'us-east-1' }; Primary = $false; AgentPoolId = 'apool-1' }; request = 'PATCH /hyok-configurations/hyokc-1'; body = '{"data":{"type":"hyok-configurations","attributes":{"name":"a","kek-id":"k","kms-options":{"key-region":"us-east-1"},"primary":false},"relationships":{"agent-pool":{"data":{"type":"agent-pools","id":"apool-1"}}}}}' }
        @{ arguments = @{ ConfigurationId = 'hyokc-1'; Name = 'a' }; request = 'PATCH /hyok-configurations/hyokc-1'; body = '{"data":{"type":"hyok-configurations","attributes":{"name":"a"}}}' }
    )
    'Revoke-TfcHYOKConfiguration' = @{ arguments = @{ ConfigurationId = 'hyokc-1' }; request = 'POST /hyok-configurations/hyokc-1/actions/revoke' }
    'Remove-TfcHYOKKeyVersion' = @{ arguments = @{ KeyVersionId = 'keyv-1' }; request = 'DELETE /hyok-customer-key-versions/keyv-1'; result = $true }
    'Update-TfcOIDCConfiguration' = @(
        @{ arguments = @{ ConfigurationId = 'x-1'; RoleArn = 'arn:x' }; request = 'PATCH /oidc-configurations/x-1'; body = '{"data":{"type":"aws-oidc-configurations","attributes":{"role-arn":"arn:x"}}}' }
        @{ arguments = @{ ConfigurationId = 'x-1'; ClientId = 'c'; SubscriptionId = 's'; TenantId = 't' }; request = 'PATCH /oidc-configurations/x-1'; body = '{"data":{"type":"azure-oidc-configurations","attributes":{"client-id":"c","subscription-id":"s","tenant-id":"t"}}}' }
        @{ arguments = @{ ConfigurationId = 'x-1'; ServiceAccountEmail = 'a@b'; WorkloadProviderName = 'w'; ProjectNumber = '7' }; request = 'PATCH /oidc-configurations/x-1'; body = '{"data":{"type":"gcp-oidc-configurations","attributes":{"service-account-email":"a@b","workload-provider-name":"w","project-number":"7"}}}' }
        @{ arguments = @{ ConfigurationId = 'x-1'; VaultAddress = 'https://v'; VaultRole = 'r'; VaultNamespace = ''; VaultAuthPath = 'p'; VaultCACertificate = 'c' }; request = 'PATCH /oidc-configurations/x-1'; body = '{"data":{"type":"vault-oidc-configurations","attributes":{"address":"https://v","role":"r","namespace":"","auth-path":"p","encoded-cacert":"c"}}}' }
    )
    'Update-TfcPolicySetPrewrittenPolicy' = @{ arguments = @{ PolicySetId = 'polset-1'; PolicyIds = 'pol-1', 'pol-2' }; request = 'POST /policy-sets/polset-1/actions/update-ootb-policies'; body = '{"data":[{"type":"policies","id":"pol-1"},{"type":"policies","id":"pol-2"}]}'; result = $true }
    'Get-TfcRegistryModuleTestRunCleanup' = @{ arguments = @{ Organization = 'my-org'; ModuleName = 'vpc'; ProviderName = 'aws'; TestRunId = 't-1'; CleanupId = 'c-1' }; request = 'GET /organizations/my-org/tests/registry-modules/private/my-org/vpc/aws/test-runs/t-1/cleanups/c-1' }
    'Get-TfcRegistryModuleVersionDetails' = @(
        @{ arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws'; Version = '1.2.0' }; request = 'GET https://app.terraform.io/api/registry/v1/modules/my-org/vpc/aws/1.2.0' }
        @{ arguments = @{ Organization = 'my-org'; Name = 'vpc'; Provider = 'aws' }; request = 'GET https://app.terraform.io/api/registry/v1/modules/my-org/vpc/aws' }
    )

    # Terraform Enterprise: organizations, workspaces, runs and tokens
    'Get-TfcAdminOrganization' = @(
        @{ arguments = @{  }; request = 'GET /admin/organizations' }
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /admin/organizations/my-org' }
        @{ arguments = @{ Organization = 'my-org'; IncludeOwners = $true }; request = 'GET /admin/organizations/my-org?include=owners' }
        @{ arguments = @{ Search = 'my org'; Name = 'a'; Email = 'b'; SharesModules = $true; SharesProviders = $false; IncludeOwners = $true; AllPages = $true }; request = 'GET /admin/organizations?q=my%20org&q[name]=a&q[email]=b&filter[module_producer]=true&filter[provider_producer]=false&include=owners (all pages)' }
    )
    'Update-TfcAdminOrganization' = @(
        @{ arguments = @{ Organization = 'my-org'; AccessBetaTools = $true; GlobalModuleSharing = $false; GlobalProviderSharing = $true; Disabled = $false; PlanTimeout = '2h'; ApplyTimeout = ''; WorkspaceLimit = 0 }; request = 'PATCH /admin/organizations/my-org'; body = '{"data":{"type":"organizations","attributes":{"access-beta-tools":true,"global-module-sharing":false,"global-provider-sharing":true,"is-disabled":false,"plan-timeout":"2h","apply-timeout":null,"workspace-limit":0}}}' }
        @{ arguments = @{ Organization = 'my-org'; WorkspaceLimit = 5 }; request = 'PATCH /admin/organizations/my-org'; body = '{"data":{"type":"organizations","attributes":{"workspace-limit":5}}}' }
    )
    'Remove-TfcAdminOrganization' = @{ arguments = @{ Organization = 'my-org' }; request = 'DELETE /admin/organizations/my-org'; result = $true }
    'Get-TfcAdminRegistryConsumer' = @(
        @{ arguments = @{ Organization = 'my-org'; Type = 'Modules' }; request = 'GET /admin/organizations/my-org/relationships/module-consumers' }
        @{ arguments = @{ Organization = 'my-org'; Type = 'providers'; AllPages = $true }; request = 'GET /admin/organizations/my-org/relationships/provider-consumers (all pages)' }
    )
    'Set-TfcAdminRegistryConsumer' = @{ arguments = @{ Organization = 'my-org'; ModuleConsumers = 'a', 'b'; ProviderConsumers = @() }; request = 'PUT /admin/organizations/my-org/registry-partnerships'; body = '{"data":{"type":"registry-partnerships","attributes":{"module-consumers":["a","b"],"provider-consumers":[]}}}'; result = $true }
    'Get-TfcAdminWorkspace' = @(
        @{ arguments = @{  }; request = 'GET /admin/workspaces' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; Include = 'organization', 'current_run' }; request = 'GET /admin/workspaces/ws-1?include=organization%2Ccurrent_run' }
        @{ arguments = @{ Search = 'net'; RunStatus = 'pending', 'errored'; Sort = '-latest-change-at'; Include = 'organization.owners'; AllPages = $true }; request = 'GET /admin/workspaces?q=net&filter[current_run][status]=pending%2Cerrored&sort=-latest-change-at&include=organization.owners (all pages)' }
    )
    'Remove-TfcAdminWorkspace' = @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'DELETE /admin/workspaces/ws-1'; result = $true }
    'Get-TfcAdminRun' = @(
        @{ arguments = @{  }; request = 'GET /admin/runs' }
        @{ arguments = @{ Search = 'net'; Status = 'pending', 'planning'; From = '2027-01-01T00:00:00Z'; To = '2027-01-02T00:00:00Z'; Include = 'workspace', 'workspace.organization'; AllPages = $true }; request = 'GET /admin/runs?q=net&filter[status]=pending%2Cplanning&filter[from]=2027-01-01T00%3A00%3A00Z&filter[to]=2027-01-02T00%3A00%3A00Z&include=workspace%2Cworkspace.organization (all pages)' }
    )
    'Stop-TfcAdminRun' = @(
        @{ arguments = @{ RunId = 'run-1'; Comment = 'it hangs' }; request = 'POST /admin/runs/run-1/actions/force-cancel'; body = '{"comment":"it hangs"}' }
        @{ arguments = @{ RunId = 'run-1' }; request = 'POST /admin/runs/run-1/actions/force-cancel'; body = '{}' }
    )
    'Get-TfcAdminUserToken' = @(
        @{ arguments = @{  }; request = 'GET /admin/user-tokens' }
        @{ arguments = @{ ExpiryStatus = 'expired', 'no_expiration'; Sort = '-last-used-at'; AllPages = $true }; request = 'GET /admin/user-tokens?filter[expiry_status]=expired%2Cno_expiration&sort=-last-used-at (all pages)' }
    )
    'Remove-TfcAdminUserToken' = @{ arguments = @{ TokenIds = 'at-1', 'at-2' }; request = 'DELETE /admin/user-tokens'; body = '{"data":[{"type":"authentication-tokens","id":"at-1"},{"type":"authentication-tokens","id":"at-2"}]}'; result = $true }
    'Grant-TfcSiteAuditor' = @{ arguments = @{ UserId = 'user-1' }; request = 'POST /admin/users/user-1/actions/grant_site_auditor' }
    'Revoke-TfcSiteAuditor' = @{ arguments = @{ UserId = 'user-1' }; request = 'POST /admin/users/user-1/actions/revoke_site_auditor' }

    # Terraform Enterprise: how long data is kept
    'Remove-TfcBackingData' = @(
        @{ arguments = @{ Type = 'plan'; Id = 'x-1' }; request = 'POST /plans/x-1/actions/soft-delete-backing-data'; result = $true }
        @{ arguments = @{ Type = 'apply'; Id = 'x-1' }; request = 'POST /applies/x-1/actions/soft-delete-backing-data'; result = $true }
        @{ arguments = @{ Type = 'assessment'; Id = 'x-1' }; request = 'POST /assessments/x-1/actions/soft-delete-backing-data'; result = $true }
        @{ arguments = @{ Type = 'configuration-version'; Id = 'x-1' }; request = 'POST /configuration-versions/x-1/actions/soft_delete_backing_data'; result = $true }
        @{ arguments = @{ Type = 'state-version'; Id = 'x-1' }; request = 'POST /state-versions/x-1/actions/soft_delete_backing_data'; result = $true }
        @{ arguments = @{ Type = 'plan'; Id = 'x-1'; Permanent = $true }; request = 'POST /plans/x-1/actions/permanently-delete-backing-data'; result = $true }
        @{ arguments = @{ Type = 'state-version'; Id = 'x-1'; Permanent = $true }; request = 'POST /state-versions/x-1/actions/permanently_delete_backing_data'; result = $true }
    )
    'Restore-TfcBackingData' = @(
        @{ arguments = @{ Type = 'assessment'; Id = 'x-1' }; request = 'POST /assessments/x-1/actions/restore-backing-data'; result = $true }
        @{ arguments = @{ Type = 'configuration-version'; Id = 'x-1' }; request = 'POST /configuration-versions/x-1/actions/restore_backing_data'; result = $true }
    )
    'Get-TfcDataRetentionPolicy' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'GET /workspaces/ws-1/relationships/data-retention-policy' }
        @{ arguments = @{ Organization = 'my-org' }; request = 'GET /organizations/my-org/relationships/data-retention-policy' }
        @{ arguments = @{ SiteWide = $true }; request = 'GET /admin/data-retention-policy-settings' }
    )
    'Set-TfcDataRetentionPolicy' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1'; StateVersionDays = 90; StateVersionsToKeep = 10 }; request = 'POST /workspaces/ws-1/relationships/data-retention-policy'; body = '{"data":{"type":"data-retention-policy-delete-olders","attributes":{"delete-state-versions":true,"state-versions-delete-after-n-days":90,"state-versions-keep-latest-count":10,"delete-configuration-versions":false,"configuration-versions-delete-after-n-days":null,"configuration-versions-keep-latest-count":0,"delete-run-data-and-logs":false,"run-data-and-logs-delete-after-n-days":null,"run-data-keep-latest-count":0}}}' }
        @{ arguments = @{ Organization = 'my-org'; ConfigurationVersionDays = 30; RunsToKeep = 5 }; request = 'POST /organizations/my-org/relationships/data-retention-policy'; body = '{"data":{"type":"data-retention-policy-delete-olders","attributes":{"delete-state-versions":false,"state-versions-delete-after-n-days":null,"state-versions-keep-latest-count":0,"delete-configuration-versions":true,"configuration-versions-delete-after-n-days":30,"configuration-versions-keep-latest-count":0,"delete-run-data-and-logs":true,"run-data-and-logs-delete-after-n-days":null,"run-data-keep-latest-count":5}}}' }
        @{ arguments = @{ SiteWide = $true; ConfigurationVersionsToKeep = 3; RunDataDays = 14 }; request = 'POST /admin/data-retention-policy-settings'; body = '{"data":{"type":"data-retention-policy-delete-olders","attributes":{"delete-state-versions":false,"state-versions-delete-after-n-days":null,"state-versions-keep-latest-count":0,"delete-configuration-versions":true,"configuration-versions-delete-after-n-days":null,"configuration-versions-keep-latest-count":3,"delete-run-data-and-logs":true,"run-data-and-logs-delete-after-n-days":14,"run-data-keep-latest-count":0}}}' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; KeepAll = $true }; request = 'POST /workspaces/ws-1/relationships/data-retention-policy'; body = '{"data":{"type":"data-retention-policy-dont-deletes","attributes":{}}}' }
    )
    'Remove-TfcDataRetentionPolicy' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1' }; request = 'DELETE /workspaces/ws-1/relationships/data-retention-policy'; result = $true }
        @{ arguments = @{ Organization = 'my-org' }; request = 'DELETE /organizations/my-org/relationships/data-retention-policy'; result = $true }
        @{ arguments = @{ SiteWide = $true }; request = 'DELETE /admin/data-retention-policy-settings'; result = $true }
    )

    # Terraform Enterprise: workspace transfers and SCIM
    'New-TfcWorkspaceTransfer' = @(
        @{ arguments = @{ WorkspaceId = 'ws-1'; DestinationOrganizationId = 'org-2'; DestinationProjectId = 'prj-3' }; request = 'POST /workspace-transfers'; body = '{"data":{"type":"workspace-transfers","attributes":{},"relationships":{"source-workspace":{"data":{"type":"workspaces","id":"ws-1"}},"destination-organization":{"data":{"type":"organizations","id":"org-2"}},"destination-project":{"data":{"type":"projects","id":"prj-3"}}}}}' }
        @{ arguments = @{ WorkspaceId = 'ws-1'; DestinationOrganizationId = 'org-2'; DestinationProjectId = 'prj-3'; NamePrefix = 'a-'; NameSuffix = '-b'; HistorySince = '2027-01-01T00:00:00Z'; SkipVariables = $true; SkipPolicySets = $true; CleanupOnFailure = $true; AutoApprove = $true }; request = 'POST /workspace-transfers'; body = '{"data":{"type":"workspace-transfers","attributes":{"workspace-prefix":"a-","workspace-suffix":"-b","history-cutoff":"2027-01-01T00:00:00Z","variable-mode":"skip","policy-set-mode":"skip","cleanup-on-failure":true,"approval-mode":"auto"},"relationships":{"source-workspace":{"data":{"type":"workspaces","id":"ws-1"}},"destination-organization":{"data":{"type":"organizations","id":"org-2"}},"destination-project":{"data":{"type":"projects","id":"prj-3"}}}}}' }
    )
    'Get-TfcWorkspaceTransfer' = @(
        @{ arguments = @{  }; request = 'GET /workspace-transfers' }
        @{ arguments = @{ IncludeEvents = $true; AllPages = $true }; request = 'GET /workspace-transfers?include=events (all pages)' }
        @{ arguments = @{ TransferId = 'wt-1' }; request = 'GET /workspace-transfers/wt-1' }
        @{ arguments = @{ TransferId = 'wt-1'; IncludeEvents = $true }; request = 'GET /workspace-transfers/wt-1?include=events' }
    )
    'Resume-TfcWorkspaceTransfer' = @{ arguments = @{ TransferId = 'wt-1' }; request = 'POST /workspace-transfers/wt-1/actions/resume'; result = $true }
    'Stop-TfcWorkspaceTransfer' = @{ arguments = @{ TransferId = 'wt-1' }; request = 'POST /workspace-transfers/wt-1/actions/cancel'; result = $true }
    'Get-TfcAdminSCIMSettings' = @{ arguments = @{  }; request = 'GET /admin/scim-settings' }
    'Enable-TfcAdminSCIM' = @{ arguments = @{  }; request = 'PATCH /admin/scim-settings'; body = '{"data":{"type":"scim-settings","attributes":{"enabled":true}}}' }
    'Disable-TfcAdminSCIM' = @{ arguments = @{  }; request = 'DELETE /admin/scim-settings' }
    'Update-TfcAdminSCIMSettings' = @(
        @{ arguments = @{ Paused = $false; SiteAdminGroupId = 'g-1'; SiteAuditorGroupId = 'g-2' }; request = 'PATCH /admin/scim-settings'; body = '{"data":{"type":"scim-settings","attributes":{"paused":false,"site-admin-group-scim-id":"g-1","site-auditor-group-scim-id":"g-2"}}}' }
        @{ arguments = @{ SiteAdminGroupId = ''; SiteAuditorGroupId = '' }; request = 'PATCH /admin/scim-settings'; body = '{"data":{"type":"scim-settings","attributes":{"site-admin-group-scim-id":null,"site-auditor-group-scim-id":null}}}' }
    )
    'Get-TfcAdminSCIMGroup' = @(
        @{ arguments = @{  }; request = 'GET /admin/scim-groups' }
        @{ arguments = @{ Search = 'a b'; AllPages = $true }; request = 'GET /admin/scim-groups?q=a%20b (all pages)' }
    )
    'Get-TfcAdminSCIMToken' = @(
        @{ arguments = @{  }; request = 'GET /admin/scim-tokens' }
        @{ arguments = @{ TokenId = 'at-1' }; request = 'GET /admin/scim-tokens/at-1' }
    )
    'New-TfcAdminSCIMToken' = @(
        @{ arguments = @{  }; request = 'POST /admin/scim-tokens'; body = '{"data":{"type":"authentication-tokens","attributes":{}}}' }
        @{ arguments = @{ Description = 'Entra ID'; ExpiresAt = '2027-03-01T00:00:00Z' }; request = 'POST /admin/scim-tokens'; body = '{"data":{"type":"authentication-tokens","attributes":{"description":"Entra ID","expired-at":"2027-03-01T00:00:00Z"}}}' }
    )
    'Remove-TfcAdminSCIMToken' = @{ arguments = @{ TokenId = 'at-1' }; request = 'DELETE /admin/scim-tokens/at-1'; result = $true }
    'Get-TfcAdminTeamSCIMGroup' = @{ arguments = @{ TeamId = 'team-1' }; request = 'GET /admin/teams/team-1/scim-group-mapping' }
    'Add-TfcAdminTeamSCIMGroup' = @{ arguments = @{ TeamId = 'team-1'; SCIMGroupId = 'g-1' }; request = 'POST /admin/teams/team-1/scim-group-mapping'; body = '{"data":{"type":"scim-group-mapping","attributes":{"scim-group-id":"g-1"}}}'; result = $true }
    'Update-TfcAdminTeamSCIMGroup' = @(
        @{ arguments = @{ TeamId = 'team-1'; Paused = $true }; request = 'PATCH /admin/teams/team-1/scim-group-mapping'; body = '{"data":{"type":"scim-group-mapping","attributes":{"scim-sync-paused":true}}}'; result = $true }
        @{ arguments = @{ TeamId = 'team-1'; Paused = $false }; request = 'PATCH /admin/teams/team-1/scim-group-mapping'; body = '{"data":{"type":"scim-group-mapping","attributes":{"scim-sync-paused":false}}}'; result = $true }
    )
    'Remove-TfcAdminTeamSCIMGroup' = @{ arguments = @{ TeamId = 'team-1' }; request = 'DELETE /admin/teams/team-1/scim-group-mapping'; result = $true }

    # Terraform Enterprise: settings
    'Get-TfcAdminSettings' = @(
        @{ arguments = @{ Type = 'Cost-Estimation' }; request = 'GET /admin/cost-estimation-settings' }
        @{ arguments = @{ Type = 'saml' }; request = 'GET /admin/saml-settings' }
    )
    'Update-TfcAdminGeneralSettings' = @{ arguments = @{ RequireTwoFactorForAdmins = $true; LimitUserOrganizationCreation = $false; EnablePublicRegistration = $false; ApiRateLimitingEnabled = $true; ApiRateLimit = 50; PlanTimeout = '1h'; ApplyTimeout = '24h'; DefaultRemoteStateAccess = $false; SendPassingStatusesForUntriggeredSpeculativePlans = $true; AllowSpeculativePlansOnPullRequestsFromForks = $false; LimitOrganizationsPerUser = $true; DefaultOrganizationsPerUserCeiling = 3; LimitWorkspacesPerOrganization = $true; DefaultWorkspacesPerOrganizationCeiling = 100; AgentsEnabled = $true; AgentPollingRetryAfter = 20; AutomaticAssessmentInterval = 24; MaximumConcurrentAssessments = 5; StacksEnabled = $true }; request = 'PATCH /admin/general-settings'; body = '{"data":{"type":"general-settings","attributes":{"require-two-factor-for-admins":true,"limit-user-organization-creation":false,"enable-public-registration":false,"api-rate-limiting-enabled":true,"api-rate-limit":50,"plan-timeout":"1h","apply-timeout":"24h","default-remote-state-access":false,"send-passing-statuses-for-untriggered-speculative-plans":true,"allow-speculative-plans-on-pull-requests-from-forks":false,"limit-organizations-per-user":true,"default-organizations-per-user-ceiling":3,"limit-workspaces-per-organization":true,"default-workspaces-per-organization-ceiling":100,"agents-enabled":true,"agent-polling-retry-after":20,"automatic-assessment-interval":24,"maximum-concurrent-assessments":5,"stacks-enabled":true}}}' }
    'Update-TfcAdminCostEstimationSettings' = @{ arguments = @{ Enabled = $true; AwsAccessKeyId = 'a'; AwsSecretKey = 's1'; GcpCredentials = 's2'; AzureClientId = 'c'; AzureClientSecret = 's3'; AzureSubscriptionId = 'd'; AzureTenantId = 'e' }; request = 'PATCH /admin/cost-estimation-settings'; body = '{"data":{"type":"cost-estimation-settings","attributes":{"enabled":true,"aws-access-key-id":"a","aws-secret-key":"s1","gcp-credentials":"s2","azure-client-id":"c","azure-client-secret":"s3","azure-subscription-id":"d","azure-tenant-id":"e"}}}' }
    'Update-TfcAdminSAMLSettings' = @{ arguments = @{ Enabled = $true; ShowDebugDialog = $false; ProviderType = 'entra'; SsoEndpointUrl = 'https://a'; SloEndpointUrl = 'https://b'; AttrUsername = 'c'; AttrGroups = 'd'; TeamManagementEnabled = $true; AttrSiteAdmin = 'e'; SiteAdminRole = 'f'; AttrSiteAuditor = 'g'; SiteAuditorRole = 'h'; SsoApiTokenSessionTimeout = 60; AuthnRequestsSigned = $true; WantAssertionsSigned = $false; Certificate = 'i'; PrivateKey = 'j'; SignatureSigningMethod = 'SHA256'; SignatureDigestMethod = 'SHA256'; MaxMessageSizeInBytes = 9 }; request = 'PATCH /admin/saml-settings'; body = '{"data":{"type":"saml-settings","attributes":{"enabled":true,"debug":false,"provider-type":"entra","sso-endpoint-url":"https://a","slo-endpoint-url":"https://b","attr-username":"c","attr-groups":"d","team-management-enabled":true,"attr-site-admin":"e","site-admin-role":"f","attr-site-auditor":"g","site-auditor-role":"h","sso-api-token-session-timeout":60,"authn-requests-signed":true,"want-assertions-signed":false,"certificate":"i","private-key":"j","signature-signing-method":"SHA256","signature-digest-method":"SHA256","max-message-size-in-bytes":9}}}' }
    'Update-TfcAdminSMTPSettings' = @{ arguments = @{ Enabled = $true; Server = 'mail'; Port = 587; Sender = 'a@b'; Auth = 'login'; Username = 'c'; Password = 'd'; TestEmailAddress = 'e@f' }; request = 'PATCH /admin/smtp-settings'; body = '{"data":{"type":"smtp-settings","attributes":{"enabled":true,"host":"mail","port":587,"sender":"a@b","auth":"login","username":"c","password":"d","test-email-address":"e@f"}}}' }
    'Update-TfcAdminTwilioSettings' = @{ arguments = @{ Enabled = $true; AccountSid = 'a'; AuthToken = 'b'; FromNumber = 'c' }; request = 'PATCH /admin/twilio-settings'; body = '{"data":{"type":"twilio-settings","attributes":{"enabled":true,"account-sid":"a","auth-token":"b","from-number":"c"}}}' }
    'Send-TfcAdminTwilioTest' = @{ arguments = @{ PhoneNumber = '555' }; request = 'POST /admin/twilio-settings/verify'; body = '{"data":{"attributes":{"test-number":"555"}}}'; result = $true }
    'Update-TfcAdminCustomizationSettings' = @(
        @{ arguments = @{ SupportEmailAddress = 'a@b'; LoginHelp = 'c'; Footer = 'd'; ErrorText = 'e'; NewUserText = 'f'; InternalSupportUrl = 'https://g'; InternalDocumentationUrl = 'https://h'; InternalTutorialsUrl = 'https://i' }; request = 'PATCH /admin/customization-settings'; body = '{"data":{"type":"customization-settings","attributes":{"support-email-address":"a@b","login-help":"c","footer":"d","error":"e","new-user":"f","internal-support-url":"https://g","internal-documentation-url":"https://h","internal-tutorials-url":"https://i"}}}' }
        @{ arguments = @{ LoginHelp = ''; AvatarSources = @{ source = 'gravatar'; enabled = $false } }; request = 'PATCH /admin/customization-settings'; body = '{"data":{"type":"customization-settings","attributes":{"login-help":"","avatar-sources":[{"source":"gravatar","enabled":false}]}}}' }
    )
    'Get-TfcAdminSAMLCertificate' = @(
        @{ arguments = @{  }; request = 'GET /admin/saml-settings/idp-certificates' }
        @{ arguments = @{ CertificateId = 'idpc-1' }; request = 'GET /admin/saml-settings/idp-certificates/idpc-1' }
    )
    'New-TfcAdminSAMLCertificate' = @{ arguments = @{ Name = 'a'; Certificate = 'pem' }; request = 'POST /admin/saml-settings/idp-certificates'; body = '{"data":{"type":"saml-idp-certificates","attributes":{"display-name":"a","cert":"pem"}}}' }
    'Update-TfcAdminSAMLCertificate' = @(
        @{ arguments = @{ CertificateId = 'idpc-1'; Name = 'a' }; request = 'PATCH /admin/saml-settings/idp-certificates/idpc-1'; body = '{"data":{"type":"saml-idp-certificates","attributes":{"display-name":"a"}}}' }
        @{ arguments = @{ CertificateId = 'idpc-1'; Certificate = 'pem' }; request = 'PATCH /admin/saml-settings/idp-certificates/idpc-1'; body = '{"data":{"type":"saml-idp-certificates","attributes":{"cert":"pem"}}}' }
    )
    'Remove-TfcAdminSAMLCertificate' = @{ arguments = @{ CertificateId = 'idpc-1' }; request = 'DELETE /admin/saml-settings/idp-certificates/idpc-1'; result = $true }
    'Test-TfcAdminSAMLCertificate' = @{ arguments = @{ Certificate = 'pem' }; request = 'POST /admin/saml-settings/actions/cert-validation'; body = '{"data":{"type":"saml-cert-validations","attributes":{"cert":"pem"}}}' }
    'Get-TfcAdminBanner' = @(
        @{ arguments = @{  }; request = 'GET /admin/banners' }
        @{ arguments = @{ Active = $true }; request = 'GET /banners' }
    )
    'New-TfcAdminBanner' = @(
        @{ arguments = @{ Title = 'a'; Body = 'b' }; request = 'POST /admin/banners'; body = '{"data":{"type":"admin-banners","attributes":{"title":"a","body":"b","style":"info","audience":"all_users"}}}' }
        @{ arguments = @{ Title = 'a'; Body = 'b'; Style = 'critical'; SignedInOnly = $true; PublishAt = '2027-02-06T08:00:00Z'; ExpireAt = '2027-02-06T12:00:00Z' }; request = 'POST /admin/banners'; body = '{"data":{"type":"admin-banners","attributes":{"title":"a","body":"b","style":"critical","audience":"authenticated_only","scheduled-publish-at":"2027-02-06T08:00:00Z","scheduled-expire-at":"2027-02-06T12:00:00Z","timezone":"UTC"}}}' }
    )
    'Update-TfcAdminBanner' = @(
        @{ arguments = @{ BannerId = 'ab-1'; Title = 'a'; Body = 'b'; Style = 'warning'; SignedInOnly = $false; PublishAt = '2027-02-06T08:00:00Z'; ExpireAt = '2027-02-06T12:00:00Z' }; request = 'PATCH /admin/banners/ab-1'; body = '{"data":{"type":"admin-banners","attributes":{"title":"a","body":"b","style":"warning","audience":"all_users","scheduled-publish-at":"2027-02-06T08:00:00Z","scheduled-expire-at":"2027-02-06T12:00:00Z","timezone":"UTC"}}}' }
        @{ arguments = @{ BannerId = 'ab-1'; SignedInOnly = $true; RemoveSchedule = $true }; request = 'PATCH /admin/banners/ab-1'; body = '{"data":{"type":"admin-banners","attributes":{"audience":"authenticated_only","scheduled-publish-at":null,"scheduled-expire-at":null,"timezone":null}}}' }
    )
    'Remove-TfcAdminBanner' = @{ arguments = @{ BannerId = 'ab-1' }; request = 'DELETE /admin/banners/ab-1'; result = $true }
    'Reset-TfcAdminOIDCKey' = @{ arguments = @{  }; request = 'POST /admin/oidc-settings/actions/rotate-key'; result = $true }
    'Clear-TfcAdminOldOIDCKey' = @{ arguments = @{  }; request = 'POST /admin/oidc-settings/actions/trim-key'; result = $true }

    # Terraform Enterprise: system API
    'Test-TfcSystemConnection' = @{ arguments = @{  }; request = 'GET system /ping'; result = $true }
    'Get-TfcSystemNode' = @{ arguments = @{  }; request = 'GET system /nodes' }
    'Get-TfcSystemReadiness' = @(
        @{ arguments = @{  }; request = 'GET system /health/readiness (without token)' }
        @{ arguments = @{ TimeoutSeconds = 5 }; request = 'GET system /health/readiness?timeout=5 (without token)' }
        @{ arguments = @{ AllNodes = $true; TimeoutSeconds = 5 }; request = 'GET system /nodes/readiness?timeout=5' }
    )
    'Get-TfcSystemDiagnostics' = @(
        @{ arguments = @{  }; request = 'GET system /diagnostics' }
        @{ arguments = @{ Check = 'redis', 'database.version'; Node = 'a', 'b c'; TimeoutSeconds = 60 }; request = 'GET system /diagnostics?timeout=60&check=redis%2Cdatabase.version&nodes=a&nodes=b%20c' }
    )
    'Get-TfcSystemDrainStatus' = @(
        @{ arguments = @{  }; request = 'GET system /nodes/drain-status' }
        @{ arguments = @{ Node = 'a', 'b c' }; request = 'GET system /nodes/drain-status?filter[nodes]=a&filter[nodes]=b%20c' }
        @{ arguments = @{ Local = $true }; request = 'GET system /nodes/self/drain-status' }
    )
    'Get-TfcSystemSupportBundle' = @(
        @{ arguments = @{  }; request = 'GET system /support/bundle-requests' }
        @{ arguments = @{ BundleId = '2027-01-31T09:21:06Z' }; request = 'GET system /support/bundle-requests/2027-01-31T09:21:06Z' }
        @{ arguments = @{ Node = 'a' }; request = 'GET system /support/bundle-requests?filter[nodes]=a' }
        @{ arguments = @{ Status = 'finished'; Node = 'a', 'b c'; CreatedAfter = '2027-01-01T00:00:00Z'; CreatedBefore = '2027-02-01T00:00:00Z'; PageNumber = 2; PageSize = 50 }; request = 'GET system /support/bundle-requests?filter[status]=finished&filter[created_after]=2027-01-01T00%3A00%3A00Z&filter[created_before]=2027-02-01T00%3A00%3A00Z&page[number]=2&page[size]=50&filter[nodes]=a&filter[nodes]=b%20c' }
    )
    'New-TfcSystemSupportBundle' = @(
        @{ arguments = @{  }; request = 'POST system /support/bundle-requests'; body = '{}' }
        @{ arguments = @{ Node = 'a' }; request = 'POST system /support/bundle-requests'; body = '{"nodes":["a"]}' }
    )
    'Save-TfcSystemSupportBundle' = @(
        @{ arguments = @{ BundleId = '2027-01-31T09:21:06Z'; OutputPath = 'x.tar.gz' }; request = 'GET system /support/bundle-requests/2027-01-31T09:21:06Z/download to x.tar.gz'; result = $true }
        @{ arguments = @{ BundleId = '2027-01-31T09:21:06Z'; OutputPath = 'x.tar.gz'; Node = 'a', 'b c' }; request = 'GET system /support/bundle-requests/2027-01-31T09:21:06Z/download?nodes=a&nodes=b%20c to x.tar.gz'; result = $true }
    )
    'Remove-TfcSystemSupportBundle' = @{ arguments = @{ BundleId = '2027-01-31T09:21:06Z' }; request = 'DELETE system /support/bundle-requests/2027-01-31T09:21:06Z'; result = $true }
    'Get-TfcSystemUsage' = @{ arguments = @{  }; request = 'GET system /usage/bundle' }

    # SCIM: what an identity provider has sent
    'Get-TfcSCIMUser' = @(
        @{ arguments = @{  }; request = 'GET scim /Users' }
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1'; AllPages = $true }; request = 'GET scim scimconf-1 /Users (all pages)' }
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1'; UserId = 'u-1' }; request = 'GET scim scimconf-1 /Users/u-1' }
        @{ arguments = @{ UserName = 'a "b"@example.com' }; request = 'GET scim /Users?filter=userName%20eq%20%22a%20%5C%22b%5C%22%40example.com%22' }
        @{ arguments = @{ ExternalId = 'e-1' }; request = 'GET scim /Users?filter=externalId%20eq%20%22e-1%22' }
    )
    'Get-TfcSCIMGroup' = @(
        @{ arguments = @{  }; request = 'GET scim /Groups' }
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1'; WithoutMembers = $true; AllPages = $true }; request = 'GET scim scimconf-1 /Groups?excludedAttributes=members (all pages)' }
        @{ arguments = @{ SCIMConfigurationId = 'scimconf-1'; GroupId = 'g-1'; WithoutMembers = $true }; request = 'GET scim scimconf-1 /Groups/g-1?excludedAttributes=members' }
        @{ arguments = @{ Name = 'My Team' }; request = 'GET scim /Groups?filter=displayName%20eq%20%22My%20Team%22' }
        @{ arguments = @{ ExternalId = 'e-1'; WithoutMembers = $true }; request = 'GET scim /Groups?filter=externalId%20eq%20%22e-1%22&excludedAttributes=members' }
    )
}
