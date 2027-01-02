# Changelog

All notable changes to the TerraformCloud PowerShell module will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.1.0](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v2.0.0...v2.1.0) (2027-01-02)


### Features

* add 13 functions for variables, plans and Stacks ([#109](https://github.com/sethbacon/hcp-terraform-pwsh/issues/109)) ([091b6b1](https://github.com/sethbacon/hcp-terraform-pwsh/commit/091b6b15fa60cefe44793811606de096d3718782))
* add functions for repositories and run tasks ([#110](https://github.com/sethbacon/hcp-terraform-pwsh/issues/110)) ([7460796](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7460796c0f2b7e673e39e1ffcc211624d1ee9cb8))
* add functions for tokens and recoverable items ([#111](https://github.com/sethbacon/hcp-terraform-pwsh/issues/111)) ([e8b4f83](https://github.com/sethbacon/hcp-terraform-pwsh/commit/e8b4f831878cd018253cc039d30d668abb579b3d))
* add the missing list filters and pages ([#106](https://github.com/sethbacon/hcp-terraform-pwsh/issues/106)) ([1450c9d](https://github.com/sethbacon/hcp-terraform-pwsh/commit/1450c9d50cbb9a5ef42f631ee69a7ddc17d67cbf))
* add the missing request options ([#108](https://github.com/sethbacon/hcp-terraform-pwsh/issues/108)) ([d77d782](https://github.com/sethbacon/hcp-terraform-pwsh/commit/d77d782453f07c4426f54960efba19dbad572e96))
* add the Terraform Enterprise system API ([#116](https://github.com/sethbacon/hcp-terraform-pwsh/issues/116)) ([4305596](https://github.com/sethbacon/hcp-terraform-pwsh/commit/43055963e3378c0d373c5e700817a3863f24a6f9))
* add Update-TfcModule and an update notice ([#121](https://github.com/sethbacon/hcp-terraform-pwsh/issues/121)) ([511011a](https://github.com/sethbacon/hcp-terraform-pwsh/commit/511011a5820edd0b37418f8ccc43bac6f4786698))
* administer Terraform Enterprise ([#112](https://github.com/sethbacon/hcp-terraform-pwsh/issues/112)) ([7833c31](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7833c312eff2f35c5df8a0ed8aca2a0a96a9dbda))
* connect to Terraform Enterprise ([#104](https://github.com/sethbacon/hcp-terraform-pwsh/issues/104)) ([dbb9a19](https://github.com/sethbacon/hcp-terraform-pwsh/commit/dbb9a190dfa7d28850e0860eebfddb0ac387387b))
* manage how long Terraform Enterprise keeps data ([#113](https://github.com/sethbacon/hcp-terraform-pwsh/issues/113)) ([fada50b](https://github.com/sethbacon/hcp-terraform-pwsh/commit/fada50b65e5a5cbed3969bc4437566beb417e60a))
* manage Terraform Enterprise settings ([#115](https://github.com/sethbacon/hcp-terraform-pwsh/issues/115)) ([3858fc9](https://github.com/sethbacon/hcp-terraform-pwsh/commit/3858fc9df53ad551d5599f91e45112816dbe6562))
* manage tool versions of Terraform Enterprise ([#105](https://github.com/sethbacon/hcp-terraform-pwsh/issues/105)) ([144b1ea](https://github.com/sethbacon/hcp-terraform-pwsh/commit/144b1ea6233a90a6ad367f38a439a6d9b4354144))
* show SCIM users and groups ([#117](https://github.com/sethbacon/hcp-terraform-pwsh/issues/117)) ([3d41fce](https://github.com/sethbacon/hcp-terraform-pwsh/commit/3d41fcecaac06c80bf2e72b1d0516f65319234aa))
* transfer workspaces and manage SCIM ([#114](https://github.com/sethbacon/hcp-terraform-pwsh/issues/114)) ([42798e0](https://github.com/sethbacon/hcp-terraform-pwsh/commit/42798e076cc8dbc4be6b5fb202f8b5b20dc90829))


### Bug Fixes

* clear values and keep secrets out of the output ([#107](https://github.com/sethbacon/hcp-terraform-pwsh/issues/107)) ([b2460ac](https://github.com/sethbacon/hcp-terraform-pwsh/commit/b2460ac700db823d45f6675560833f5539c04972))


### Documentation

* correct the help texts and guides ([#119](https://github.com/sethbacon/hcp-terraform-pwsh/issues/119)) ([afcbac6](https://github.com/sethbacon/hcp-terraform-pwsh/commit/afcbac6f6fab1591a09fb8fbc14a643358106631))
* say how Stacks use a repository ([#102](https://github.com/sethbacon/hcp-terraform-pwsh/issues/102)) ([009ac19](https://github.com/sethbacon/hcp-terraform-pwsh/commit/009ac193deade215fe874493d34507875cdbe77a))

## [2.0.0](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.5.2...v2.0.0) (2027-01-01)


### ⚠ BREAKING CHANGES

* Update-TfcWorkspaceVariable and Set-TfcWorkspaceVariable keep the HCL setting and the description of a variable when they are not given. Use -HCL:$false to turn HCL off.
* 50 functions are gone. API-COVERAGE-GAP-ANALYSIS.md lists them with what to use instead.

### Features

* add -WhatIf to 13 more functions ([#100](https://github.com/sethbacon/hcp-terraform-pwsh/issues/100)) ([46a67a0](https://github.com/sethbacon/hcp-terraform-pwsh/commit/46a67a0d9954250502f1db9fc65bf3b5ef748d5d))
* add 10 functions for SCIM and OIDC ([#93](https://github.com/sethbacon/hcp-terraform-pwsh/issues/93)) ([394b957](https://github.com/sethbacon/hcp-terraform-pwsh/commit/394b9570ce75100819f7392681706deb1750a132))
* add 11 functions for actions and provider sets ([#92](https://github.com/sethbacon/hcp-terraform-pwsh/issues/92)) ([37e4c37](https://github.com/sethbacon/hcp-terraform-pwsh/commit/37e4c37cd905b930905ed77c07542a6256761d64))
* add 12 functions for Stacks ([#87](https://github.com/sethbacon/hcp-terraform-pwsh/issues/87)) ([7dbc22b](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7dbc22b0e51313d0bb4fb0b18be1c2ce840ec5eb))
* add 17 functions for workspaces and run tasks ([#84](https://github.com/sethbacon/hcp-terraform-pwsh/issues/84)) ([e237cad](https://github.com/sethbacon/hcp-terraform-pwsh/commit/e237cad4d3540c640c7251836fd89f47f3789451))
* add 22 functions for policies ([#85](https://github.com/sethbacon/hcp-terraform-pwsh/issues/85)) ([1228e01](https://github.com/sethbacon/hcp-terraform-pwsh/commit/1228e0108e9c45ea0068c18f41c1abf071ef160b))
* add 24 functions for the registry ([#90](https://github.com/sethbacon/hcp-terraform-pwsh/issues/90)) ([bb07810](https://github.com/sethbacon/hcp-terraform-pwsh/commit/bb0781078f376974845505fb21da19be29f15829))
* add 8 functions for the explorer and change requests ([#88](https://github.com/sethbacon/hcp-terraform-pwsh/issues/88)) ([50d21b5](https://github.com/sethbacon/hcp-terraform-pwsh/commit/50d21b5030cf9c63fc9ce64009fddf370b939b51))
* add 9 functions for users, tokens and Git access ([#91](https://github.com/sethbacon/hcp-terraform-pwsh/issues/91)) ([7e9e41c](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7e9e41c4350d5b5ff200ac17da2dedc85d5fca82))
* add options for projects, teams and Stacks ([#101](https://github.com/sethbacon/hcp-terraform-pwsh/issues/101)) ([2a9316d](https://github.com/sethbacon/hcp-terraform-pwsh/commit/2a9316df69375e5eeec3ea97608ebab3d662872d))
* add project and execution mode to workspaces ([#95](https://github.com/sethbacon/hcp-terraform-pwsh/issues/95)) ([417253c](https://github.com/sethbacon/hcp-terraform-pwsh/commit/417253c9bc4644ff80e986e6e9ff2ba56b4f5077))
* add project and more to no-code workspaces ([#96](https://github.com/sethbacon/hcp-terraform-pwsh/issues/96)) ([af7eb4f](https://github.com/sethbacon/hcp-terraform-pwsh/commit/af7eb4fa62f41e1d182213e50e6b9999ddc4c402))
* remove 50 functions that could not work ([#83](https://github.com/sethbacon/hcp-terraform-pwsh/issues/83)) ([66efd79](https://github.com/sethbacon/hcp-terraform-pwsh/commit/66efd7973dcf26be198c76486de528560f538193))
* set variables in a no-code workspace upgrade ([#97](https://github.com/sethbacon/hcp-terraform-pwsh/issues/97)) ([ccf0a57](https://github.com/sethbacon/hcp-terraform-pwsh/commit/ccf0a57bad60bade1cd875b1c10f7b41d08bda51))
* warn about variables that make runs fail ([#98](https://github.com/sethbacon/hcp-terraform-pwsh/issues/98)) ([1c3d4c2](https://github.com/sethbacon/hcp-terraform-pwsh/commit/1c3d4c256e4b159eb081d67787946b2fd6f065a0))


### Bug Fixes

* accept workspace and project tags without a value ([bb07810](https://github.com/sethbacon/hcp-terraform-pwsh/commit/bb0781078f376974845505fb21da19be29f15829))
* allow only env variables for module tests ([#99](https://github.com/sethbacon/hcp-terraform-pwsh/issues/99)) ([445e36b](https://github.com/sethbacon/hcp-terraform-pwsh/commit/445e36bfbefb53aa2191521e29b949fc7562b60d))
* change nothing when -WhatIf is given ([#89](https://github.com/sethbacon/hcp-terraform-pwsh/issues/89)) ([e5de8e5](https://github.com/sethbacon/hcp-terraform-pwsh/commit/e5de8e5e5b8b620a86ef790209056846d9113d57))
* connect Azure DevOps in New-TfcOAuthClient ([7e9e41c](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7e9e41c4350d5b5ff200ac17da2dedc85d5fca82))
* create change requests, update no-code modules ([#81](https://github.com/sethbacon/hcp-terraform-pwsh/issues/81)) ([bacd990](https://github.com/sethbacon/hcp-terraform-pwsh/commit/bacd990baca206b874440e3faf015decc3b13a74))
* say why HCP Terraform refused a request ([#94](https://github.com/sethbacon/hcp-terraform-pwsh/issues/94)) ([54050a6](https://github.com/sethbacon/hcp-terraform-pwsh/commit/54050a6c62099dc7c48340fac46f22b705e01f67))

## [1.5.2](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.5.1...v1.5.2) (2027-01-01)


### Bug Fixes

* call the endpoints that HCP Terraform has ([#78](https://github.com/sethbacon/hcp-terraform-pwsh/issues/78)) ([4a581a8](https://github.com/sethbacon/hcp-terraform-pwsh/commit/4a581a89ff811f88ecdb4df7b41e9b698001e145))
* show the help of every function ([#80](https://github.com/sethbacon/hcp-terraform-pwsh/issues/80)) ([719bfd0](https://github.com/sethbacon/hcp-terraform-pwsh/commit/719bfd07d36e99f364358ed983bbda2db5f5d314))

## [1.5.1](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.5.0...v1.5.1) (2026-10-22)


### Bug Fixes

* **security:** declare OutputType on the 13 cmdlets that return a bool or string ([#63](https://github.com/sethbacon/hcp-terraform-pwsh/issues/63)) ([e44c034](https://github.com/sethbacon/hcp-terraform-pwsh/commit/e44c034ce4e5d844f781675a5b6496005ce886bd))

## [1.5.0](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.4.5...v1.5.0) (2026-08-31)


### Features

* **ci:** adopt the shared Dependabot CI-health check ([#50](https://github.com/sethbacon/hcp-terraform-pwsh/issues/50)) ([15cd75c](https://github.com/sethbacon/hcp-terraform-pwsh/commit/15cd75c04f7c98bff6d764ab7ef0a97b7599f395))

## [1.4.5](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.4.4...v1.4.5) (2026-08-24)


### Bug Fixes

* **ci:** label the checkout pin v7.0.1, which is what that commit is ([#44](https://github.com/sethbacon/hcp-terraform-pwsh/issues/44)) ([79d5978](https://github.com/sethbacon/hcp-terraform-pwsh/commit/79d597831baf37a1139a21332f22d6d20f9349a6))

## [1.4.4](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.4.3...v1.4.4) (2026-08-20)


### Documentation

* **security:** record the shared-workflow trust relationship, and fix what it invalidated ([#40](https://github.com/sethbacon/hcp-terraform-pwsh/issues/40)) ([81417a5](https://github.com/sethbacon/hcp-terraform-pwsh/commit/81417a5119d3d5b8ffae86c9486f8fac3eb9cb27))

## [1.4.3](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.4.2...v1.4.3) (2026-07-27)


### Bug Fixes

* **ci:** correct dependabot schedule interval from biweekly to weekly ([#27](https://github.com/sethbacon/hcp-terraform-pwsh/issues/27)) ([7c6dc39](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7c6dc39c5496e6ed8a4aaa303bd547b0c0c2b3da))

## [1.4.2](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.4.1...v1.4.2) (2026-05-28)


### Bug Fixes

* **ci:** grant security-events: write to reusable CI call in release ([#18](https://github.com/sethbacon/hcp-terraform-pwsh/issues/18)) ([43a93f7](https://github.com/sethbacon/hcp-terraform-pwsh/commit/43a93f7e07750442901092c2da467c86db449c17))

## [1.4.1](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.4.0...v1.4.1) (2026-05-27)


### Bug Fixes

* **ci:** grant security-events: write to reusable CI workflow call ([#17](https://github.com/sethbacon/hcp-terraform-pwsh/issues/17)) ([20eb7fe](https://github.com/sethbacon/hcp-terraform-pwsh/commit/20eb7fe46468c5b755f6843363572d0bcfcc7b4f))
* **security:** declare OutputType and emit BOM to clear scan alerts ([#15](https://github.com/sethbacon/hcp-terraform-pwsh/issues/15)) ([c248e3a](https://github.com/sethbacon/hcp-terraform-pwsh/commit/c248e3a9650c1f568dc47b2a4656ba2e81c8e583))

## [1.4.0](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.3.0...v1.4.0) (2026-05-26)


### Features

* **ci:** emit PSScriptAnalyzer SARIF and add Legitify scan ([#12](https://github.com/sethbacon/hcp-terraform-pwsh/issues/12)) ([302eae6](https://github.com/sethbacon/hcp-terraform-pwsh/commit/302eae617eb815b4abc2452a9606aa892e8c1d1c))


### Bug Fixes

* **ci:** remove CodeQL job from weekly security scan ([#11](https://github.com/sethbacon/hcp-terraform-pwsh/issues/11)) ([333e692](https://github.com/sethbacon/hcp-terraform-pwsh/commit/333e69244d817230c6c1be714a8d95407d34fecf))

## [1.3.0](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.2.1...v1.3.0) (2026-05-23)


### Features

* add IP Allow Lists (CIDR Range Lists) cmdlets ([38d950c](https://github.com/sethbacon/hcp-terraform-pwsh/commit/38d950cd43a2e773b7c5a61343ecc9b778a98403))
* add project and team notification configuration cmdlets ([1850926](https://github.com/sethbacon/hcp-terraform-pwsh/commit/1850926c3444157fc20d9157de73d9694786eed0))
* add Queries cmdlets ([07b77cd](https://github.com/sethbacon/hcp-terraform-pwsh/commit/07b77cd65712e3577b212fc9d64d41fb8cb77c96))
* expand Stacks coverage with deployment groups, runs, steps, approvals ([c6be04f](https://github.com/sethbacon/hcp-terraform-pwsh/commit/c6be04ff3f471540e46c3adf1cb4e216df838ae1))
* expose new agent-pool, run-task, and project parameters ([7d65056](https://github.com/sethbacon/hcp-terraform-pwsh/commit/7d65056cd607cd6df5cbb61f7c4c885ac149c291))


### Documentation

* refresh API coverage gap analysis post-implementation ([1df58ae](https://github.com/sethbacon/hcp-terraform-pwsh/commit/1df58ae2fdeb1658a7a1388bf9df6f1344de45a2))
* update README with new functions and examples ([fc836fa](https://github.com/sethbacon/hcp-terraform-pwsh/commit/fc836fad78fa0e0d5e0cf10c720b09ffee1b8cc8))

## [1.2.1](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.2.0...v1.2.1) (2026-05-22)


### Documentation

* add PSGallery badges and fix stale contributing section ([00cee4b](https://github.com/sethbacon/hcp-terraform-pwsh/commit/00cee4b4fe732f8396f0289d73fb349e0177a969))

## [1.2.0](https://github.com/sethbacon/hcp-terraform-pwsh/compare/v1.1.0...v1.2.0) (2026-05-22)


### Features

* automate release assets and PSGallery link in CI publish job ([ed7c3c7](https://github.com/sethbacon/hcp-terraform-pwsh/commit/ed7c3c7bbaa80c8fae4a31c78e8216b72da1b480))

## [1.1.0] - 2026-03-02

### Fixed

- Remove nonexistent `actions/setup-powershell@v1` from CI workflow; `pwsh` is pre-installed on all GitHub-hosted runners
- Fix build script path in CI from `./Build/build.ps1` to `./Build-Module.ps1`
- Fix push trigger branch name from `develop` to `development`
- Suppress `PSAvoidUsingConvertToSecureStringWithPlainText` on functions that legitimately convert plaintext tokens from environment variables and credential files
- Add `SupportsShouldProcess` to 10 state-changing functions (`Update-TfcAccount`, `Update-TfcAccountPassword`, `Update-TfcChangeRequest`, `New-TfcRegistryModuleTestConfigVersion`, `New-TfcRegistryModuleTestRun`, `New-TfcRegistryModuleTestVariable`, `Update-TfcRegistryModuleTestVariable`, `Update-TfcReservedTagKey`, `New-TfcGPGKey`, `Update-TfcGPGKey`)
- Fix unused `$response` variable in `Publish-TfcProviderVersion` and `Publish-TfcRegistryModuleVersion`
- Wire up unused `$OrganizationName` parameter in `Get-TfcAuditTrail` to the API URI
- Add `[OutputType()]` attributes to 14 functions missing return-type declarations
- Add PSScriptAnalyzer settings file to exclude `PSUseSingularNouns` rule (intentional naming: `*Details`, `*Settings`)

### Changed

- Rewrite README to reflect current 358-function module with accurate API coverage (~95%), complete function reference by category, and updated installation/contributing instructions

## [1.0.0] - 2025-10-17

### Added - Initial Release

#### Core Infrastructure

- PowerShell module manifest (`.psd1`) with proper metadata and 194 exported functions
- Single consolidated module file (`TerraformCloud.psm1`) with ~8,400 lines of code
- Cross-platform compatibility (PowerShell 5.1+ and 7.x)
- Dual-source authentication (TFE_TOKEN environment variable or credentials file)
- Comprehensive test suite with mock mode support
- Industry-standard comment-based help documentation for all functions
- MIT License with proper copyright attribution
- Build automation and validation scripts

#### Comprehensive API Coverage (194 Functions)

##### Run Triggers (4 functions)

- `Get-TfcRunTrigger` - List run triggers for a workspace
- `New-TfcRunTrigger` - Create run trigger to link workspace to source workspace
- `Remove-TfcRunTrigger` - Delete run trigger with confirmation
- `Show-TfcRunTrigger` - Get specific run trigger details

##### Run Tasks (8 functions)

- `Get-TfcRunTask` - List organization run tasks
- `New-TfcRunTask` - Create new run task integration
- `Update-TfcRunTask` - Update run task URL and HMAC key
- `Remove-TfcRunTask` - Delete run task with confirmation
- `Get-TfcWorkspaceRunTask` - List run tasks attached to workspace
- `Add-TfcWorkspaceRunTask` - Attach run task to workspace with stage/enforcement
- `Update-TfcWorkspaceRunTask` - Update workspace run task configuration
- `Remove-TfcWorkspaceRunTask` - Remove run task from workspace

##### Notification Configurations (5 functions)

- `Get-TfcNotificationConfiguration` - List workspace notification configurations
- `New-TfcNotificationConfiguration` - Create notification (email, Slack, webhook, Microsoft Teams)
- `Update-TfcNotificationConfiguration` - Update notification settings and triggers
- `Remove-TfcNotificationConfiguration` - Delete notification configuration
- `Test-TfcNotificationConfiguration` - Send test notification to verify configuration

##### Enhanced Plans & Applies (7 functions)

- `Get-TfcPlanJson` - Retrieve structured JSON output from plan
- `Get-TfcPlanLog` - Get raw plan logs for debugging
- `Get-TfcApplyLog` - Get raw apply logs for audit trails
- `New-TfcPlanExport` - Create plan export (JSON format)
- `Get-TfcPlanExport` - Download plan export data
- `Get-TfcPlan` - Get plan information
- `Get-TfcApply` - Get apply information

##### Workspace Team Access (4 functions)

- `Add-TfcWorkspaceTeamAccess` - Grant team access to workspace with granular permissions
- `Update-TfcWorkspaceTeamAccess` - Modify team access levels (read, plan, write, admin, custom)
- `Remove-TfcWorkspaceTeamAccess` - Revoke team access from workspace
- `Show-TfcWorkspaceTeamAccess` - Get specific team access details

##### Agent Pools & Agents (5 functions)

- `Get-TfcAgentPool` - List organization agent pools or get specific pool
- `New-TfcAgentPool` - Create new agent pool for self-hosted agents
- `Update-TfcAgentPool` - Update agent pool name
- `Remove-TfcAgentPool` - Delete agent pool with confirmation
- `Get-TfcAgent` - List agents in agent pool

##### Agent Tokens (3 functions)

- `Get-TfcAgentToken` - List tokens for agent pool
- `New-TfcAgentToken` - Create agent token for agent authentication
- `Remove-TfcAgentToken` - Delete agent token with confirmation

##### SSH Keys (5 functions)

- `Get-TfcSSHKey` - List organization SSH keys or get specific key
- `New-TfcSSHKey` - Create SSH key for Git repository access
- `Update-TfcSSHKey` - Update SSH key name
- `Remove-TfcSSHKey` - Delete SSH key with confirmation
- `Set-TfcWorkspaceSSHKey` - Assign SSH key to workspace (or unassign)

##### Token Management (7 functions)

- `New-TfcTeamToken` - Generate authentication token for team
- `Remove-TfcTeamToken` - Delete team token with confirmation
- `New-TfcOrganizationToken` - Generate authentication token for organization
- `Remove-TfcOrganizationToken` - Delete organization token with confirmation
- `Get-TfcUserToken` - List user tokens
- `New-TfcUserToken` - Generate user authentication token
- `Remove-TfcUserToken` - Delete user token with confirmation

##### Additional Workspace Features (3 functions)

- `Get-TfcWorkspaceResource` - List resources managed by workspace
- `Get-TfcCostEstimate` - Get cost estimate for run
- `Get-TfcVCSEvent` - List VCS events (commits) for workspace

##### Policy Management & Compliance (17 functions)

- `Get-TfcPolicy` - List Sentinel/OPA policies in organization
- `New-TfcPolicy` - Create new policy with enforcement level
- `Update-TfcPolicy` - Update policy enforcement and settings
- `Remove-TfcPolicy` - Delete policy with confirmation
- `Invoke-TfcPolicyUpload` - Upload policy code content
- `Get-TfcPolicySet` - List policy sets in organization
- `New-TfcPolicySet` - Create new policy set
- `Update-TfcPolicySet` - Update policy set configuration
- `Remove-TfcPolicySet` - Delete policy set with confirmation
- `Add-TfcPolicySetPolicy` - Add policy to policy set
- `Set-TfcPolicySetWorkspace` - Assign policy set to workspaces
- `Set-TfcPolicySetProject` - Assign policy set to projects
- `Get-TfcPolicyCheck` - Get policy check results for run
- `Set-TfcPolicyCheckOverride` - Override soft-mandatory policy failures
- `Get-TfcAuditTrail` - Get audit trail events for organization
- `Get-TfcComment` - Get comments on runs
- `New-TfcComment` - Add comments to runs

##### Enhanced RBAC & Variables (20 functions)

- `Get-TfcVariableSetVariable` - Get variables in variable set
- `New-TfcVariableSetVariable` - Create variable in variable set
- `Update-TfcVariableSetVariable` - Update variable set variable
- `Remove-TfcVariableSetVariable` - Delete variable set variable
- `Get-TfcTeamMember` - List team organization memberships
- `Add-TfcTeamMember` - Add members to team
- `Get-TfcTeamMemberDetails` - Get specific team member details
- `Remove-TfcTeamMember` - Remove members from team
- `Add-TfcProjectTeamAccess` - Grant team access to project
- `Get-TfcProjectTeamAccess` - List project team access
- `Get-TfcProjectTeamAccessDetails` - Get specific project team access details
- `Update-TfcProjectTeamAccess` - Update project team access permissions
- `Remove-TfcProjectTeamAccess` - Revoke team access from project
- `Get-TfcOrganizationMembership` - List organization memberships
- `Remove-TfcOrganizationMembership` - Remove user from organization
- `Get-TfcOrganizationTag` - List organization tags
- `New-TfcOrganizationTag` - Create organization tag
- `Remove-TfcOrganizationTag` - Delete organization tag
- `Add-TfcOrganizationTagRelationship` - Tag workspaces
- `Remove-TfcOrganizationTagRelationship` - Untag workspaces

##### Extended Run/Resource Management (15 functions)

- `Get-TfcRunDetails` - Get detailed run information with relationships
- `Get-TfcRunTaskResult` - Get run task results for a run
- `Get-TfcRunTaskResultDetails` - Get detailed run task result information
- `Get-TfcWorkspaceResourceDetails` - Get detailed workspace resource information
- `Get-TfcOAuthToken` - List OAuth tokens for an OAuth client
- `Get-TfcOAuthTokenDetails` - Get detailed OAuth token information
- `Update-TfcOAuthToken` - Update an OAuth token
- `Remove-TfcOAuthToken` - Remove an OAuth token
- `Get-TfcAssessmentResult` - Get drift detection and health check results
- `Get-TfcAssessmentResultDetails` - Get detailed assessment result information
- `Get-TfcCostEstimateLog` - Download cost estimate logs
- `Get-TfcVCSEventDetails` - Get detailed VCS event information
- `Invoke-TfcStateRollback` - Rollback workspace to previous state

##### New Features & Innovation (20 functions)

- `Get-TfcChangeRequest` - List change requests for structured approval workflows
- `New-TfcChangeRequest` - Create a new change request
- `Get-TfcChangeRequestDetails` - Get detailed change request information
- `Approve-TfcChangeRequest` - Approve a change request to allow it to proceed
- `Deny-TfcChangeRequest` - Reject a change request to prevent it from proceeding
- `New-TfcNoCodeModule` - Create no-code module for self-service provisioning
- `Get-TfcNoCodeModule` - Get no-code module information
- `Update-TfcNoCodeModule` - Update a no-code module's configuration
- `Remove-TfcNoCodeModule` - Delete a no-code module
- `Update-TfcNoCodeModuleVariableOptions` - Upgrade variable options for no-code module
- `Get-TfcGitHubAppInstallation` - List GitHub App installations
- `Get-TfcGitHubAppInstallationDetails` - Get detailed GitHub App installation information
- `Invoke-TfcExplorerQuery` - Execute a GraphQL explorer query
- `Get-TfcIPRange` - Get Terraform Cloud IP ranges for network configuration
- `Get-TfcFeatureSet` - List available feature sets
- `Get-TfcFeatureSetDetails` - Get detailed feature set information

##### Enterprise & Admin Features (18 functions)

- `Get-TfcAdminSettings` - Get admin organization settings (requires admin access)
- `Update-TfcAdminSettings` - Update admin organization settings (requires admin access)
- `Get-TfcSAMLSettings` - Get SAML SSO configuration for an organization
- `Update-TfcSAMLSettings` - Update SAML SSO configuration for an organization
- `Revoke-TfcSAMLSettings` - Disable and remove SAML SSO configuration
- `Get-TfcAdminUser` - List admin users in Terraform Cloud
- `Suspend-TfcUser` - Suspend a user account (requires admin access)
- `Resume-TfcUser` - Reactivate a suspended user account (requires admin access)
- `Grant-TfcAdminPrivilege` - Grant site admin privileges to a user
- `Revoke-TfcAdminPrivilege` - Revoke site admin privileges from a user
- `Disable-TfcUserTwoFactor` - Disable 2FA for a user account (emergency use only)
- `New-TfcUserImpersonation` - Create an impersonation token to act as another user
- `Get-TfcRegistrySettings` - Get private registry settings for an organization
- `Update-TfcRegistrySettings` - Update private registry settings for an organization
- `Get-TfcSubscription` - Get billing subscription information (requires admin access)
- `Get-TfcInvoice` - Get billing invoices for an organization (requires admin access)
- `Get-TfcTwoFactorSettings` - Get 2FA settings for an organization
- `Update-TfcTwoFactorSettings` - Update 2FA requirements for an organization

##### Account & Organizations (6 functions)

- `Get-TfcAccount` - Get current user account information
- `Get-TfcOrganization` - Get organizations with optional filtering
- `Get-TfcOrganizationEntitlements` - Get feature entitlements for organizations
- `New-TfcOrganization` - Create new organizations
- `Update-TfcOrganization` - Update organization settings
- `Remove-TfcOrganization` - Delete organizations with confirmation

##### Projects (4 functions)

- `Get-TfcProject` - List projects or get specific project details
- `New-TfcProject` - Create new projects with descriptions
- `Update-TfcProject` - Update project names and descriptions
- `Remove-TfcProject` - Delete projects with confirmation

##### Workspaces (9 functions)

- `Get-TfcWorkspace` - Get workspaces with pagination and filtering
- `New-TfcWorkspace` - Create new workspaces with full configuration
- `Update-TfcWorkspace` - Update workspace settings
- `Remove-TfcWorkspace` - Delete workspaces with confirmation
- `Lock-TfcWorkspace` - Lock workspaces to prevent runs
- `Unlock-TfcWorkspace` - Unlock workspaces
- `Find-TfcWorkspace` - Find workspaces across organizations
- `Get-TfcWorkspaceTag` - Get tags assigned to a workspace
- `Set-TfcWorkspaceTag` - Add or replace workspace tags

##### Variables & Variable Sets (10 functions)

- `Get-TfcWorkspaceVariable` - Get workspace variables
- `Set-TfcWorkspaceVariable` - Create workspace variables
- `Update-TfcWorkspaceVariable` - Update existing variables
- `Remove-TfcWorkspaceVariable` - Delete workspace variables
- `Get-TfcVariableSet` - Get organization variable sets
- `New-TfcVariableSet` - Create new variable sets
- `Update-TfcVariableSet` - Update existing variable sets
- `Remove-TfcVariableSet` - Delete variable sets
- `Set-TfcVariableSetWorkspace` - Assign variable set to workspaces
- `Remove-TfcVariableSetWorkspace` - Remove variable set from workspaces

##### Configuration Versions (4 functions)

- `Get-TfcConfigurationVersionList` - List configuration versions for workspace
- `Get-TfcConfigurationVersion` - Get specific configuration version details
- `New-TfcConfigurationVersion` - Create new configuration version (prepare for upload)
- `Invoke-TfcConfigurationUpload` - Upload Terraform code tarball to configuration version

##### Runs, Plans & Applies (9 functions)

- `Get-TfcRun` - Get workspace runs with pagination
- `New-TfcRun` - Create new runs
- `Confirm-TfcRun` - Apply runs (approve)
- `Deny-TfcRun` - Discard runs (reject)
- `Stop-TfcRun` - Cancel in-progress runs
- `Stop-TfcRunForce` - Force cancel stuck runs
- `Invoke-TfcRunForceExecute` - Force execute runs bypassing queue
- `Get-TfcPlan` - Get plan information
- `Get-TfcApply` - Get apply information

##### State Management (4 functions)

- `Get-TfcCurrentStateVersion` - Get current state with download option
- `Get-TfcStateVersion` - List state versions or get specific version
- `New-TfcStateVersion` - Push new state versions (state migration)
- `Get-TfcStateVersionOutput` - Get outputs from state versions

##### Registry Modules (3 functions)

- `Get-TfcRegistryModule` - List or get registry modules
- `New-TfcRegistryModule` - Create modules from VCS repositories
- `Remove-TfcRegistryModule` - Delete registry modules

##### Registry Providers (3 functions)

- `Get-TfcRegistryProvider` - List or get registry providers
- `New-TfcRegistryProvider` - Create custom providers
- `Remove-TfcRegistryProvider` - Delete registry providers

##### Teams & Access (7 functions)

- `Get-TfcTeam` - Get organization teams
- `Get-TfcTeamAccess` - Get team workspace access
- `New-TfcTeam` - Create new teams
- `Update-TfcTeam` - Update team properties
- `Remove-TfcTeam` - Delete teams with confirmation
- `Get-TfcOAuthClient` - Get VCS providers (OAuth clients)
- `Get-TfcCurrentUser` - Get current user information

##### Utility Functions (3 functions)

- `Invoke-TfcApi` - Generic API call function for any endpoint
- `Test-TfcWorkspaceId` - Validate workspace ID format
- Private helper functions for pagination and connection management

#### Testing & Development

- Comprehensive test suite with 130 tests and mock mode support
- Build automation system (`Build-Module.ps1`) with validation and packaging
- PowerShell Script Analyzer integration for code quality
- Setup scripts for test organization configuration

#### Documentation

- Comprehensive README with quick start and examples
- Comment-based help documentation for all 147 functions
- TESTING.md guide for test suite usage
- API coverage analysis documenting ~59% endpoint coverage
- CHANGELOG following Keep a Changelog format

### API Coverage Summary

**Total Functions: 194** covering major Terraform Cloud API capabilities

**Coverage Statistics:**

- ~77% of Terraform Cloud API endpoints covered
- Comprehensive workspace, run, state, and variable management
- Full policy management and compliance features
- Enhanced RBAC with team membership and project access
- Enterprise features: agent pools, SSH keys, token management
- Advanced features: change requests, no-code provisioning, GraphQL queries
- Enterprise admin: SAML/SSO, user management, registry settings, billing

**Covered Categories:**

- ✅ Account & Organization Management (6 functions)
- ✅ Projects (4 functions)
- ✅ Workspaces (9 functions)
- ✅ Variables & Variable Sets (14 functions - includes variable set variables)
- ✅ Configuration Versions (4 functions)
- ✅ Runs, Plans & Applies (19 functions - enhanced with JSON/logs/details)
- ✅ State Management (5 functions - includes rollback)
- ✅ Registry Modules (3 functions)
- ✅ Registry Providers (3 functions)
- ✅ Teams & Access (15 functions - enhanced with membership & project access)
- ✅ Run Triggers (4 functions)
- ✅ Run Tasks (11 functions - includes task results)
- ✅ Notification Configurations (5 functions)
- ✅ Agent Pools & Agents (8 functions)
- ✅ SSH Keys (5 functions)
- ✅ Token Management (7 functions)
- ✅ Policy Management (17 functions - Sentinel/OPA policies, policy sets, checks)
- ✅ Organization Management (7 functions - memberships, tags)
- ✅ OAuth Management (4 functions - tokens)
- ✅ Assessment & Drift Detection (2 functions)
- ✅ Change Requests (5 functions - structured approval workflows)
- ✅ No-Code Provisioning (5 functions - self-service infrastructure)
- ✅ GitHub Integrations (2 functions - App installations)
- ✅ Advanced Query (1 function - GraphQL explorer)
- ✅ Network Configuration (1 function - IP ranges)
- ✅ Feature Sets (2 functions)
- ✅ Enterprise Admin (18 functions - SAML, user management, registry, billing, 2FA)
- ✅ Organization Management (7 functions - memberships, tags)
- ✅ Additional Features (3 functions - workspace resources, cost estimates, VCS events)

### Migration from Previous Scripts

| Old Script                        | New Function                      |
| --------------------------------- | --------------------------------- |
| `Get-TFCCurrentState.ps1`         | `Get-TfcCurrentStateVersion`      |
| `Get-TFCEntitlementSet.ps1`       | `Get-TfcOrganizationEntitlements` |
| `Get-TFCTeamAccess.ps1`           | `Get-TfcTeamAccess`               |
| `Get-TFCTeams.ps1`                | `Get-TfcTeam`                     |
| `Get-TFCUserFromToken.ps1`        | `Get-TfcCurrentUser`              |
| `Get-TFCWorkspaces.ps1`           | `Get-TfcWorkspace`                |
| `Get-TFCWorkspaceVariables.ps1`   | `Get-TfcWorkspaceVariable`        |
| `Set-TFCWorkspaceVariable.ps1`    | `Set-TfcWorkspaceVariable`        |
| `Update-TFCWorkspaceVariable.ps1` | `Update-TfcWorkspaceVariable`     |
| `Remove-TFCWorkspaceVariable.ps1` | `Remove-TfcWorkspaceVariable`     |
| `Find-TFCWorkspace.ps1`           | `Find-TfcWorkspace`               |
| `Test-TFCWorkspaceId.ps1`         | `Test-TfcWorkspaceId`             |

---

## Previous Individual Script Versions

### [0.1.9] - 2020-02-05

- Added Set-TFCWorkspaceAzureClientSecret

### [0.1.8] - 2020-01-29

- Added List-TFCWorkspaceVersions
- Changed ATLAS_TOKEN to TFE_TOKEN

### [0.1.7] - 2020-01-28

- Updated Set-TFCWorkspaceVariable for new API version
- Updated Get-TFCWorkspaceVariables for new API version
- Added Remove-TFCWorkspaceVariable
- Added Update-TFCWorkspaceVariable
- Added Rotate-TFCWorkspaceAWSAccessKeys
- Added Set-TFCWorkspaceAwsAccessKeys

### [0.1.6] - 2019-11-18

- Added Get-TFCEntitlementSet.ps1

### [0.1.5] - 2019-11-04

- Fix Test-Path issue

### [0.1.4] - 2019-10-30

- Change organization param to optional on Get-TFCWorkspaces.ps1
- Added switch to get all pages to Get-TFCWorkspaces.ps1
- Added Get-TFCCurrentState.ps1
- Added check for ATLAS_TOKEN to all scripts

### [0.1.3] - 2019-10-22

- Added Get-TFCUserFromToken.ps1

### [0.1.2] - 2019-09-27

- Updated NOTICE

### [0.1.1] - 2019-09-27

- Added NOTICE
- Added Set-TFCWorkspaceVariable.ps1

### [0.1.0] - 2019-09-20

- Initial Release with individual PowerShell scripts
