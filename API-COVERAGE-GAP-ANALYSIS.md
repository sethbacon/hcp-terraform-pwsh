# HCP Terraform API coverage

Measured on 31 December 2026, with 396 exported functions.

| | Count |
| --- | ---: |
| Endpoints in HashiCorp's [API documentation](https://developer.hashicorp.com/terraform/cloud-docs/api-docs) | 494 |
| Called by the module | 307 (62%) |
| Not called | 187 |
| Functions that cannot work | 50 |

Every function ran with generated arguments against a stand-in for the server, and its requests were compared with the documentation. Earlier versions of this page said about 98%. That number did not come from the requests that the functions send.

The test in [Tests/Unit/ApiContract](Tests/Unit/ApiContract) repeats the comparison in every pull request, with HashiCorp's [OpenAPI specification](https://github.com/hashicorp/go-tfe/blob/main/v2/openapi/spec.json). It fails when a function sends a request that the API does not have. It does not show whether HCP Terraform accepts the values.

## Functions that cannot work

These functions are still exported, but HCP Terraform does not have the endpoint they call and answers with the error 404. `Update-TfcOrganizationEntitlement` is the exception: its endpoint exists, but entitlements are not among the settings it accepts. The list is `Unresolved` in [ApiContract.psd1](Tests/Unit/ApiContract/ApiContract.psd1), and the test fails when a function on it starts to work or a new one is missing from it.

### The data is at another endpoint

| Function | What the API has |
| --- | --- |
| `Get-TfcAuditTrailToken` | `/organizations/{}/authentication-token?token=audit-trails` |
| `New-TfcAuditTrailToken` | `/organizations/{}/authentication-token?token=audit-trails` |
| `Remove-TfcAuditTrailToken` | `/organizations/{}/authentication-token?token=audit-trails` |
| `Get-TfcPolicyEvaluation` | the task stages of the run |
| `Get-TfcRunTaskResult` | the task stages of the run |
| `Get-TfcWorkspaceReadme` | `/workspaces/{}?include=readme` |
| `Get-TfcTeamMemberDetails` | `/organization-memberships/{}` |
| `Get-TfcOAuthClientOrganization` | `/oauth-clients/{}` |
| `Get-TfcInvoiceDetails` | `/organizations/{}/invoices` |
| `Get-TfcOrganizationTag` | `/organizations/{}/tags` |
| `Update-TfcNoCodeModuleVariableOptions` | `PATCH /no-code-modules/{}` |
| `Get-TfcRegistryModuleVersionDetails` | `/api/registry/v1/modules/{}/{}/{}/{}` |
| `Get-TfcRegistryModuleDependencies` | `/api/registry/v1/modules/{}/{}/{}/{}` |
| `Get-TfcRegistryModuleDownloadUrl` | `/api/registry/v1/modules/{}/{}/{}/{}/download` |
| `Publish-TfcRegistryModuleVersion` | the upload link of the new version |
| `Publish-TfcProviderVersion` | the upload link of the new platform |
| `Get-TfcStackDeploymentDetails` | `/stack-deployment-runs/{}` |
| `Get-TfcStackDeploymentLog` | `/stack-deployment-steps/{}` |
| `Get-TfcStackOutput` | `/stack-states/{}` |
| `Get-TfcStackResource` | `/stack-states/{}` |
| `Get-TfcTwoFactorSettings` | collaborator-auth-policy of `/organizations/{}` |
| `Update-TfcTwoFactorSettings` | collaborator-auth-policy of `/organizations/{}` |
| `Get-TfcAdminSettings` | `/admin/general-settings`, only in Terraform Enterprise |
| `Update-TfcAdminSettings` | `/admin/general-settings`, only in Terraform Enterprise |
| `Get-TfcSAMLSettings` | `/admin/saml-settings`, only in Terraform Enterprise |
| `Update-TfcSAMLSettings` | `/admin/saml-settings`, only in Terraform Enterprise |
| `Revoke-TfcSAMLSettings` | `/admin/saml-settings`, only in Terraform Enterprise |

