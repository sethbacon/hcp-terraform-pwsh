# What ApiContract.Tests.ps1 needs to know and cannot read from api-spec.json.
@{
    # Endpoints that exist but that HashiCorp's specification lacks, with the source: a page of the HCP Terraform
    # API documentation, a page of the Terraform Enterprise one, or HashiCorp's Go client. Do not add one because
    # the service answers 401 to a made-up token: it takes /registry-modules/search for a module called 'search'.
    NotInSpec = @{
        'GET /admin/users'                                                                                = 'enterprise: admin/users'
        'POST /admin/users/actions/unimpersonate'                                                         = 'enterprise: admin/users'
        'DELETE /admin/users/{}'                                                                          = 'go-tfe'
        'POST /admin/users/{}/actions/disable_two_factor'                                                 = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/grant_admin'                                                        = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/impersonate'                                                        = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/revoke_admin'                                                       = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/suspend'                                                            = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/unsuspend'                                                          = 'enterprise: admin/users'
        'GET /api/meta/ip-ranges'                                                                         = 'ip-ranges'
        'GET /api/registry/{}/v2/gpg-keys'                                                                = 'private-registry/providers/gpg-keys'
        'POST /api/registry/{}/v2/gpg-keys'                                                               = 'private-registry/providers/gpg-keys'
        'DELETE /api/registry/{}/v2/gpg-keys/{}/{}'                                                       = 'private-registry/providers/gpg-keys'
        'GET /api/registry/{}/v2/gpg-keys/{}/{}'                                                          = 'private-registry/providers/gpg-keys'
        'PATCH /api/registry/{}/v2/gpg-keys/{}/{}'                                                        = 'private-registry/providers/gpg-keys'
        'GET /member-roles/{}/{}'                                                                         = 'group-member-roles'
        'DELETE /no-code-modules/{}'                                                                      = 'go-tfe'
        'GET /no-code-modules/{}'                                                                         = 'no-code-provisioning'
        'PATCH /no-code-modules/{}'                                                                       = 'no-code-provisioning'
        'POST /no-code-modules/{}/workspaces'                                                             = 'no-code-provisioning'
        'POST /no-code-modules/{}/workspaces/{}/upgrade'                                                  = 'no-code-provisioning'
        'GET /no-code-modules/{}/workspaces/{}/upgrade/{}'                                                = 'no-code-provisioning'
        'POST /no-code-modules/{}/workspaces/{}/upgrade/{}'                                               = 'no-code-provisioning'
        'GET /organizations/{}/entitlement-set'                                                           = 'organizations'
        'GET /organizations/{}/explorer'                                                                  = 'explorer'
        'POST /organizations/{}/explorer/bulk-actions'                                                    = 'change-requests'
        'GET /organizations/{}/invoices'                                                                  = 'invoices'
        'GET /organizations/{}/invoices/next'                                                             = 'invoices'
        'POST /organizations/{}/no-code-modules'                                                          = 'no-code-provisioning'
        'GET /organizations/{}/registry-modules'                                                          = 'private-registry/modules/index'
        'POST /organizations/{}/registry-modules/vcs'                                                     = 'private-registry/modules/index'
        'DELETE /organizations/{}/registry-modules/{}/{}/{}/{}'                                           = 'private-registry/modules/index'
        'GET /organizations/{}/registry-modules/{}/{}/{}/{}/versions'                                     = 'private-registry/modules/index'
        'POST /organizations/{}/registry-modules/{}/{}/{}/{}/versions'                                    = 'private-registry/modules/index'
        'DELETE /organizations/{}/registry-modules/{}/{}/{}/{}/{}'                                        = 'private-registry/modules/index'
        'GET /organizations/{}/registry-providers'                                                        = 'private-registry/providers/index'
        'POST /organizations/{}/registry-providers'                                                       = 'private-registry/providers/index'
        'DELETE /organizations/{}/registry-providers/{}/{}/{}'                                            = 'private-registry/providers/index'
        'GET /organizations/{}/registry-providers/{}/{}/{}'                                               = 'private-registry/providers/index'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions'                                      = 'private-registry/providers/index'
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions'                                     = 'private-registry/providers/versions-platforms'
        'DELETE /organizations/{}/registry-providers/{}/{}/{}/versions/{}'                                = 'private-registry/providers/versions-platforms'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions/{}'                                   = 'private-registry/providers/versions-platforms'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms'                         = 'private-registry/providers/versions-platforms'
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms'                        = 'private-registry/providers/versions-platforms'
        'DELETE /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms/{}/{}'                = 'private-registry/providers/versions-platforms'
        'GET /organizations/{}/reserved-tag-keys'                                                         = 'reserved-tag-keys'
        'POST /organizations/{}/reserved-tag-keys'                                                        = 'reserved-tag-keys'
        'GET /organizations/{}/subscription'                                                              = 'subscriptions'
        'DELETE /organizations/{}/tags'                                                                   = 'organization-tags'
        'GET /organizations/{}/tags'                                                                      = 'organization-tags'
        'GET /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs'                         = 'private-registry/modules/tests'
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs'                        = 'private-registry/modules/tests'
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs/configuration-versions' = 'private-registry/modules/tests'
        'GET /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs/{}'                      = 'private-registry/modules/tests'
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs/{}/cancel'              = 'private-registry/modules/tests'
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs/{}/force-cancel'        = 'private-registry/modules/tests'
        'GET /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars'                              = 'private-registry/modules/tests'
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars'                             = 'private-registry/modules/tests'
        'DELETE /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars/{}'                        = 'private-registry/modules/tests'
        'PATCH /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars/{}'                         = 'private-registry/modules/tests'
        'GET /projects/{}/tag-bindings'                                                                   = 'go-tfe'
        'PATCH /projects/{}/tag-bindings'                                                                 = 'go-tfe'
        'DELETE /reserved-tag-keys/{}'                                                                    = 'go-tfe'
        'PATCH /reserved-tag-keys/{}'                                                                     = 'go-tfe'
        'GET /runs/{}/run-events'                                                                         = 'go-tfe'
        'GET /stack-configurations/{}/source-bundle'                                                      = 'stacks/configurations'
        'POST /tags/{}/relationships/workspaces'                                                          = 'organization-tags'
    }

    # Query parameters that only the documentation has.
    Query = @{
        'GET /hyok-configurations/{}/hyok-customer-key-versions' = 'refresh'
        'GET /organizations/{}/cidr-range-lists' = 'q'
    }

    # Bodies that the specification lacks or describes incompletely.
    Bodies = @{
        # From the pages that NotInSpec names.
        'POST /api/registry/{}/v2/gpg-keys' = @{ keys = @('data'); data = 'object'; attributes = @('ascii-armor', 'namespace') }
        'PATCH /api/registry/{}/v2/gpg-keys/{}/{}' = @{ keys = @('data'); data = 'object'; attributes = @('namespace') }
        'PATCH /no-code-modules/{}' = @{ keys = @('data'); data = 'object'; attributes = @('enabled', 'version-pin'); relationships = @('registry-module', 'variable-options') }
        'POST /no-code-modules/{}/workspaces' = @{ keys = @('data'); data = 'object'; attributes = @('agent-pool-id', 'auto_apply', 'description', 'execution-mode', 'message', 'name', 'source-name', 'source-url', 'terraform-version'); relationships = @('project', 'vars') }
        'POST /organizations/{}/explorer/bulk-actions' = @{ keys = @('data'); data = 'object'; attributes = @('action_inputs', 'action_type', 'query', 'target_ids') }
        'POST /organizations/{}/no-code-modules' = @{ keys = @('data'); data = 'object'; attributes = @('enabled', 'version-pin'); relationships = @('registry-module', 'variable-options') }
        'POST /organizations/{}/registry-modules/vcs' = @{ keys = @('data'); data = 'object'; attributes = @('initial-version', 'no-code', 'test-config', 'vcs-repo') }
        'POST /organizations/{}/registry-modules/{}/{}/{}/{}/versions' = @{ keys = @('data'); data = 'object'; attributes = @('commit-sha', 'version') }
        'POST /organizations/{}/registry-providers' = @{ keys = @('data'); data = 'object'; attributes = @('name', 'namespace', 'registry-name') }
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions' = @{ keys = @('data'); data = 'object'; attributes = @('key-id', 'protocols', 'version') }
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms' = @{ keys = @('data'); data = 'object'; attributes = @('arch', 'filename', 'os', 'shasum') }
        'POST /organizations/{}/reserved-tag-keys' = @{ keys = @('data'); data = 'object'; attributes = @('disable-overrides', 'key') }
        'DELETE /organizations/{}/tags' = @{ keys = @('data'); data = 'array' }
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs' = @{ keys = @('data'); data = 'object'; attributes = @('filters', 'test-directory', 'variables', 'verbose'); relationships = @('configuration-version') }
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars' = @{ keys = @('data'); data = 'object'; attributes = @('category', 'description', 'hcl', 'key', 'sensitive', 'value') }
        'PATCH /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars/{}' = @{ keys = @('data'); data = 'object'; attributes = @('category', 'description', 'hcl', 'key', 'sensitive', 'value') }
        'PATCH /projects/{}/tag-bindings' = @{ keys = @('data'); data = 'array'; attributes = @('key', 'value') }
        'PATCH /reserved-tag-keys/{}' = @{ keys = @('data'); data = 'object'; attributes = @('disable-overrides', 'key') }
        'POST /tags/{}/relationships/workspaces' = @{ keys = @('data'); data = 'array' }

        # The documentation and go-tfe send the ID of the key as the attribute 'id' of a workspace.
        'PATCH /workspaces/{}/relationships/ssh-key' = @{ keys = @('data'); data = 'object'; attributes = @('id') }
    }

    # Functions that cannot work, with the request they send. Nothing may be added here: a function
    # that is fixed or removed must leave the list, and a new function must send a valid request.
    Unresolved = @{
        # Another endpoint has this, and the function needs more than another path to use it.
        'Get-TfcAuditTrailToken' = 'GET /organizations/{}/audit-trail-tokens' # /organizations/{}/authentication-token?token=audit-trails
        'New-TfcAuditTrailToken' = 'POST /organizations/{}/audit-trail-tokens'
        'Remove-TfcAuditTrailToken' = 'DELETE /audit-trail-tokens/{}'
        'Get-TfcPolicyEvaluation' = 'GET /runs/{}/policy-evaluations' # the task stages of the run
        'Get-TfcRunTaskResult' = 'GET /runs/{}/task-results' # the task stages of the run
        'Get-TfcWorkspaceReadme' = 'GET /workspaces/{}/readme' # /workspaces/{}?include=readme
        'Get-TfcTeamMemberDetails' = 'GET /teams/{}/relationships/organization-memberships/{}' # /organization-memberships/{}
        'Get-TfcOAuthClientOrganization' = 'GET /oauth-clients/{}/organization' # /oauth-clients/{}
        'Get-TfcInvoiceDetails' = 'GET /organizations/{}/invoices/{}' # /organizations/{}/invoices
        'Get-TfcOrganizationTag' = 'GET /organizations/{}/tags/{}' # /organizations/{}/tags
        'Update-TfcNoCodeModuleVariableOptions' = 'POST /no-code-modules/{}/actions/upgrade-variable-options' # PATCH /no-code-modules/{}
        'Get-TfcRegistryModuleVersionDetails' = 'GET /organizations/{}/registry-modules/{}/{}/{}/{}/{}' # /api/registry/v1/modules/{}/{}/{}/{}
        'Get-TfcRegistryModuleDependencies' = 'GET /organizations/{}/registry-modules/{}/{}/{}/{}/{}/dependencies' # /api/registry/v1/modules/{}/{}/{}/{}
        'Get-TfcRegistryModuleDownloadUrl' = 'GET /organizations/{}/registry-modules/{}/{}/{}/{}/{}/download' # /api/registry/v1/modules/{}/{}/{}/{}/download
        'Publish-TfcRegistryModuleVersion' = 'GET /organizations/{}/registry-modules/{}/{}/{}/{}/{}/upload' # the upload link of the new version
        'Publish-TfcProviderVersion' = 'GET /organizations/{}/registry-providers/{}/{}/{}/{}/platforms/{}/{}/upload' # the upload link of the new platform
        'Get-TfcStackDeploymentDetails' = 'GET /stack-deployments/{}' # /stack-deployment-runs/{}
        'Get-TfcStackDeploymentLog' = 'GET /stack-deployments/{}' # /stack-deployment-steps/{}
        'Get-TfcStackOutput' = 'GET /stacks/{}/outputs' # /stack-states/{}
        'Get-TfcStackResource' = 'GET /stacks/{}/resources' # /stack-states/{}
        'Get-TfcTwoFactorSettings' = 'GET /organizations/{}/two-factor' # collaborator-auth-policy of /organizations/{}
        'Update-TfcTwoFactorSettings' = 'PATCH /organizations/{}/two-factor'
        'Get-TfcAdminSettings' = 'GET /admin/settings' # /admin/general-settings, only in Terraform Enterprise
        'Update-TfcAdminSettings' = 'PATCH /admin/settings'
        'Get-TfcSAMLSettings' = 'GET /organizations/{}/saml-settings' # /admin/saml-settings, only in Terraform Enterprise
        'Update-TfcSAMLSettings' = 'PATCH /organizations/{}/saml-settings'
        'Revoke-TfcSAMLSettings' = 'POST /organizations/{}/saml-settings/actions/revoke'

        # The API has nothing like this.
        'Approve-TfcChangeRequest' = 'POST /change-requests/{}/actions/approve'
        'Deny-TfcChangeRequest' = 'POST /change-requests/{}/actions/reject'
        'Stop-TfcChangeRequest' = 'POST /change-requests/{}/actions/cancel'
        'Update-TfcChangeRequest' = 'PATCH /change-requests/{}'
        'Get-TfcChangeRequestComment' = 'GET /change-requests/{}/comments'
        'Get-TfcFeatureSetDetails' = 'GET /feature-sets/{}'
        'Get-TfcVCSEventDetails' = 'GET /vcs-events/{}'
        'Get-TfcWorkspaceResourceDetails' = 'GET /workspace-resources/{}'
        'Get-TfcRegistryModuleStats' = 'GET /organizations/{}/registry-modules/{}/{}/{}/{}/stats'
        'Get-TfcRegistrySettings' = 'GET /organizations/{}/registry-settings'
        'Update-TfcRegistrySettings' = 'PATCH /organizations/{}/registry-settings'
        'Get-TfcRegistryWebhook' = 'GET /organizations/{}/registry-webhooks'
        'New-TfcRegistryWebhook' = 'POST /organizations/{}/registry-webhooks'
        'Update-TfcRegistryWebhook' = 'PATCH /registry-webhooks/{}'
        'Remove-TfcRegistryWebhook' = 'DELETE /registry-webhooks/{}'
        'Lock-TfcStateVersion' = 'PATCH /state-versions/{}'
        'Unlock-TfcStateVersion' = 'PATCH /state-versions/{}'
        'New-TfcOrganizationTag' = 'POST /organizations/{}/tags'
        'New-TfcStackDeployment' = 'POST /stack-deployments'
        'Stop-TfcStackDeployment' = 'POST /stack-deployments/{}/actions/cancel'
        'Test-TfcStack' = 'POST /stacks/{}/actions/validate'
        'Update-TfcStackConfiguration' = 'PATCH /stacks/{}/configuration'
        'Update-TfcOrganizationEntitlement' = 'PATCH /organizations/{}: ''entitlements'' is not one of the attributes'
    }

    # Functions that only check their input.
    NoRequest = @('Test-TfcWorkspaceId')
}
