# What ApiContract.Tests.ps1 needs to know and cannot read from api-spec.json.
@{
    # Endpoints that exist but that HashiCorp's specification lacks, with the source: a page of the HCP Terraform
    # API documentation, a page of the Terraform Enterprise one or of the registry (terraform/registry/api-docs),
    # HashiCorp's Go client, or a link in an answer. Do not add one because the service answers 401 to a made-up
    # token: it takes /registry-modules/search for a module called 'search'.
    NotInSpec = @{
        'GET /admin/opa-versions'                                                                           = 'enterprise: admin/opa-versions'
        'POST /admin/opa-versions'                                                                          = 'enterprise: admin/opa-versions'
        'DELETE /admin/opa-versions/{}'                                                                     = 'enterprise: admin/opa-versions'
        'GET /admin/opa-versions/{}'                                                                        = 'enterprise: admin/opa-versions'
        'PATCH /admin/opa-versions/{}'                                                                      = 'enterprise: admin/opa-versions'
        'GET /admin/sentinel-versions'                                                                      = 'enterprise: admin/sentinel-versions'
        'POST /admin/sentinel-versions'                                                                     = 'enterprise: admin/sentinel-versions'
        'DELETE /admin/sentinel-versions/{}'                                                                = 'enterprise: admin/sentinel-versions'
        'GET /admin/sentinel-versions/{}'                                                                   = 'enterprise: admin/sentinel-versions'
        'PATCH /admin/sentinel-versions/{}'                                                                 = 'enterprise: admin/sentinel-versions'
        'GET /admin/terraform-versions'                                                                     = 'enterprise: admin/terraform-versions'
        'POST /admin/terraform-versions'                                                                    = 'enterprise: admin/terraform-versions'
        'DELETE /admin/terraform-versions/{}'                                                               = 'enterprise: admin/terraform-versions'
        'GET /admin/terraform-versions/{}'                                                                  = 'enterprise: admin/terraform-versions'
        'PATCH /admin/terraform-versions/{}'                                                                = 'enterprise: admin/terraform-versions'
        'GET /admin/users'                                                                                = 'enterprise: admin/users'
        'POST /admin/users/actions/unimpersonate'                                                         = 'enterprise: admin/users'
        'DELETE /admin/users/{}'                                                                          = 'go-tfe'
        'POST /admin/users/{}/actions/disable_two_factor'                                                 = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/grant_admin'                                                        = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/impersonate'                                                        = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/revoke_admin'                                                       = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/suspend'                                                            = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/unsuspend'                                                          = 'enterprise: admin/users'
        'GET /admin/organizations'                                                                        = 'enterprise: admin/organizations'
        'GET /admin/organizations/{}'                                                                     = 'enterprise: admin/organizations'
        'PATCH /admin/organizations/{}'                                                                   = 'enterprise: admin/organizations'
        'DELETE /admin/organizations/{}'                                                                  = 'enterprise: admin/organizations'
        'GET /admin/organizations/{}/relationships/module-consumers'                                      = 'enterprise: admin/organizations'
        'GET /admin/organizations/{}/relationships/provider-consumers'                                    = 'enterprise: admin/organizations'
        'PUT /admin/organizations/{}/registry-partnerships'                                               = 'enterprise: admin/registry-sharing'
        'GET /admin/workspaces'                                                                           = 'enterprise: admin/workspaces'
        'GET /admin/workspaces/{}'                                                                        = 'enterprise: admin/workspaces'
        'DELETE /admin/workspaces/{}'                                                                     = 'enterprise: admin/workspaces'
        'GET /admin/runs'                                                                                 = 'enterprise: admin/runs'
        'POST /admin/runs/{}/actions/force-cancel'                                                        = 'enterprise: admin/runs'
        'GET /admin/user-tokens'                                                                          = 'enterprise: admin/user-tokens'
        'DELETE /admin/user-tokens'                                                                       = 'enterprise: admin/user-tokens'
        'POST /admin/users/{}/actions/grant_site_auditor'                                                 = 'enterprise: admin/users'
        'POST /admin/users/{}/actions/revoke_site_auditor'                                                = 'enterprise: admin/users'
        'GET /admin/data-retention-policy-settings'                                                       = 'enterprise: admin/settings'
        'POST /admin/data-retention-policy-settings'                                                      = 'enterprise: admin/settings'
        'DELETE /admin/data-retention-policy-settings'                                                    = 'enterprise: admin/settings'
        'GET /admin/cost-estimation-settings'                                                             = 'enterprise: admin/settings'
        'PATCH /admin/cost-estimation-settings'                                                           = 'enterprise: admin/settings'
        'GET /admin/smtp-settings'                                                                        = 'enterprise: admin/settings'
        'PATCH /admin/smtp-settings'                                                                      = 'enterprise: admin/settings'
        'GET /admin/twilio-settings'                                                                      = 'enterprise: admin/settings'
        'PATCH /admin/twilio-settings'                                                                    = 'enterprise: admin/settings'
        'POST /admin/twilio-settings/verify'                                                              = 'enterprise: admin/settings'
        'POST /admin/oidc-settings/actions/rotate-key'                                                    = 'enterprise: admin/settings'
        'POST /admin/oidc-settings/actions/trim-key'                                                      = 'enterprise: admin/settings'
        'GET :8443/api/v1/ping'                                                                           = 'enterprise: ping'
        'GET :8443/api/v1/nodes'                                                                          = 'enterprise: nodes'
        'GET :8443/api/v1/nodes/drain-status'                                                             = 'enterprise: node-drain-status'
        'GET :8443/api/v1/nodes/self/drain-status'                                                        = 'enterprise: node-drain-status'
        'GET :8443/api/v1/nodes/readiness'                                                                = 'enterprise: readiness'
        'GET /api/v1/health/readiness'                                                                    = 'enterprise: readiness'
        'GET :8443/api/v1/diagnostics'                                                                    = 'enterprise: diagnostics'
        'GET :8443/api/v1/support/bundle-requests'                                                        = 'enterprise: support-bundle'
        'GET :8443/api/v1/support/bundle-requests/{}'                                                     = 'enterprise: support-bundle'
        'GET :8443/api/v1/support/bundle-requests/{}/download'                                            = 'enterprise: support-bundle'
        'POST :8443/api/v1/support/bundle-requests'                                                       = 'enterprise: support-bundle'
        'DELETE :8443/api/v1/support/bundle-requests/{}'                                                  = 'enterprise: support-bundle'
        'GET :8443/api/v1/usage/bundle'                                                                   = 'enterprise: usage-bundle'
        'GET /api/meta/ip-ranges'                                                                         = 'ip-ranges'
        'GET /api/registry/{}/v2/gpg-keys'                                                                = 'private-registry/providers/gpg-keys'
        'POST /api/registry/{}/v2/gpg-keys'                                                               = 'private-registry/providers/gpg-keys'
        'DELETE /api/registry/{}/v2/gpg-keys/{}/{}'                                                       = 'private-registry/providers/gpg-keys'
        'GET /api/registry/{}/v2/gpg-keys/{}/{}'                                                          = 'private-registry/providers/gpg-keys'
        'PATCH /api/registry/{}/v2/gpg-keys/{}/{}'                                                        = 'private-registry/providers/gpg-keys'
        'GET /api/registry/v1/modules/{}/{}/{}'                                                           = 'registry/api-docs'
        'GET /api/registry/v1/modules/{}/{}/{}/{}'                                                        = 'registry/api-docs'
        'GET /api/registry/v1/modules/{}/{}/{}/{}/download'                                               = 'registry/api-docs'
        'GET /member-roles/organizations/{}'                                                              = 'group-member-roles'
        'GET /member-roles/projects/{}'                                                                   = 'group-member-roles'
        'GET /member-roles/workspaces/{}'                                                                 = 'group-member-roles'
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
        'GET /organizations/{}/explorer/export/csv'                                                       = 'explorer'
        'GET /organizations/{}/explorer/views'                                                            = 'explorer'
        'POST /organizations/{}/explorer/views'                                                           = 'explorer'
        'DELETE /organizations/{}/explorer/views/{}'                                                      = 'explorer'
        'GET /organizations/{}/explorer/views/{}'                                                         = 'explorer'
        'PATCH /organizations/{}/explorer/views/{}'                                                       = 'explorer'
        'GET /organizations/{}/explorer/views/{}/results'                                                 = 'explorer'
        'GET /organizations/{}/invoices'                                                                  = 'invoices'
        'GET /organizations/{}/invoices/next'                                                             = 'invoices'
        'POST /organizations/{}/no-code-modules'                                                          = 'no-code-provisioning'
        'GET /organizations/{}/registry-components'                                                       = 'private-registry/stack-components'
        'POST /organizations/{}/registry-components'                                                      = 'private-registry/stack-components'
        'GET /organizations/{}/registry-modules'                                                          = 'private-registry/modules/index'
        'POST /organizations/{}/registry-modules'                                                         = 'private-registry/modules'
        'POST /organizations/{}/registry-modules/vcs'                                                     = 'private-registry/modules/index'
        'DELETE /organizations/{}/registry-modules/{}/{}/{}'                                              = 'private-registry/modules'
        'DELETE /organizations/{}/registry-modules/{}/{}/{}/{}'                                           = 'private-registry/modules/index'
        'GET /organizations/{}/registry-modules/{}/{}/{}/{}/versions'                                     = 'private-registry/modules/index'
        'POST /organizations/{}/registry-modules/{}/{}/{}/{}/versions'                                    = 'private-registry/modules/index'
        'DELETE /organizations/{}/registry-modules/{}/{}/{}/{}/{}'                                        = 'private-registry/modules/index'
        'PATCH /organizations/{}/registry-modules/{}/{}/{}/{}/{}'                                         = 'private-registry/modules/versions'
        'GET /organizations/{}/registry-providers'                                                        = 'private-registry/providers/index'
        'POST /organizations/{}/registry-providers'                                                       = 'private-registry/providers/index'
        'DELETE /organizations/{}/registry-providers/{}/{}/{}'                                            = 'private-registry/providers/index'
        'GET /organizations/{}/registry-providers/{}/{}/{}'                                               = 'private-registry/providers/index'
        'PATCH /organizations/{}/registry-providers/{}/{}/{}'                                             = 'private-registry/providers'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions'                                      = 'private-registry/providers/index'
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions'                                     = 'private-registry/providers/versions-platforms'
        'DELETE /organizations/{}/registry-providers/{}/{}/{}/versions/{}'                                = 'private-registry/providers/versions-platforms'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions/{}'                                   = 'private-registry/providers/versions-platforms'
        'PATCH /organizations/{}/registry-providers/{}/{}/{}/versions/{}'                                 = 'private-registry/providers/version-tags'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms'                         = 'private-registry/providers/versions-platforms'
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms'                        = 'private-registry/providers/versions-platforms'
        'DELETE /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms/{}/{}'                = 'private-registry/providers/versions-platforms'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms/{}/{}'                   = 'private-registry/providers/versions-platforms'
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
        'GET /plans/{}/sanitized-plan'                                                                    = 'plans'
        'GET /registry-component-versions/{}/tag-bindings'                                                = 'private-registry/stack-components/versions'
        'DELETE /registry-components/{}'                                                                  = 'private-registry/stack-components'
        'GET /registry-components/{}'                                                                     = 'private-registry/stack-components'
        'PATCH /registry-components/{}'                                                                   = 'private-registry/stack-components'
        'GET /registry-components/{}/tag-bindings'                                                        = 'private-registry/stack-components'
        'GET /registry-components/{}/versions'                                                            = 'private-registry/stack-components'
        'POST /registry-components/{}/versions'                                                           = 'private-registry/stack-components'
        'DELETE /registry-components/{}/versions/{}'                                                      = 'private-registry/stack-components'
        'PATCH /registry-components/{}/versions/{}'                                                       = 'private-registry/stack-components/versions'
        'GET /registry-module-versions/{}/tag-bindings'                                                   = 'private-registry/modules/versions'
        'GET /registry-modules/{}/tag-bindings'                                                           = 'private-registry/modules'
        'GET /registry-provider-versions/{}/tag-bindings'                                                 = 'private-registry/providers/version-tags'
        'GET /registry-providers/{}/tag-bindings'                                                         = 'private-registry/providers'
        'DELETE /reserved-tag-keys/{}'                                                                    = 'go-tfe'
        'PATCH /reserved-tag-keys/{}'                                                                     = 'go-tfe'
        'GET /runs/{}/plan/sanitized-plan'                                                                = 'plans'
        'GET /runs/{}/run-events'                                                                         = 'go-tfe'
        'DELETE /organizations/{}/scim-configuration'                                                     = 'scim/configuration'
        'GET /organizations/{}/scim-configuration'                                                        = 'scim/configuration'
        'POST /organizations/{}/scim-configuration'                                                       = 'scim/configuration'
        'PUT /organizations/{}/scim-configuration/actions/disable'                                        = 'scim/configuration'
        'PUT /organizations/{}/scim-configuration/actions/enable'                                         = 'scim/configuration'
        'GET /scim-configurations/{}/authentication-tokens'                                               = 'scim/tokens'
        'POST /scim-configurations/{}/authentication-tokens'                                              = 'scim/tokens'
        'GET /scim/v2/Groups'                                                                             = 'scim/groups'
        'GET /scim/v2/Groups/{}'                                                                          = 'scim/groups'
        'GET /scim/v2/{}/Groups'                                                                          = 'scim/groups'
        'GET /scim/v2/{}/Groups/{}'                                                                       = 'scim/groups'
        'GET /scim/v2/Users'                                                                              = 'scim/users'
        'GET /scim/v2/Users/{}'                                                                           = 'scim/users'
        'GET /scim/v2/{}/Users'                                                                           = 'scim/users'
        'GET /scim/v2/{}/Users/{}'                                                                        = 'scim/users'
        'GET /stack-configurations/{}/source-bundle'                                                      = 'stacks/configurations'
        'POST /tag-bindings/bulk-actions/add'                                                             = 'private-registry/bulk-tagging'
        'GET /tag-bindings/bulk-actions/{}'                                                               = 'private-registry/bulk-tagging'
        'POST /tags/{}/relationships/workspaces'                                                          = 'organization-tags'
        'GET /task-result-outcomes/{}/body'                                                               = 'the link body in the answer of GET /task-result-outcomes/{}'
        'GET /terraform-actions/{}'                                                                       = 'terraform-actions'
        'GET /terraform-actions/{}/invocations/filter-options'                                            = 'terraform-actions'
        'GET /terraform-actions/{}/invocations/run-summary'                                               = 'terraform-actions'
        'GET /terraform-actions/{}/runs/{}/invocations'                                                   = 'terraform-actions'
        'GET /terraform-actions/{}/runs/{}/invocations/lifecycle-resource-groups'                         = 'terraform-actions'
        'GET /workspaces/{}/terraform-actions'                                                            = 'terraform-actions'
        'GET /workspaces/{}/terraform-actions/filter-options'                                             = 'terraform-actions'
    }

    # Query parameters that only the documentation has. The table for member-roles has group_id, its example member_id.
    Query = @{
        'GET /scim/v2/Groups' = @('filter', 'startIndex', 'count', 'excludedAttributes')
        'GET /scim/v2/Groups/{}' = @('excludedAttributes')
        'GET /scim/v2/{}/Groups' = @('filter', 'startIndex', 'count', 'excludedAttributes')
        'GET /scim/v2/{}/Groups/{}' = @('excludedAttributes')
        'GET /scim/v2/Users' = @('filter', 'startIndex', 'count')
        'GET /scim/v2/{}/Users' = @('filter', 'startIndex', 'count')
        'GET /api/v1/health/readiness' = @('timeout')
        'GET :8443/api/v1/nodes/readiness' = @('timeout')
        'GET :8443/api/v1/diagnostics' = @('check', 'nodes', 'timeout')
        'GET :8443/api/v1/nodes/drain-status' = @('filter[nodes]')
        'GET :8443/api/v1/support/bundle-requests' = @('filter[created_after]', 'filter[created_before]', 'filter[nodes]', 'filter[status]', 'page[number]', 'page[size]')
        'GET :8443/api/v1/support/bundle-requests/{}/download' = @('nodes')
        'GET /admin/opa-versions' = 'filter[version]', 'search[version]', 'page[number]', 'page[size]'
        'GET /admin/sentinel-versions' = 'filter[version]', 'search[version]', 'page[number]', 'page[size]'
        'GET /admin/terraform-versions' = 'filter[version]', 'search[version]', 'page[number]', 'page[size]'
        'GET /admin/tfpolicy-versions' = 'filter[version]', 'search[version]', 'page[number]', 'page[size]'
        'GET /admin/organizations' = 'q', 'q[email]', 'q[name]', 'filter[module_producer]', 'filter[provider_producer]', 'include', 'page[number]', 'page[size]'
        'GET /admin/organizations/{}' = 'include'
        'GET /admin/organizations/{}/relationships/module-consumers' = 'page[number]', 'page[size]'
        'GET /admin/organizations/{}/relationships/provider-consumers' = 'page[number]', 'page[size]'
        'GET /admin/workspaces' = 'q', 'filter[current_run][status]', 'sort', 'include', 'page[number]', 'page[size]'
        'GET /admin/workspaces/{}' = 'include'
        'GET /admin/runs' = 'q', 'filter[status]', 'filter[from]', 'filter[to]', 'include', 'page[number]', 'page[size]'
        'GET /admin/user-tokens' = 'filter[expiry_status]', 'sort', 'page[number]', 'page[size]'
        'GET /admin/users' = 'filter[admin]', 'filter[suspended]', 'page[number]', 'page[size]', 'q'
        'GET /api/registry/{}/v2/gpg-keys' = 'filter[namespace]', 'page[number]', 'page[size]'
        'GET /hyok-configurations/{}/hyok-customer-key-versions' = 'refresh'
        'GET /member-roles/organizations/{}' = 'filter[group_id]', 'filter[member_id]', 'filter[member_type]', 'q', 'sort', 'page[number]', 'page[size]'
        'GET /member-roles/projects/{}' = 'filter[group_id]', 'filter[member_id]', 'filter[member_type]', 'q', 'sort', 'page[number]', 'page[size]'
        'GET /member-roles/workspaces/{}' = 'filter[group_id]', 'filter[member_id]', 'filter[member_type]', 'q', 'sort', 'page[number]', 'page[size]'
        'GET /no-code-modules/{}' = 'include'
        'GET /organizations/{}/agent-pools' = 'filter[allowed_projects][name]', 'filter[allowed_stacks][name]', 'filter[allowed_workspaces][name]'
        'GET /organizations/{}/cidr-range-lists' = 'q'
        'GET /organizations/{}/explorer' = 'fields', 'filter[0][][][0]', 'sort', 'type', 'page[number]', 'page[size]'
        'GET /organizations/{}/explorer/export/csv' = 'fields', 'filter[0][][][0]', 'sort', 'type'
        'GET /organizations/{}/projects' = 'filter[permissions][move-stack]', 'filter[tagged][0][key]', 'filter[tagged][0][value]', 'q'
        'GET /organizations/{}/provider-sets' = 'q'
        'GET /organizations/{}/registry-components' = 'q', 'page[number]', 'page[size]'
        'GET /organizations/{}/registry-modules' = 'filter[provider]', 'filter[registry_name]', 'q', 'page[number]', 'page[size]'
        'GET /organizations/{}/registry-modules/{}/{}/{}/{}/versions' = 'filter[tagged][0][key]', 'filter[tagged][0][value]', 'page[number]', 'page[size]'
        'GET /organizations/{}/registry-providers' = 'filter[registry_name]', 'q', 'page[number]', 'page[size]'
        'GET /organizations/{}/registry-providers/{}/{}/{}/versions' = 'filter[tagged][0][key]', 'filter[tagged][0][value]', 'page[number]', 'page[size]'
        'GET /organizations/{}/runs' = 'filter[workspace_names]', 'filter[status_group]', 'filter[source]', 'filter[agent_pool_names]', 'search[basic]', 'search[user]', 'search[commit]'
        'GET /organizations/{}/tags' = 'filter[exclude][taggable][id]', 'q', 'page[number]', 'page[size]'
        'GET /organizations/{}/team-tokens' = 'sort'
        'GET /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs' = 'filter[source]', 'page[number]', 'page[size]'
        'GET /organizations/{}/workspaces' = 'filter[tagged][0][key]', 'filter[tagged][0][value]'
        'GET /policy-evaluations/{}/policy-set-outcomes' = 'filter[0][status]', 'filter[0][enforcementLevel]'
        'GET /registry-components/{}/versions' = 'filter[tagged][0][key]', 'filter[tagged][0][value]', 'page[number]', 'page[size]'
        'GET /scim-configurations/{}/authentication-tokens' = 'page[number]', 'page[size]'
        'GET /stack-configurations/{}/stack-deployment-runs' = 'filter[latest_only]'
        'GET /stack-policy-evaluations/{}/stack-policy-set-outcomes' = 'filter[0][status]', 'filter[0][enforcement_level]'
        'GET /terraform-actions/{}/invocations/run-summary' = 'filter[aggregate_invocation_status]', 'filter[invocation_method]', 'filter[invoked_at][gte]', 'filter[invoked_at][lte]', 'filter[invoked_by]', 'filter[run][id]', 'filter[source]', 'page[number]', 'page[size]'
        'GET /terraform-actions/{}/runs/{}/invocations' = 'filter[status]', 'q', 'page[number]', 'page[size]'
        'GET /terraform-actions/{}/runs/{}/invocations/lifecycle-resource-groups' = 'filter[aggregate_status]', 'q', 'page[number]', 'page[size]'
        'GET /tf-policy-evaluations/{}/tf-policy-set-outcomes' = 'filter[0][status]', 'filter[0][enforcement_level]'
        'GET /workspaces/{}/runs' = 'filter[timeframe]', 'filter[status_group]', 'filter[source]', 'filter[agent_pool_names]', 'search[basic]', 'search[user]', 'search[commit]'
        'GET /workspaces/{}/terraform-actions' = 'filter[last_invocation][invoked_at][gte]', 'filter[last_invocation][invoked_at][lte]', 'filter[module_address]', 'filter[provider]', 'page[number]', 'page[size]'
    }

    # Reads all pages, without a parameter for it.
    NoPages = 'Find-TfcWorkspace'

    # Bodies that the specification lacks or describes incompletely.
    Bodies = @{
        # From the pages that NotInSpec names.
        'PATCH /admin/organizations/{}' = @{ keys = @('data'); data = 'object'; attributes = @('access-beta-tools', 'apply-timeout', 'global-module-sharing', 'global-provider-sharing', 'is-disabled', 'plan-timeout', 'workspace-limit') }
        'PUT /admin/organizations/{}/registry-partnerships' = @{ keys = @('data'); data = 'object'; attributes = @('module-consumers', 'provider-consumers') }
        'POST /admin/runs/{}/actions/force-cancel' = @{ keys = @('comment') }
        'DELETE /admin/user-tokens' = @{ keys = @('data'); data = 'array' }
        'POST /admin/data-retention-policy-settings' = @{ keys = @('data'); data = 'object'; attributes = @('configuration-versions-delete-after-n-days', 'configuration-versions-keep-latest-count', 'delete-configuration-versions', 'delete-run-data-and-logs', 'delete-state-versions', 'run-data-and-logs-delete-after-n-days', 'run-data-keep-latest-count', 'state-versions-delete-after-n-days', 'state-versions-keep-latest-count') }
        # The specification takes the answer for the request here; this is the documentation page.
        'POST /workspace-transfers' = @{ keys = @('data'); data = 'object'; attributes = @('approval-mode', 'cleanup-on-failure', 'history-cutoff', 'policy-set-mode', 'variable-mode', 'workspace-prefix', 'workspace-suffix'); relationships = @('destination-organization', 'destination-project', 'source-workspace') }
        'PATCH /admin/cost-estimation-settings' = @{ keys = @('data'); data = 'object'; attributes = @('aws-access-key-id', 'aws-secret-key', 'azure-client-id', 'azure-client-secret', 'azure-subscription-id', 'azure-tenant-id', 'enabled', 'gcp-credentials') }
        'PATCH /admin/smtp-settings' = @{ keys = @('data'); data = 'object'; attributes = @('auth', 'enabled', 'host', 'password', 'port', 'sender', 'test-email-address', 'username') }
        'PATCH /admin/twilio-settings' = @{ keys = @('data'); data = 'object'; attributes = @('account-sid', 'auth-token', 'enabled', 'from-number') }
        'POST /admin/twilio-settings/verify' = @{ keys = @('data'); data = 'object'; attributes = @('test-number') }
        'POST :8443/api/v1/support/bundle-requests' = @{ keys = @('nodes') }
        'POST /admin/opa-versions' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        'PATCH /admin/opa-versions/{}' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        'POST /admin/sentinel-versions' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        'PATCH /admin/sentinel-versions/{}' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        'POST /admin/terraform-versions' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        'PATCH /admin/terraform-versions/{}' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        'POST /api/registry/{}/v2/gpg-keys' = @{ keys = @('data'); data = 'object'; attributes = @('ascii-armor', 'namespace') }
        'PATCH /api/registry/{}/v2/gpg-keys/{}/{}' = @{ keys = @('data'); data = 'object'; attributes = @('namespace') }
        'PATCH /no-code-modules/{}' = @{ keys = @('data'); data = 'object'; attributes = @('enabled', 'version-pin'); relationships = @('registry-module', 'variable-options') }
        'POST /no-code-modules/{}/workspaces' = @{ keys = @('data'); data = 'object'; attributes = @('agent-pool-id', 'auto_apply', 'description', 'execution-mode', 'message', 'name', 'source-name', 'source-url', 'terraform-version'); relationships = @('project', 'vars') }
        'POST /no-code-modules/{}/workspaces/{}/upgrade' = @{ keys = @('data'); data = 'object'; attributes = @('message'); relationships = @('vars') }
        'POST /organizations/{}/explorer/bulk-actions' = @{ keys = @('data'); data = 'object'; attributes = @('action_inputs', 'action_type', 'query', 'target_ids') }
        # The documentation leaves out 'attributes'; the service refuses the body without it.
        'POST /organizations/{}/explorer/views' = @{ keys = @('data'); data = 'object'; attributes = @('name', 'query', 'query-type') }
        'PATCH /organizations/{}/explorer/views/{}' = @{ keys = @('data'); data = 'object'; attributes = @('name', 'query', 'query-type') }
        'POST /organizations/{}/no-code-modules' = @{ keys = @('data'); data = 'object'; attributes = @('enabled', 'version-pin'); relationships = @('registry-module', 'variable-options') }
        # The specification lacks debugging-mode and trigger-patterns.
        'POST /stacks' = @{ keys = @('data'); data = 'object'; attributes = @('debugging-mode', 'description', 'execution-mode', 'name', 'setting-overwrites', 'speculative-enabled', 'trigger-patterns', 'vcs-repo', 'working-directory'); relationships = @('agent-pool', 'project') }
        'PATCH /stacks/{}' = @{ keys = @('data'); data = 'object'; attributes = @('debugging-mode', 'description', 'execution-mode', 'name', 'setting-overwrites', 'speculative-enabled', 'trigger-patterns', 'vcs-repo', 'working-directory'); relationships = @('agent-pool', 'project') }
        'POST /organizations/{}/registry-components' = @{ keys = @('data'); data = 'object'; attributes = @('name', 'vcs-repo') }
        'POST /organizations/{}/registry-modules' = @{ keys = @('data'); data = 'object'; attributes = @('name', 'namespace', 'no-code', 'provider', 'registry-name') }
        'POST /organizations/{}/registry-modules/vcs' = @{ keys = @('data'); data = 'object'; attributes = @('initial-version', 'no-code', 'test-config', 'vcs-repo') }
        'POST /organizations/{}/registry-modules/{}/{}/{}/{}/versions' = @{ keys = @('data'); data = 'object'; attributes = @('commit-sha', 'version') }
        'PATCH /organizations/{}/registry-modules/{}/{}/{}/{}/{}' = @{ keys = @('data'); data = 'object'; attributes = @('deprecation', 'revocation'); relationships = @('tag-bindings') }
        'POST /organizations/{}/registry-providers' = @{ keys = @('data'); data = 'object'; attributes = @('name', 'namespace', 'registry-name') }
        'PATCH /organizations/{}/registry-providers/{}/{}/{}' = @{ keys = @('data'); data = 'object'; relationships = @('tag-bindings') }
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions' = @{ keys = @('data'); data = 'object'; attributes = @('key-id', 'protocols', 'version') }
        'PATCH /organizations/{}/registry-providers/{}/{}/{}/versions/{}' = @{ keys = @('data'); data = 'object'; relationships = @('tag-bindings') }
        'POST /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms' = @{ keys = @('data'); data = 'object'; attributes = @('arch', 'filename', 'os', 'shasum') }
        'POST /organizations/{}/reserved-tag-keys' = @{ keys = @('data'); data = 'object'; attributes = @('disable-overrides', 'key') }
        'DELETE /organizations/{}/tags' = @{ keys = @('data'); data = 'array' }
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/test-runs' = @{ keys = @('data'); data = 'object'; attributes = @('filters', 'test-directory', 'variables', 'verbose'); relationships = @('configuration-version') }
        'POST /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars' = @{ keys = @('data'); data = 'object'; attributes = @('category', 'description', 'hcl', 'key', 'sensitive', 'value') }
        'PATCH /organizations/{}/tests/registry-modules/private/{}/{}/{}/vars/{}' = @{ keys = @('data'); data = 'object'; attributes = @('category', 'description', 'hcl', 'key', 'sensitive', 'value') }
        'PATCH /registry-components/{}' = @{ keys = @('data'); data = 'object'; relationships = @('tag-bindings') }
        'POST /registry-components/{}/versions' = @{ keys = @('data'); data = 'object'; attributes = @('version') }
        'PATCH /registry-components/{}/versions/{}' = @{ keys = @('data'); data = 'object'; relationships = @('tag-bindings') }
        'PATCH /reserved-tag-keys/{}' = @{ keys = @('data'); data = 'object'; attributes = @('disable-overrides', 'key') }
        'POST /organizations/{}/scim-configuration' = @{ keys = @('data'); data = 'object'; attributes = @('enabled') }
        'POST /scim-configurations/{}/authentication-tokens' = @{ keys = @('data'); data = 'object'; attributes = @('description', 'expired-at') }
        'POST /tag-bindings/bulk-actions/add' = @{ keys = @('data'); data = 'object'; relationships = @('tag-bindings', 'targets') }
        'POST /tags/{}/relationships/workspaces' = @{ keys = @('data'); data = 'array' }

        # The specification only has the version.
        'POST /admin/tfpolicy-versions' = @{ keys = @('data'); data = 'object'; attributes = @('archs', 'beta', 'deprecated', 'deprecated-reason', 'enabled', 'official', 'sha', 'url', 'version') }
        # Only the documentation has the token and the private key.
        'POST /organizations/{}/oauth-clients' = @{ keys = @('data'); data = 'object'; attributes = @('ado-org-name', 'api-url', 'http-url', 'key', 'name', 'oauth-token-string', 'organization-scoped', 'private-key', 'rsa-public-key', 'secret', 'service-provider'); relationships = @('agent-pool') }
        'PATCH /oauth-clients/{}' = @{ keys = @('data'); data = 'object'; attributes = @('ado-org-name', 'key', 'name', 'oauth-token-string', 'organization-scoped', 'rsa-public-key', 'secret'); relationships = @('projects') }
        # Only the documentation has the tags.
        'PATCH /organizations/{}/registry-modules/{}/{}/{}/{}' = @{ keys = @('data'); data = 'object'; attributes = @('no-code', 'test-config', 'vcs-repo'); relationships = @('tag-bindings') }
        # The specification describes the answer instead. Only the documentation has the agent pool and the tags.
        'POST /organizations/{}/workspaces' = @{ keys = @('data'); data = 'object'; attributes = @('agent-pool-id', 'allow-destroy-plan', 'assessments-enabled', 'auto-apply', 'auto-apply-run-trigger', 'auto-destroy-activity-duration', 'auto-destroy-at', 'description', 'execution-mode', 'file-triggers-enabled', 'global-remote-state', 'hyok-enabled', 'name', 'operations', 'project-remote-state', 'queue-all-runs', 'setting-overwrites', 'source-name', 'source-url', 'speculative-enabled', 'terraform-version', 'trigger-patterns', 'trigger-prefixes', 'vcs-repo', 'working-directory'); relationships = @('project', 'tag-bindings') }
        'PATCH /organizations/{}/workspaces/{}' = @{ keys = @('data'); data = 'object'; attributes = @('agent-pool-id', 'allow-destroy-plan', 'assessments-enabled', 'auto-apply', 'auto-apply-run-trigger', 'auto-destroy-activity-duration', 'auto-destroy-at', 'description', 'execution-mode', 'file-triggers-enabled', 'global-remote-state', 'name', 'operations', 'project-remote-state', 'queue-all-runs', 'setting-overwrites', 'speculative-enabled', 'terraform-version', 'trigger-patterns', 'trigger-prefixes', 'vcs-repo', 'working-directory'); relationships = @('project', 'tag-bindings') }
        # The specification has one body for each key management service.
        'POST /organizations/{}/oidc-configurations' = @{ keys = @('data'); data = 'object'; attributes = @('address', 'auth-path', 'client-id', 'encoded-cacert', 'namespace', 'project-number', 'role', 'role-arn', 'service-account-email', 'subscription-id', 'tenant-id', 'workload-provider-name') }
        'PATCH /oidc-configurations/{}' = @{ keys = @('data'); data = 'object'; attributes = @('address', 'auth-path', 'client-id', 'encoded-cacert', 'namespace', 'project-number', 'role', 'role-arn', 'service-account-email', 'subscription-id', 'tenant-id', 'workload-provider-name') }
        # The service also takes the name of a tag in place of its ID, as the documentation says.
        'DELETE /workspaces/{}/relationships/tags' = @{ keys = @('data'); data = 'array'; attributes = @('name') }
        # The documentation and go-tfe send the ID of the key as the attribute 'id' of a workspace.
        'PATCH /workspaces/{}/relationships/ssh-key' = @{ keys = @('data'); data = 'object'; attributes = @('id') }
        # Only the documentation has these options of organizations, agent pools, notifications, queries and teams.
        'POST /organizations' = @{ keys = @('data', 'included'); data = 'object'; attributes = @('aggregated-commit-status-enabled', 'allow-force-delete-workspaces', 'assessments-enforced', 'collaborator-auth-policy', 'cost-estimation-enabled', 'default-agent-pool-id', 'default-execution-mode', 'eligible-for-concurrency-add-ons', 'email', 'enforce-hyok', 'global-module-sharing', 'global-provider-sharing', 'name', 'owners-team-saml-role-id', 'permissions', 'recoverable-items-enabled', 'saml-enabled', 'scim-configuration-present', 'send-passing-statuses-for-untriggered-speculative-plans', 'session-remember', 'session-timeout', 'speculative-plan-management-enabled', 'sso-idp-cert-expiration', 'stacks-default-execution-mode', 'stacks-enabled', 'two-factor-conformant', 'user-tokens-enabled'); relationships = @('audit-trails-authentication-token', 'authentication-token', 'data-retention-policy', 'default-agent-pool', 'default-project', 'entitlement-set', 'module-producers', 'oauth-tokens', 'primary-hyok-configuration', 'provider-producers', 'stacks-default-agent-pool', 'subscription') }
        'PATCH /organizations/{}' = @{ keys = @('data', 'included'); data = 'object'; attributes = @('aggregated-commit-status-enabled', 'allow-force-delete-workspaces', 'assessments-enforced', 'collaborator-auth-policy', 'cost-estimation-enabled', 'default-agent-pool-id', 'default-execution-mode', 'eligible-for-concurrency-add-ons', 'email', 'enforce-hyok', 'global-module-sharing', 'global-provider-sharing', 'name', 'owners-team-saml-role-id', 'permissions', 'recoverable-items-enabled', 'saml-enabled', 'scim-configuration-present', 'send-passing-statuses-for-untriggered-speculative-plans', 'session-remember', 'session-timeout', 'speculative-plan-management-enabled', 'sso-idp-cert-expiration', 'stacks-default-agent-pool-id', 'stacks-default-execution-mode', 'stacks-enabled', 'two-factor-conformant', 'user-tokens-enabled'); relationships = @('audit-trails-authentication-token', 'authentication-token', 'data-retention-policy', 'default-agent-pool', 'default-project', 'entitlement-set', 'module-producers', 'oauth-tokens', 'primary-hyok-configuration', 'provider-producers', 'stacks-default-agent-pool', 'subscription') }
        'POST /organizations/{}/agent-pools' = @{ keys = @('data', 'included'); data = 'object'; attributes = @('name', 'organization-scoped'); relationships = @('agents', 'allowed-modules', 'allowed-projects', 'allowed-stacks', 'allowed-workspaces', 'authentication-tokens', 'excluded-modules', 'excluded-stacks', 'excluded-workspaces', 'organization', 'workspaces') }
        'PATCH /agent-pools/{}' = @{ keys = @('data', 'included'); data = 'object'; attributes = @('name', 'organization-scoped'); relationships = @('agents', 'allowed-modules', 'allowed-projects', 'allowed-stacks', 'allowed-workspaces', 'authentication-tokens', 'excluded-modules', 'excluded-stacks', 'excluded-workspaces', 'organization', 'workspaces') }
        'POST /teams/{}/notification-configurations' = @{ keys = @('data'); data = 'object'; attributes = @('destination-type', 'email-addresses', 'email_all_members', 'enabled', 'name', 'token', 'triggers', 'url'); relationships = @('subscribable', 'users') }
        'POST /projects/{}/notification-configurations' = @{ keys = @('data'); data = 'object'; attributes = @('destination-type', 'email-addresses', 'email_all_members', 'enabled', 'name', 'token', 'triggers', 'url'); relationships = @('subscribable', 'users') }
        'POST /queries' = @{ keys = @('data'); data = 'object'; attributes = @('actions', 'generate-config-out', 'permissions', 'policy-evaluation-opt-in', 'policy-paths', 'source', 'status', 'status-timestamps', 'variables'); relationships = @('canceled-by', 'configuration-version', 'created-by', 'no-code-query', 'workspace') }
        'PATCH /teams/{}' = @{ keys = @('data', 'included'); data = 'object'; attributes = @('allow-member-token-management', 'allow-team-token-management', 'description', 'name', 'organization-access', 'sso-team-id', 'visibility'); relationships = @('authentication-token', 'authentication-tokens', 'organization', 'organization-memberships', 'users') }
    }

    # Functions that only check their input.
    NoRequest = @('Test-TfcWorkspaceId', 'Update-TfcModule')
}