### The API has nothing like this

`Approve-TfcChangeRequest`, `Deny-TfcChangeRequest`, `Stop-TfcChangeRequest`, `Update-TfcChangeRequest`, `Get-TfcChangeRequestComment`, `Get-TfcFeatureSetDetails`, `Get-TfcVCSEventDetails`, `Get-TfcWorkspaceResourceDetails`, `Get-TfcRegistryModuleStats`, `Get-TfcRegistrySettings`, `Update-TfcRegistrySettings`, `Get-TfcRegistryWebhook`, `New-TfcRegistryWebhook`, `Update-TfcRegistryWebhook`, `Remove-TfcRegistryWebhook`, `Lock-TfcStateVersion`, `Unlock-TfcStateVersion`, `New-TfcOrganizationTag`, `New-TfcStackDeployment`, `Stop-TfcStackDeployment`, `Test-TfcStack`, `Update-TfcStackConfiguration`, `Update-TfcOrganizationEntitlement`.

## Endpoints that no function calls

The names are the pages of the API documentation, and `{}` stands for an ID or a name. 24 of the 187 endpoints, in `scim/groups` and `scim/users`, are for identity providers and not for scripts.

| Page | Called | Not called |
| --- | ---: | --- |
| `applies` | 2 of 5 | `POST /applies/{}/actions/soft-delete-backing-data`<br>`POST /applies/{}/actions/restore-backing-data`<br>`POST /applies/{}/actions/permanently-delete-backing-data` |
| `assessment-results` | 4 of 7 | `POST /assessments/{}/actions/soft-delete-backing-data`<br>`POST /assessments/{}/actions/restore-backing-data`<br>`POST /assessments/{}/actions/permanently-delete-backing-data` |
| `change-requests` | 2 of 4 | `GET /workspaces/change-requests/{}`<br>`POST /workspaces/change-requests/{}` |
| `configuration-versions` | 6 of 10 | `GET /runs/{}/configuration-version/download`<br>`POST /configuration-versions/{}/actions/soft_delete_backing_data`<br>`POST /configuration-versions/{}/actions/restore_backing_data`<br>`POST /configuration-versions/{}/actions/permanently_delete_backing_data` |
| `explorer` | 1 of 9 | `GET /organizations/{}/explorer/export/csv`<br>`GET /organizations/{}/explorer/views`<br>`POST /organizations/{}/explorer/views`<br>`GET /organizations/{}/explorer/views/{}`<br>`PATCH /organizations/{}/explorer/views/{}`<br>`DELETE /organizations/{}/explorer/views/{}`<br>`GET /organizations/{}/explorer/views/{}/results`<br>`GET /organizations/{}/explorer/views/{}/csv` |
| `feature-sets` | 1 of 2 | `GET /organizations/{}/feature-sets` |
| `github-app-installations` | 1 of 2 | `GET /github-app/installations` |
| `hold-your-own-key/oidc-configurations/aws` | 0 of 2 | `POST /organizations/{}/oidc-configurations`<br>`GET /oidc-configurations/{}` |
| `metrics-service-tokens` | 0 of 3 | `POST /organizations/{}/metrics-tokens`<br>`GET /organizations/{}/metrics-tokens`<br>`DELETE /organizations/{}/metrics-tokens/{}` |
| `notification-configurations/project` | 5 of 6 | `GET /notification-configurations/{}` |
| `oauth-clients` | 5 of 7 | `POST /oauth-clients/{}/relationships/projects`<br>`DELETE /oauth-clients/{}/relationships/projects` |
| `organization-tags` | 3 of 4 | `GET /organizations/{}/tag-bindings` |
| `organizations` | 7 of 10 | `GET /organizations/{}/relationships/data-retention-policy`<br>`POST /organizations/{}/relationships/data-retention-policy`<br>`DELETE /organizations/{}/relationships/data-retention-policy` |
| `plans` | 2 of 8 | `GET /runs/{}/plan/json-output`<br>`GET /plans/{}/sanitized-plan`<br>`GET /runs/{}/plan/sanitized-plan`<br>`POST /plans/{}/actions/soft-delete-backing-data`<br>`POST /plans/{}/actions/restore-backing-data`<br>`POST /plans/{}/actions/permanently-delete-backing-data` |
| `policy-sets` | 11 of 23 | `POST /policy-sets/{}/relationships/workspace-exclusions`<br>`POST /policy-sets/{}/relationships/project-exclusions`<br>`POST /policy-sets/{}/relationships/stacks`<br>`POST /policy-sets/{}/relationships/stack-exclusions`<br>`POST /policy-sets/{}/tag-selectors`<br>`DELETE /policy-sets/{}/relationships/workspace-exclusions`<br>`DELETE /policy-sets/{}/relationships/project-exclusions`<br>`DELETE /policy-sets/{}/relationships/stacks`<br>`DELETE /policy-sets/{}/relationships/stack-exclusions`<br>`DELETE /policy-sets/{}/tag-selectors`<br>`POST /policy-sets/{}/versions`<br>`GET /policy-set-versions/{}` |
| `pre-written-policies/catalog` | 0 of 1 | `GET /ootb-policies` |
| `pre-written-policies/download` | 0 of 1 | `GET /ootb-policies/{}/download` |
| `pre-written-policies/filter-options` | 0 of 1 | `GET /ootb-policies/filter-options` |
| `pre-written-policies/policy` | 0 of 1 | `GET /ootb-policies/{}` |
| `private-registry/bulk-tagging` | 0 of 4 | `POST /tag-bindings/bulk-actions/add`<br>`POST /tag-bindings/bulk-actions/remove`<br>`POST /tag-bindings/bulk-actions/set`<br>`GET /tag-bindings/bulk-actions/{}` |
| `private-registry/modules` | 8 of 18 | `POST /registry-modules`<br>`POST /organizations/{}/registry-modules`<br>`POST /registry-modules/{}/{}/{}/versions`<br>`GET /registry-modules/show/{}/{}/{}`<br>`POST /registry-modules/actions/delete/{}/{}/{}/{}`<br>`POST /registry-modules/actions/delete/{}/{}/{}`<br>`POST /registry-modules/actions/delete/{}/{}`<br>`DELETE /organizations/{}/registry-modules/{}/{}/{}`<br>`GET /registry-modules/{}/tag-bindings`<br>`PATCH /organizations/{}/registry-modules/{}/{}/{}/{}` |
| `private-registry/modules/test-configuration` | 0 of 2 | `PATCH /registry-modules/{}/{}/{}/{}/test-configuration`<br>`GET /registry-modules/{}/{}/{}/{}/test-configuration` |
| `private-registry/modules/versions` | 0 of 3 | `PATCH /organizations/{}/registry-modules/private/{}/{}/{}/{}`<br>`GET /registry-module-versions/{}/tag-bindings`<br>`PATCH /organizations/{}/registry-modules/{}/{}/{}/{}/{}` |
| `private-registry/providers` | 5 of 7 | `GET /registry-providers/{}/tag-bindings`<br>`PATCH /organizations/{}/registry-providers/{}/{}/{}` |
| `private-registry/providers/version-tags` | 0 of 2 | `GET /registry-provider-versions/{}/tag-bindings`<br>`PATCH /organizations/{}/registry-providers/{}/{}/{}/versions/{}` |
| `private-registry/providers/versions-platforms` | 6 of 7 | `GET /organizations/{}/registry-providers/{}/{}/{}/versions/{}/platforms/{}/{}` |
| `private-registry/stack-components` | 0 of 9 | `GET /organizations/{}/registry-components`<br>`POST /organizations/{}/registry-components`<br>`POST /registry-components/{}/versions`<br>`GET /registry-components/{}`<br>`DELETE /registry-components/{}/versions/{}`<br>`DELETE /registry-components/{}`<br>`GET /registry-components/{}/tag-bindings`<br>`PATCH /registry-components/{}`<br>`GET /registry-components/{}/versions` |
| `private-registry/stack-components/versions` | 0 of 2 | `GET /registry-component-versions/{}/tag-bindings`<br>`PATCH /registry-components/{}/versions/{}` |
| `projects` | 5 of 9 | `GET /projects/{}`<br>`GET /projects/{}/relationships/tag-bindings`<br>`POST /projects/{}/relationships/tag-bindings`<br>`PATCH /projects/{}/relationships/tag-bindings` |
| `provider-sets` | 0 of 5 | `POST /organizations/{}/provider-sets`<br>`GET /organizations/{}/provider-sets`<br>`GET /provider-sets/{}`<br>`PATCH /provider-sets/{}`<br>`DELETE /provider-sets/{}` |
| `scim/configuration` | 0 of 5 | `GET /organizations/{}/scim-configuration`<br>`POST /organizations/{}/scim-configuration`<br>`PUT /organizations/{}/scim-configuration/actions/enable`<br>`PUT /organizations/{}/scim-configuration/actions/disable`<br>`DELETE /organizations/{}/scim-configuration` |
| `scim/groups` | 0 of 12 | `GET /scim/v2/Groups`<br>`GET /scim/v2/{}/Groups`<br>`GET /scim/v2/Groups/{}`<br>`GET /scim/v2/{}/Groups/{}`<br>`POST /scim/v2/Groups`<br>`POST /scim/v2/{}/Groups`<br>`PUT /scim/v2/Groups/{}`<br>`PUT /scim/v2/{}/Groups/{}`<br>`PATCH /scim/v2/Groups/{}`<br>`PATCH /scim/v2/{}/Groups/{}`<br>`DELETE /scim/v2/Groups/{}`<br>`DELETE /scim/v2/{}/Groups/{}` |
| `scim/tokens` | 0 of 2 | `GET /scim-configurations/{}/authentication-tokens`<br>`POST /scim-configurations/{}/authentication-tokens` |
| `scim/users` | 0 of 12 | `GET /scim/v2/Users`<br>`GET /scim/v2/{}/Users`<br>`GET /scim/v2/Users/{}`<br>`GET /scim/v2/{}/Users/{}`<br>`POST /scim/v2/Users`<br>`POST /scim/v2/{}/Users`<br>`PUT /scim/v2/Users/{}`<br>`PUT /scim/v2/{}/Users/{}`<br>`PATCH /scim/v2/Users/{}`<br>`PATCH /scim/v2/{}/Users/{}`<br>`DELETE /scim/v2/Users/{}`<br>`DELETE /scim/v2/{}/Users/{}` |
| `ssh-keys` | 4 of 5 | `GET /ssh-keys/{}` |
| `stacks/configurations` | 5 of 8 | `POST /stacks/{}/stack-configurations`<br>`GET /stack-configurations/{}`<br>`GET /stack-configurations/{}/stack-deployment-group-summaries` |
| `stacks/deployments` | 16 of 19 | `GET /stack-configurations/{}/stack-deployment-runs`<br>`POST /stack-deployment-groups/{}/start`<br>`POST /stack-deployment-groups/{}/cancel` |
| `stacks` | 5 of 6 | `GET /stacks/{}/stack-configuration-summaries` |
| `stacks/policy-evaluation` | 0 of 2 | `GET /stack-policy-evaluations/{}`<br>`GET /stack-policy-evaluations/{}/stack-policy-set-outcomes` |
| `stacks/states` | 0 of 3 | `GET /stacks/{}/stack-states`<br>`GET /stack_states/{}`<br>`GET /stack-states/{}/description` |
| `state-version-outputs` | 2 of 3 | `GET /workspaces/{}/current-state-version-outputs` |
| `state-versions` | 5 of 8 | `POST /state-versions/{}/actions/soft_delete_backing_data`<br>`POST /state-versions/{}/actions/restore_backing_data`<br>`POST /state-versions/{}/actions/permanently_delete_backing_data` |
| `subscriptions` | 1 of 2 | `GET /subscriptions/{}` |
| `tasks/task-configs` | 0 of 3 | `POST /organization/{}/task-configs`<br>`PATCH /task-configs/{}`<br>`GET /organizations/{}/task-configs` |
| `tasks/task-stages-and-results` | 2 of 4 | `GET /task-stages/{}`<br>`POST /task-stages/{}/actions/override` |
| `tasks/tasks` | 9 of 10 | `GET /workspaces/{}/tasks/{}` |
| `team-members` | 2 of 4 | `POST /teams/{}/relationships/users`<br>`DELETE /teams/{}/relationships/users` |
| `terraform-actions` | 0 of 7 | `GET /workspaces/{}/terraform-actions`<br>`GET /workspaces/{}/terraform-actions/filter-options`<br>`GET /terraform-actions/{}`<br>`GET /terraform-actions/{}/invocations/run-summary`<br>`GET /terraform-actions/{}/invocations/filter-options`<br>`GET /terraform-actions/{}/runs/{}/invocations`<br>`GET /terraform-actions/{}/runs/{}/invocations/lifecycle-resource-groups` |
| `tf-policy-evaluations` | 0 of 5 | `GET /runs/{}/tf-policy-evaluations`<br>`GET /tf-policy-evaluations/{}`<br>`POST /tf-policy-evaluations/{}/actions/override`<br>`GET /tf-policy-evaluations/{}/tf-policy-set-outcomes`<br>`GET /tf-policy-set-outcomes/{}` |
| `users` | 0 of 1 | `GET /users/{}` |
| `variables` | 0 of 4 | `POST /vars`<br>`GET /vars`<br>`PATCH /vars/{}`<br>`DELETE /vars/{}` |
| `workspaces` | 15 of 28 | `POST /workspaces/{}/actions/safe-delete`<br>`POST /organizations/{}/workspaces/{}/actions/safe-delete`<br>`GET /workspaces/{}/relationships/remote-state-consumers`<br>`PATCH /workspaces/{}/relationships/remote-state-consumers`<br>`POST /workspaces/{}/relationships/remote-state-consumers`<br>`DELETE /workspaces/{}/relationships/remote-state-consumers`<br>`GET /workspaces/{}/relationships/tag-bindings`<br>`GET /workspaces/{}/effective-tag-bindings`<br>`POST /workspaces/{}/relationships/tag-bindings`<br>`PATCH /workspaces/{}/relationships/tag-bindings`<br>`GET /workspaces/{}/relationships/data-retention-policy`<br>`POST /workspaces/{}/relationships/data-retention-policy`<br>`DELETE /workspaces/{}/relationships/data-retention-policy` |

All endpoints of these pages are called: `account`, `agent-tokens`, `agents`, `audit-trails-tokens`, `audit-trails`, `cidr-range-lists`, `comments`, `cost-estimates`, `group-member-roles`, `hold-your-own-key/configurations`, `hold-your-own-key/encrypted-data-keys`, `hold-your-own-key/key-versions`, `invoices`, `ip-ranges`, `no-code-provisioning`, `notification-configurations/team`, `notification-configurations/workspace`, `oauth-tokens`, `organization-memberships`, `plan-exports`, `policies`, `policy-checks`, `policy-evaluations`, `policy-set-params`, `private-registry/modules/tests`, `private-registry/providers/gpg-keys`, `project-team-access`, `queries`, `reserved-tag-keys`, `run-triggers`, `run`, `team-access`, `team-tokens`, `teams`, `user-tokens`, `variable-sets`, `vcs-events`, `workspace-resources`, `workspace-variables`.
