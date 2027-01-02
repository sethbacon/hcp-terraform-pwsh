# HCP Terraform PowerShell Module

[![PSGallery Version](https://img.shields.io/powershellgallery/v/TerraformCloud)](https://www.powershellgallery.com/packages/TerraformCloud)
[![PSGallery Downloads](https://img.shields.io/powershellgallery/dt/TerraformCloud)](https://www.powershellgallery.com/packages/TerraformCloud)
[![CI](https://github.com/sethbacon/hcp-terraform-pwsh/actions/workflows/ci.yml/badge.svg)](https://github.com/sethbacon/hcp-terraform-pwsh/actions/workflows/ci.yml)

A PowerShell module for the APIs of [HCP Terraform](https://developer.hashicorp.com/terraform/cloud-docs/api-docs), which used to be called Terraform Cloud, and [Terraform Enterprise](https://developer.hashicorp.com/terraform/enterprise/api-docs). Provides **568 exported functions** for organizations, workspaces, variables, runs, state management, policies, teams, registry, stacks, IP allowlists, queries, and more.

The module does not cover the whole API. [API-COVERAGE-GAP-ANALYSIS.md](API-COVERAGE-GAP-ANALYSIS.md) lists the endpoints that no function calls, and what to use in place of the functions that version 2.0.0 removed.

## Table of Contents

- [Installation](#installation)
- [Quick Start](#quick-start)
- [Authentication](#authentication)
- [Available Functions](#available-functions)
- [Examples](#examples)
- [Testing](#testing)
- [Contributing](#contributing)
- [License](#license)

## Installation

The module needs PowerShell 7.0 or later, on Windows, Linux or macOS. It does not work in Windows PowerShell 5.1.

### From PowerShell Gallery

```powershell
Install-Module -Name TerraformCloud -Scope CurrentUser
```

### Updates

```powershell
# Show the newest version without installing it
Update-TfcModule -WhatIf

# Install it. The next PowerShell session uses it
Update-TfcModule
```

`Update-TfcModule` takes the new version from where you installed the module, and asks before it installs a new major version,
which can break scripts. It needs PowerShell 7.4 or later. Before that, use `Update-Module TerraformCloud`.

When you load the module in an interactive session, it also says when a newer version is available. It asks the PowerShell
Gallery at most once a day, in the background, and never installs anything by itself. Pipelines do not get the notice. To turn
it off, set `TFC_UPDATE_CHECK`:

```powershell
$env:TFC_UPDATE_CHECK = "false"
```

### Manual Installation

1. Clone this repository
2. Build the module:

```powershell
./Build-Module.ps1 -SkipTests
```

3. Import the module:

```powershell
Import-Module ./Output/TerraformCloud/TerraformCloud.psd1
```

Or copy `Output/TerraformCloud/` to your PowerShell modules directory:

- Windows: `$env:USERPROFILE\Documents\PowerShell\Modules\TerraformCloud\`
- Linux/macOS: `~/.local/share/powershell/Modules/TerraformCloud/`

## Quick Start

```powershell
Import-Module TerraformCloud

# Set your HCP Terraform token
$env:TFE_TOKEN = "your-hcp-terraform-token-here"

# Get your organizations
Get-TfcOrganization

# Get workspaces from an organization
Get-TfcWorkspace -Organization "my-org"

# Find the workspaces whose names contain "app"
Find-TfcWorkspace -WorkspaceName "app" -Organization "my-org"
```

## Authentication

The module supports two authentication methods, checked in order:

### Environment Variable (Recommended)

```powershell
$env:TFE_TOKEN = "your-hcp-terraform-token-here"
```

### Terraform CLI Credentials File

The module automatically reads tokens from `~/.terraform.d/credentials.tfrc.json`:

```json
{
  "credentials": {
    "app.terraform.io": {
      "token": "your-hcp-terraform-token-here"
    }
  }
}
```

With another server, it takes the token of that server.

### Terraform Enterprise and Other Servers

Without these environment variables, the module uses HCP Terraform at `app.terraform.io`:

| Variable | Meaning |
| --- | --- |
| `TFE_ADDRESS` | The address of the server, such as `https://tfe.example.com` |
| `TFE_HOSTNAME` | Its name, such as `tfe.example.com` or `app.eu.terraform.io`. Only used without `TFE_ADDRESS` |
| `TFE_SSL_SKIP_VERIFY` | `true` leaves out the check of the server's certificate. Safer: let your computer trust the certificate |

```powershell
$env:TFE_ADDRESS = "https://tfe.example.com"
$env:TFE_TOKEN = "your-terraform-enterprise-token-here"
Get-TfcOrganization
```

`TFE_TOKEN` is sent to whichever server you choose, so change both together. The module accepts `http` only for a server on the same computer, such as an emulator at `http://localhost:4610`.

#### The System API of Terraform Enterprise

The functions with `TfcSystem` in their names are about the server itself, such as whether it is ready. They use an API with an address and a token of its own. `tfectl admin api-token generate` creates the token on the server.

| Variable | Meaning |
| --- | --- |
| `TFE_SYSTEM_TOKEN` | The token of the system API. The module never sends `TFE_TOKEN` there |
| `TFE_SYSTEM_ADDRESS` | The address of the system API. Without it, it is port 8443 of the server. If yours has no port of its own, use `https://tfe.example.com/platform/admin` |

```powershell
$env:TFE_SYSTEM_TOKEN = "your-system-api-token-here"
Get-TfcSystemReadiness -AllNodes
```

#### What an Identity Provider Has Sent

`Get-TfcSCIMUser` and `Get-TfcSCIMGroup` show the users and groups that an identity provider such as Entra ID or Okta has sent with SCIM. This API accepts only a SCIM token, which the module reads from `TFE_SCIM_TOKEN` and sends nowhere else. It can also change users and groups, so create one only for this with `New-TfcSCIMToken`, or with `New-TfcAdminSCIMToken` for Terraform Enterprise, and keep it secret.

```powershell
$env:TFE_SCIM_TOKEN = "your-scim-token-here"
(Get-TfcSCIMGroup -SCIMConfigurationId "scimconf-abc123" -AllPages).Resources
```

## Available Functions

**568 exported functions** organized across 30+ categories. Use `Get-Help <FunctionName> -Full` for detailed documentation on any function.

Every function that changes something in HCP Terraform has `-WhatIf`, which shows what it would do and sends no change, and `-Confirm`, which asks first. Functions that can do more harm, such as `Remove-TfcWorkspace`, ask without it: add `-Confirm:$false` in a script.

```powershell
Lock-TfcWorkspace -Organization "my-org" -Name "my-workspace" -WhatIf
```

### Account & User Management (20)

`Get-TfcAccount`, `Get-TfcCurrentUser`, `Update-TfcAccount`, `Update-TfcAccountPassword`, `Get-TfcAdminUser`, `Suspend-TfcUser`, `Resume-TfcUser`, `Grant-TfcAdminPrivilege`, `Revoke-TfcAdminPrivilege`, `Disable-TfcUserTwoFactor`, `New-TfcUserImpersonation`, `Stop-TfcUserImpersonation`, `Get-TfcUserToken`, `New-TfcUserToken`, `Remove-TfcUserToken`, `Remove-TfcUser`, `Get-TfcUserMembership`, `Get-TfcSubscription`, `Get-TfcIPRange`, `Get-TfcUser`

### Organizations (32)

`Get-TfcOrganization`, `New-TfcOrganization`, `Update-TfcOrganization`, `Remove-TfcOrganization`, `Get-TfcOrganizationEntitlements`, `Get-TfcOrganizationMembership`, `Get-TfcOrganizationMembershipDetails`, `Invoke-TfcOrganizationMembershipInvite`, `Remove-TfcOrganizationMembership`, `New-TfcOrganizationToken`, `Remove-TfcOrganizationToken`, `Get-TfcOrganizationTag`, `Remove-TfcOrganizationTag`, `Add-TfcOrganizationTagRelationship`, `Remove-TfcOrganizationTagRelationship`, `Add-TfcTagWorkspace`, `Get-TfcOrganizationTeamToken`, `Remove-TfcOrganizationTeamToken`, `Get-TfcOrganizationModuleProducer`, `Get-TfcReservedTagKey`, `New-TfcReservedTagKey`, `Remove-TfcReservedTagKey`, `Update-TfcReservedTagKey`, `Get-TfcOrganizationToken`, `Get-TfcMetricsToken`, `New-TfcMetricsToken`, `Remove-TfcMetricsToken`, `Get-TfcTokenTtlPolicy`, `Set-TfcTokenTtlPolicy`, `Get-TfcRecoverableItem`, `Restore-TfcRecoverableItem`, `Remove-TfcRecoverableItem`

### Workspaces (25)

`Get-TfcWorkspace`, `Show-TfcWorkspace`, `New-TfcWorkspace`, `Update-TfcWorkspace`, `Remove-TfcWorkspace`, `Remove-TfcWorkspaceSafely`, `Lock-TfcWorkspace`, `Unlock-TfcWorkspace`, `Invoke-TfcWorkspaceForceUnlock`, `Find-TfcWorkspace`, `Test-TfcWorkspaceId`, `Get-TfcWorkspaceTag`, `Set-TfcWorkspaceTag`, `Get-TfcWorkspaceResource`, `Remove-TfcWorkspaceVCS`, `Set-TfcWorkspaceSSHKey`, `Move-TfcWorkspaceToProject`, `Get-TfcRemoteStateConsumer`, `Add-TfcRemoteStateConsumer`, `Set-TfcRemoteStateConsumer`, `Remove-TfcRemoteStateConsumer`, `Remove-TfcWorkspaceTag`, `Get-TfcWorkspaceTagBinding`, `Get-TfcWorkspaceEffectiveTagBinding`, `Set-TfcWorkspaceTagBinding`

### Projects (7)

`Get-TfcProject`, `New-TfcProject`, `Update-TfcProject`, `Remove-TfcProject`, `Get-TfcProjectTagBinding`, `Get-TfcProjectEffectiveTagBinding`, `Set-TfcProjectTagBinding`

### Variables & Variable Sets (21)

`Get-TfcWorkspaceVariable`, `Set-TfcWorkspaceVariable`, `Update-TfcWorkspaceVariable`, `Remove-TfcWorkspaceVariable`, `Get-TfcVariableSet`, `Get-TfcVariableSetDetails`, `New-TfcVariableSet`, `Update-TfcVariableSet`, `Remove-TfcVariableSet`, `Get-TfcVariableSetVariable`, `New-TfcVariableSetVariable`, `Update-TfcVariableSetVariable`, `Remove-TfcVariableSetVariable`, `Set-TfcVariableSetWorkspace`, `Remove-TfcVariableSetWorkspace`, `Set-TfcVariableSetProject`, `Remove-TfcVariableSetProject`, `Set-TfcVariableSetStack`, `Remove-TfcVariableSetStack`, `Get-TfcWorkspaceVariableSet`, `Get-TfcProjectVariableSet`

### Runs (18)

`Get-TfcRun`, `Get-TfcRunDetails`, `Show-TfcRun`, `New-TfcRun`, `Confirm-TfcRun`, `Deny-TfcRun`, `Stop-TfcRun`, `Stop-TfcRunForce`, `Stop-TfcRunWithComment`, `Invoke-TfcRunForceExecute`, `Get-TfcRunEvent`, `Get-TfcRunPermission`, `Get-TfcRunTaskStage`, `Get-TfcOrganizationRun`, `Get-TfcRunTrigger`, `New-TfcRunTrigger`, `Remove-TfcRunTrigger`, `Show-TfcRunTrigger`

### Plans & Applies (12)

`Get-TfcPlan`, `Get-TfcPlanJson`, `Get-TfcPlanLog`, `Get-TfcPlanExport`, `New-TfcPlanExport`, `Remove-TfcPlanExport`, `Save-TfcPlanExport`, `Get-TfcApply`, `Get-TfcApplyLog`, `Get-TfcApplyErroredState`, `Get-TfcPlanSanitized`, `Get-TfcPlanJsonSchema`

### Terraform Actions (6)

`Get-TfcTerraformAction`, `Get-TfcTerraformActionDetails`, `Get-TfcTerraformActionFilterOption`, `Get-TfcTerraformActionRunSummary`, `Get-TfcTerraformActionInvocation`, `Get-TfcTerraformActionResourceGroup`

### Configuration Versions (7)

`Get-TfcConfigurationVersionList`, `Get-TfcConfigurationVersion`, `Get-TfcConfigurationVersionIngressAttributes`, `New-TfcConfigurationVersion`, `Invoke-TfcConfigurationUpload`, `Invoke-TfcConfigurationVersionArchive`, `Save-TfcConfigurationVersion`

### State Management (9)

`Get-TfcCurrentStateVersion`, `Get-TfcStateVersion`, `New-TfcStateVersion`, `New-TfcStateVersionJson`, `Get-TfcStateVersionOutput`, `Get-TfcStateVersionOutputDetails`, `Get-TfcStateFile`, `Invoke-TfcStateRollback`, `Get-TfcCurrentStateVersionOutput`

### Teams & Access Control (21)

`Get-TfcTeam`, `Get-TfcTeamDetails`, `New-TfcTeam`, `Update-TfcTeam`, `Remove-TfcTeam`, `Get-TfcTeamAccess`, `Get-TfcTeamMember`, `Add-TfcTeamMember`, `Remove-TfcTeamMember`, `New-TfcTeamToken`, `Remove-TfcTeamToken`, `Show-TfcTeamToken`, `Add-TfcWorkspaceTeamAccess`, `Update-TfcWorkspaceTeamAccess`, `Remove-TfcWorkspaceTeamAccess`, `Show-TfcWorkspaceTeamAccess`, `Get-TfcProjectTeamAccess`, `Get-TfcProjectTeamAccessDetails`, `Add-TfcProjectTeamAccess`, `Update-TfcProjectTeamAccess`, `Remove-TfcProjectTeamAccess`

### SCIM (9)

`Get-TfcSCIMConfiguration`, `New-TfcSCIMConfiguration`, `Enable-TfcSCIMConfiguration`, `Disable-TfcSCIMConfiguration`, `Remove-TfcSCIMConfiguration`, `Get-TfcSCIMToken`, `New-TfcSCIMToken`, `Get-TfcSCIMUser`, `Get-TfcSCIMGroup`

### Policy Management (52)

`Get-TfcPolicy`, `New-TfcPolicy`, `Update-TfcPolicy`, `Remove-TfcPolicy`, `Get-TfcPolicyContent`, `Invoke-TfcPolicyUpload`, `Get-TfcPolicySet`, `Show-TfcPolicySet`, `New-TfcPolicySet`, `Update-TfcPolicySet`, `Remove-TfcPolicySet`, `Add-TfcPolicySetPolicy`, `Remove-TfcPolicySetPolicy`, `Get-TfcPolicySetParameter`, `New-TfcPolicySetParameter`, `Update-TfcPolicySetParameter`, `Remove-TfcPolicySetParameter`, `Set-TfcPolicySetWorkspace`, `Remove-TfcPolicySetWorkspace`, `Set-TfcPolicySetProject`, `Remove-TfcPolicySetProject`, `Get-TfcPolicyCheck`, `Set-TfcPolicyCheckOverride`, `Get-TfcPolicyEvaluationDetails`, `Get-TfcPolicyEvaluationTask`, `Get-TfcPolicyEvaluationTaskDetails`, `Get-TfcPolicySetOutcome`, `Get-TfcPolicySetOutcomeDetails`, `Add-TfcPolicySetWorkspaceExclusion`, `Remove-TfcPolicySetWorkspaceExclusion`, `Add-TfcPolicySetProjectExclusion`, `Remove-TfcPolicySetProjectExclusion`, `Set-TfcPolicySetStack`, `Remove-TfcPolicySetStack`, `Add-TfcPolicySetStackExclusion`, `Remove-TfcPolicySetStackExclusion`, `Add-TfcPolicySetTagSelector`, `Remove-TfcPolicySetTagSelector`, `New-TfcPolicySetVersion`, `Invoke-TfcPolicySetVersionUpload`, `Get-TfcPolicySetVersion`, `Get-TfcTerraformPolicyEvaluation`, `Get-TfcTerraformPolicyEvaluationDetails`, `Set-TfcTerraformPolicyOverride`, `Get-TfcTerraformPolicySetOutcome`, `Get-TfcTerraformPolicySetOutcomeDetails`, `Get-TfcPrewrittenPolicy`, `Get-TfcPrewrittenPolicyFilterOption`, `Get-TfcPrewrittenPolicyDetails`, `Save-TfcPrewrittenPolicy`, `Get-TfcPolicyCheckOutput`, `Update-TfcPolicySetPrewrittenPolicy`

### Registry Modules (13)

`Get-TfcRegistryModule`, `New-TfcRegistryModule`, `Update-TfcRegistryModule`, `Remove-TfcRegistryModule`, `Find-TfcRegistryModule`, `Get-TfcRegistryModuleVersion`, `New-TfcRegistryModuleVersion`, `Remove-TfcRegistryModuleVersion`, `Invoke-TfcRegistryModuleVersionUpload`, `Update-TfcRegistryModuleVersion`, `Get-TfcRegistryModuleVersionDetails`, `Save-TfcRegistryModuleVersion`, `Test-TfcRegistryModuleName`

### Registry Providers (14)

`Get-TfcRegistryProvider`, `New-TfcRegistryProvider`, `Remove-TfcRegistryProvider`, `Find-TfcRegistryProvider`, `Get-TfcRegistryProviderVersion`, `Get-TfcRegistryProviderVersionDetails`, `New-TfcRegistryProviderVersion`, `Remove-TfcRegistryProviderVersion`, `Invoke-TfcRegistryProviderVersionUpload`, `Get-TfcRegistryProviderPlatform`, `New-TfcRegistryProviderPlatform`, `Remove-TfcRegistryProviderPlatform`, `Invoke-TfcRegistryProviderPlatformUpload`, `Get-TfcRegistryProviderPlatformDetails`

### Registry Stack Components (8)

`Get-TfcRegistryComponent`, `Get-TfcRegistryComponentDetails`, `New-TfcRegistryComponent`, `Remove-TfcRegistryComponent`, `Get-TfcRegistryComponentVersion`, `New-TfcRegistryComponentVersion`, `Invoke-TfcRegistryComponentVersionUpload`, `Remove-TfcRegistryComponentVersion`

### Registry Tags (14)

`Get-TfcRegistryModuleTagBinding`, `Set-TfcRegistryModuleTagBinding`, `Get-TfcRegistryModuleVersionTagBinding`, `Set-TfcRegistryModuleVersionTagBinding`, `Get-TfcRegistryProviderTagBinding`, `Set-TfcRegistryProviderTagBinding`, `Get-TfcRegistryProviderVersionTagBinding`, `Set-TfcRegistryProviderVersionTagBinding`, `Add-TfcRegistryTagBinding`, `Get-TfcRegistryTagBindingStatus`, `Get-TfcRegistryComponentTagBinding`, `Set-TfcRegistryComponentTagBinding`, `Get-TfcRegistryComponentVersionTagBinding`, `Set-TfcRegistryComponentVersionTagBinding`

### Registry Module Tests (12)

`Get-TfcRegistryModuleTestRun`, `Get-TfcRegistryModuleTestRunDetails`, `New-TfcRegistryModuleTestRun`, `Stop-TfcRegistryModuleTestRun`, `Stop-TfcRegistryModuleTestRunForce`, `New-TfcRegistryModuleTestConfigVersion`, `Invoke-TfcRegistryModuleTestConfigUpload`, `Get-TfcRegistryModuleTestVariable`, `New-TfcRegistryModuleTestVariable`, `Update-TfcRegistryModuleTestVariable`, `Remove-TfcRegistryModuleTestVariable`, `Get-TfcRegistryModuleTestRunCleanup`

### Run Tasks (21)

`Get-TfcRunTask`, `Get-TfcRunTaskDetails`, `New-TfcRunTask`, `Update-TfcRunTask`, `Remove-TfcRunTask`, `Get-TfcWorkspaceRunTask`, `Add-TfcWorkspaceRunTask`, `Update-TfcWorkspaceRunTask`, `Remove-TfcWorkspaceRunTask`, `Get-TfcRunTaskResultDetails`, `Get-TfcWorkspaceRunTaskDetails`, `Get-TfcRunTaskStageDetails`, `Set-TfcRunTaskStageOverride`, `Get-TfcRunTaskConfig`, `New-TfcRunTaskConfig`, `Update-TfcRunTaskConfig`, `Remove-TfcRunTaskConfig`, `Get-TfcRunTaskIntegration`, `Get-TfcRunTaskWorkspace`, `Get-TfcRunTaskResultOutcome`, `Get-TfcRunTaskResultBody`

### Notification Configurations (10)

`Get-TfcNotificationConfiguration`, `New-TfcNotificationConfiguration`, `Update-TfcNotificationConfiguration`, `Remove-TfcNotificationConfiguration`, `Test-TfcNotificationConfiguration`, `New-TfcProjectNotificationConfiguration`, `Get-TfcProjectNotificationConfiguration`, `New-TfcTeamNotificationConfiguration`, `Get-TfcTeamNotificationConfiguration`, `Get-TfcNotificationConfigurationDetails`

### Agent Pools & Agents (12)

`Get-TfcAgentPool`, `Get-TfcAgentPoolDetails`, `New-TfcAgentPool`, `Update-TfcAgentPool`, `Remove-TfcAgentPool`, `Get-TfcAgent`, `Get-TfcAgentDetails`, `Remove-TfcAgent`, `Get-TfcAgentToken`, `Get-TfcAgentTokenDetails`, `New-TfcAgentToken`, `Remove-TfcAgentToken`

### SSH Keys (6)

`Get-TfcSSHKey`, `New-TfcSSHKey`, `Update-TfcSSHKey`, `Remove-TfcSSHKey`, `Set-TfcWorkspaceSSHKey`, `Get-TfcSSHKeyDetails`

### OAuth & VCS (18)

`Get-TfcOAuthClient`, `Get-TfcOAuthClientDetails`, `New-TfcOAuthClient`, `Update-TfcOAuthClient`, `Remove-TfcOAuthClient`, `Get-TfcOAuthToken`, `Get-TfcOAuthTokenDetails`, `Update-TfcOAuthToken`, `Remove-TfcOAuthToken`, `Add-TfcOAuthClientProject`, `Remove-TfcOAuthClientProject`, `Get-TfcOAuthTokenRepository`, `Get-TfcOAuthTokenVcsOrganization`, `Get-TfcVcsRepository`, `Get-TfcVcsRepositoryDirectory`, `Get-TfcGitHubAppRepository`, `Get-TfcGitHubAppOAuthToken`, `Add-TfcGitHubAppInstallation`

### Stacks & Deployments (46)

**Stacks core:** `Get-TfcStack`, `Get-TfcStackDetails`, `New-TfcStack`, `Update-TfcStack`, `Remove-TfcStack`

**Stack configurations:** `Get-TfcStackConfiguration`, `Invoke-TfcStackFetchLatestVCS`, `Get-TfcStackConfigurationDiagnostic`, `Get-TfcStackConfigurationUploadUrl`, `Save-TfcStackConfigurationSourceBundle`, `New-TfcStackConfiguration`, `Invoke-TfcStackConfigurationUpload`, `Get-TfcStackConfigurationDetails`, `Get-TfcStackConfigurationSummary`

**Stack deployments:** `Get-TfcStackDeployment`

**Deployment groups:** `Get-TfcStackDeploymentGroup`, `Get-TfcStackDeploymentGroupDetails`, `Approve-TfcStackDeploymentGroupPlans`, `Restart-TfcStackDeploymentGroup`, `Get-TfcStackDeploymentGroupSummary`, `Start-TfcStackDeploymentGroup`, `Stop-TfcStackDeploymentGroup`

**Deployment runs:** `Get-TfcStackDeploymentRun`, `Get-TfcStackDeploymentRunDetails`, `Approve-TfcStackDeploymentRunPlans`, `Stop-TfcStackDeploymentRun`

**Deployment steps:** `Get-TfcStackDeploymentStep`, `Get-TfcStackDeploymentStepDetails`, `Get-TfcStackDeploymentStepDiagnostic`, `Get-TfcStackDeploymentStepArtifact`, `Invoke-TfcStackDeploymentStepAdvance`, `Invoke-TfcStackDeploymentStepFail`, `Get-TfcStackDiagnosticDetails`

**Outputs:** `Get-TfcStackPublishedOutput`, `Get-TfcStackOutputConsumer`, `Get-TfcStackOutputSummary`

**States & policies:** `Get-TfcStackPolicyEvaluation`, `Get-TfcStackPolicySetOutcome`, `Get-TfcStackState`, `Get-TfcStackStateDetails`, `Get-TfcStackStateDescription`

**Approvals & drift:** `Get-TfcStackApproval`, `Get-TfcDriftDetection`, `Get-TfcDriftStatus`, `Enable-TfcDriftDetection`, `Disable-TfcDriftDetection`

### HYOK (Hold Your Own Key) (18)

`Get-TfcHYOKConfiguration`, `Get-TfcHYOKConfigurationDetails`, `New-TfcHYOKConfiguration`, `Remove-TfcHYOKConfiguration`, `Test-TfcHYOKConfiguration`, `Test-TfcHYOKConfigurationNew`, `Get-TfcHYOKKeyVersion`, `Get-TfcHYOKKeyVersionDetails`, `Get-TfcHYOKKeyVersionRefresh`, `Revoke-TfcHYOKKeyVersion`, `Get-TfcHYOKEncryptedDataKey`, `New-TfcOIDCConfiguration`, `Get-TfcOIDCConfiguration`, `Remove-TfcOIDCConfiguration`, `Update-TfcHYOKConfiguration`, `Revoke-TfcHYOKConfiguration`, `Remove-TfcHYOKKeyVersion`, `Update-TfcOIDCConfiguration`

### Assessments & Drift Detection (5)

`Get-TfcAssessmentResult`, `Get-TfcAssessmentResultDetails`, `Get-TfcAssessmentResultJsonOutput`, `Get-TfcAssessmentResultJsonSchema`, `Get-TfcAssessmentResultLog`

### Change Requests (4)

`Get-TfcChangeRequest`, `Get-TfcChangeRequestDetails`, `New-TfcChangeRequest`, `Close-TfcChangeRequest`

### No-Code Provisioning (8)

`Get-TfcNoCodeModule`, `New-TfcNoCodeModule`, `Update-TfcNoCodeModule`, `Remove-TfcNoCodeModule`, `New-TfcNoCodeWorkspace`, `Get-TfcNoCodeWorkspaceUpgrade`, `Invoke-TfcNoCodeWorkspaceUpgrade`, `Confirm-TfcNoCodeWorkspaceUpgrade`

### Provider Sets (11)

`Get-TfcProviderSet`, `Get-TfcProviderSetDetails`, `New-TfcProviderSet`, `Update-TfcProviderSet`, `Remove-TfcProviderSet`, `Set-TfcProviderSetProject`, `Remove-TfcProviderSetProject`, `Get-TfcProjectProviderSet`, `Set-TfcProviderSetWorkspace`, `Remove-TfcProviderSetWorkspace`, `Get-TfcWorkspaceProviderSet`

### Cost Estimates (1)

`Get-TfcCostEstimate`

### Comments (2)

`Get-TfcComment`, `New-TfcComment`

### Audit Trail (1)

`Get-TfcAuditTrail`

### GPG Keys (5)

`Get-TfcGPGKey`, `Get-TfcGPGKeyDetails`, `New-TfcGPGKey`, `Update-TfcGPGKey`, `Remove-TfcGPGKey`

### Invoices & Subscriptions (4)

`Get-TfcInvoice`, `Get-TfcNextInvoice`, `Get-TfcOrganizationSubscription`, `Get-TfcFeatureSet`

### Terraform Enterprise (67)

These need the address of a Terraform Enterprise server, and most of them need the token of a site administrator, see [Terraform Enterprise and Other Servers](#terraform-enterprise-and-other-servers).

`Get-TfcToolVersion`, `New-TfcToolVersion`, `Update-TfcToolVersion`, `Remove-TfcToolVersion`, `Get-TfcAdminOrganization`, `Update-TfcAdminOrganization`, `Remove-TfcAdminOrganization`, `Get-TfcAdminRegistryConsumer`, `Set-TfcAdminRegistryConsumer`, `Get-TfcAdminWorkspace`, `Remove-TfcAdminWorkspace`, `Get-TfcAdminRun`, `Stop-TfcAdminRun`, `Get-TfcAdminUserToken`, `Remove-TfcAdminUserToken`, `Grant-TfcSiteAuditor`, `Revoke-TfcSiteAuditor`, `Get-TfcDataRetentionPolicy`, `Set-TfcDataRetentionPolicy`, `Remove-TfcDataRetentionPolicy`, `Remove-TfcBackingData`, `Restore-TfcBackingData`, `New-TfcWorkspaceTransfer`, `Get-TfcWorkspaceTransfer`, `Resume-TfcWorkspaceTransfer`, `Stop-TfcWorkspaceTransfer`, `Get-TfcAdminSCIMSettings`, `Enable-TfcAdminSCIM`, `Update-TfcAdminSCIMSettings`, `Disable-TfcAdminSCIM`, `Get-TfcAdminSCIMGroup`, `Get-TfcAdminSCIMToken`, `New-TfcAdminSCIMToken`, `Remove-TfcAdminSCIMToken`, `Get-TfcAdminTeamSCIMGroup`, `Add-TfcAdminTeamSCIMGroup`, `Update-TfcAdminTeamSCIMGroup`, `Remove-TfcAdminTeamSCIMGroup`, `Get-TfcAdminSettings`, `Update-TfcAdminGeneralSettings`, `Update-TfcAdminCostEstimationSettings`, `Update-TfcAdminSAMLSettings`, `Update-TfcAdminSMTPSettings`, `Update-TfcAdminTwilioSettings`, `Send-TfcAdminTwilioTest`, `Update-TfcAdminCustomizationSettings`, `Get-TfcAdminSAMLCertificate`, `New-TfcAdminSAMLCertificate`, `Update-TfcAdminSAMLCertificate`, `Remove-TfcAdminSAMLCertificate`, `Test-TfcAdminSAMLCertificate`, `Get-TfcAdminBanner`, `New-TfcAdminBanner`, `Update-TfcAdminBanner`, `Remove-TfcAdminBanner`, `Reset-TfcAdminOIDCKey`, `Clear-TfcAdminOldOIDCKey`, `Test-TfcSystemConnection`, `Get-TfcSystemNode`, `Get-TfcSystemReadiness`, `Get-TfcSystemDiagnostics`, `Get-TfcSystemDrainStatus`, `Get-TfcSystemSupportBundle`, `New-TfcSystemSupportBundle`, `Save-TfcSystemSupportBundle`, `Remove-TfcSystemSupportBundle`, `Get-TfcSystemUsage`

### IP Allow Lists (12)

`Get-TfcIPAllowList`, `New-TfcIPAllowList`, `Get-TfcIPAllowListDetails`, `Update-TfcIPAllowList`, `Remove-TfcIPAllowList`, `Get-TfcIPAllowListRange`, `Add-TfcIPAllowListRange`, `Get-TfcIPAllowListRangeDetails`, `Update-TfcIPAllowListRange`, `Remove-TfcIPAllowListRange`, `Add-TfcIPAllowListAgentPool`, `Remove-TfcIPAllowListAgentPool`

### Queries (4)

`New-TfcQuery`, `Get-TfcQuery`, `Get-TfcQueryDetails`, `Stop-TfcQuery`

### Explorer (8)

`Invoke-TfcExplorerQuery`, `Export-TfcExplorerQuery`, `Get-TfcExplorerView`, `Get-TfcExplorerViewDetails`, `New-TfcExplorerView`, `Update-TfcExplorerView`, `Remove-TfcExplorerView`, `Invoke-TfcExplorerView`

### The Module Itself (1)

`Update-TfcModule`

### Additional (5)

`Get-TfcVCSEvent`, `Get-TfcGitHubAppInstallation`, `Get-TfcGitHubAppInstallationDetails`, `Get-TfcGroupMemberRole`, `Get-TfcGroupMemberRoleDetails`

## Examples

### Working with Organizations

```powershell
# List all organizations
Get-TfcOrganization

# Get a specific organization
Get-TfcOrganization -Name "my-org"

# Get organization entitlements
Get-TfcOrganizationEntitlements -Organization "my-org"
```

### Working with Workspaces

```powershell
# Get all workspaces in an organization
Get-TfcWorkspace -Organization "my-org"

# Get all workspaces (all pages)
Get-TfcWorkspace -Organization "my-org" -AllPages

# Find the workspaces whose names contain "prod"
Find-TfcWorkspace -WorkspaceName "prod" -Organization "my-org"

# Create a new workspace
New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -TerraformVersion "1.5.0"

# Create workspace with auto-apply
New-TfcWorkspace -Organization "my-org" -Name "auto-workspace" -AutoApply -Description "Automated deployment"

# Create a workspace in a project that runs on your own agents
New-TfcWorkspace -Organization "my-org" -Name "agent-workspace" -ProjectId "prj-123" -ExecutionMode agent -AgentPoolId "apool-123"

# Use the execution mode of the project again
Update-TfcWorkspace -Organization "my-org" -Name "agent-workspace" -ExecutionMode inherit

# Clear a value with an empty text
Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -Description ""

# Lock / unlock a workspace
Lock-TfcWorkspace -Organization "my-org" -Name "my-workspace" -Reason "Maintenance"
Unlock-TfcWorkspace -Organization "my-org" -Name "my-workspace"

# Delete a workspace
Remove-TfcWorkspace -Organization "my-org" -Name "old-workspace"
```

### Managing Runs

```powershell
# Get runs for a workspace
Get-TfcRun -WorkspaceId "ws-123"

# Create a new run
New-TfcRun -WorkspaceId "ws-123" -Message "Deploy infrastructure changes"

# Create a destroy run
New-TfcRun -WorkspaceId "ws-123" -IsDestroy -Message "Teardown test environment"

# Plan with another Terraform version and other values, without a way to apply
New-TfcRun -WorkspaceId "ws-123" -PlanOnly -TerraformVersion "1.14.0" -Variables @{ region = "us-east-2"; replicas = 3 }

# List the Terraform actions of a workspace, and run one on its own
Get-TfcTerraformAction -WorkspaceId "ws-123"
New-TfcRun -WorkspaceId "ws-123" -ActionAddress "action.aws_lambda_invoke.example"

# Approve and apply a run
Confirm-TfcRun -RunId "run-abc123" -Comment "Approved by ops team"

# Discard a run
Deny-TfcRun -RunId "run-abc123" -Comment "Changes not approved"

# Cancel a running run
Stop-TfcRun -RunId "run-abc123" -Comment "Emergency cancellation"
```

### Managing Variables

```powershell
# Get all variables in a workspace
Get-TfcWorkspaceVariable -WorkspaceId "ws-1234567890abcdef"

# Set a Terraform variable
Set-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "region" -Value "us-east-1" -Category "terraform"

# HCP Terraform evaluates ${ and %{ in a Terraform variable. Write $${ and %%{ to keep them as text
Set-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "pattern" -Value 'logs-$${name}' -Category "terraform"

# Set a sensitive environment variable
Set-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "API_KEY" -Value "secret" -Category "env" -Sensitive

# Update a variable. What you leave out, such as the description, stays as it is
Update-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "region" -Value "us-west-2"

# Rename a variable
Update-TfcWorkspaceVariable -WorkspaceId "ws-123" -VariableId "var-123" -Key "aws_region"

# Remove a variable
Remove-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "old_variable"
```

### Working with State

```powershell
# Get current state version
Get-TfcCurrentStateVersion -WorkspaceId "ws-123"

# Download current state file
Get-TfcCurrentStateVersion -WorkspaceId "ws-123" -OutputPath "./terraform.tfstate"

# Get outputs from a state version
Get-TfcStateVersionOutput -StateVersionId "sv-abc123"

# Rollback to previous state
Invoke-TfcStateRollback -WorkspaceId "ws-123" -StateVersionId "sv-previous"
```

### Policy Management

```powershell
# List policies in an organization
Get-TfcPolicy -Organization "my-org"

# Create a Sentinel policy with its code
New-TfcPolicy -OrganizationName "my-org" -Name "restrict-regions" -Kind "sentinel" `
    -EnforcementLevel "soft-mandatory" -PolicyCode $sentinelCode

# Replace the code of a policy
Invoke-TfcPolicyUpload -PolicyId "pol-123" -PolicyCode $sentinelCode

# Create a policy set for some workspaces, or for all workspaces with a tag
New-TfcPolicySet -OrganizationName "my-org" -Name "security-policies" -Kind "sentinel" -WorkspaceIds "ws-456"
New-TfcPolicySet -OrganizationName "my-org" -Name "production-policies" -Kind "sentinel" `
    -TagMatchingLogic "any" -TagSelectors @{ key = "env"; value = "prod" }

# Attach more workspaces later
Set-TfcPolicySetWorkspace -PolicySetId "polset-123" -WorkspaceIds @("ws-789")
```

### Run Tasks

```powershell
# Create a run task
New-TfcRunTask -Organization "my-org" -Name "security-scan" -Url "https://scanner.example.com" -HmacKey "secret-key"

# Attach run task to workspace
Add-TfcWorkspaceRunTask -WorkspaceId "ws-123" -RunTaskId "task-123" -Stage "post_plan" -EnforcementLevel "advisory"

# Get the result of a run task
Get-TfcRunTaskResultDetails -TaskResultId "taskrs-abc123"
```

### Notifications

```powershell
# Create Slack notification
New-TfcNotificationConfiguration -WorkspaceId "ws-123" -Name "slack-alerts" `
    -DestinationType "slack" -Url "https://hooks.slack.com/services/XXX" `
    -Triggers @("run:completed", "run:errored")

# Create Microsoft Teams notification
New-TfcNotificationConfiguration -WorkspaceId "ws-123" -Name "teams-alerts" `
    -DestinationType "microsoft-teams" -Url "https://outlook.office.com/webhook/XXX" `
    -Triggers @("run:completed", "run:errored")

# Test notification
Test-TfcNotificationConfiguration -NotificationConfigurationId "nc-123"
```

### Stacks & Drift Detection

```powershell
# List stacks
Get-TfcStack -Organization "my-org"

# Create a stack
New-TfcStack -OrganizationName "my-org" -Name "production-stack"

# Without a repository, upload the configuration yourself
$configuration = New-TfcStackConfiguration -StackId "st-abc123"
$url = (Get-TfcStackConfigurationUploadUrl -StackConfigurationId $configuration.data.id).data.'source-upload-url'
Invoke-TfcStackConfigurationUpload -UploadUrl $url -TarballPath "./stack.tar.gz"

# Fetch the latest config from VCS
Invoke-TfcStackFetchLatestVCS -StackId "stack-abc123"

# Walk the deployment hierarchy
Get-TfcStackDeploymentGroup -StackConfigurationId "stackcfg-abc123"
Get-TfcStackDeploymentRun -StackDeploymentGroupId "sdg-abc123"
Get-TfcStackDeploymentStep -StackDeploymentRunId "sdr-abc123"

# Approve all plans in a deployment group
Approve-TfcStackDeploymentGroupPlans -StackDeploymentGroupId "sdg-abc123"

# Read the outputs and resources of the deployments
$state = Get-TfcStackState -StackId "st-abc123"
Get-TfcStackStateDescription -StackStateId $state.data[0].id

# Enable drift detection
Enable-TfcDriftDetection -WorkspaceId "ws-123"

# Check drift status
Get-TfcDriftStatus -WorkspaceId "ws-123"
```

### IP Allow Lists

```powershell
# Create an allowlist for the agents of selected agent pools
$list = New-TfcIPAllowList -Organization "my-org" -Name "office-network" `
    -EnforcementScope "selected_agent_pools" -Description "Corporate office IPs"

# Add CIDR ranges
Add-TfcIPAllowListRange -IPAllowListId $list.data.id `
    -CidrRange @("192.168.1.0/24", "10.0.0.0/8")

# Associate with self-hosted agent pools
Add-TfcIPAllowListAgentPool -IPAllowListId $list.data.id `
    -AgentPoolId @("apool-abc123")

# List, update, and remove
Get-TfcIPAllowList -Organization "my-org"
Update-TfcIPAllowList -IPAllowListId $list.data.id -Name "branch-offices"
Remove-TfcIPAllowList -IPAllowListId $list.data.id
```

### Queries

```powershell
# Submit an async read-only query against a workspace
$query = New-TfcQuery -WorkspaceId "ws-abc123"

# Poll status
Get-TfcQueryDetails -QueryId $query.data.id

# Cancel a long-running query
Stop-TfcQuery -QueryId $query.data.id
```

### Explorer

```powershell
# Workspaces whose name contains "prod"
Invoke-TfcExplorerQuery -Organization "my-org" -Type "workspaces" `
    -Filter @{ Field = "workspace_name"; Operator = "contains"; Value = "prod" }

# The same as a CSV file, with two of the columns
Export-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -OutputPath "./prod.csv" `
    -Filter @{ Field = "workspace_name"; Operator = "contains"; Value = "prod" } -Field "workspace_name", "drifted"

# Save a query under a name and run it again later
$view = New-TfcExplorerView -Organization "my-org" -Name "Drifted workspaces" -Type "workspaces" `
    -Filter @{ Field = "drifted"; Operator = "is"; Value = "true" }
Invoke-TfcExplorerView -Organization "my-org" -ViewId $view.data.id -AllPages
```

### Registry

```powershell
# Publish a module without a repository
$version = @{ OrganizationName = "my-org"; RegistryName = "private"; Namespace = "my-org"; Name = "vpc"; Provider = "aws"; Version = "1.0.0" }
New-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws"
$new = New-TfcRegistryModuleVersion @version
Invoke-TfcRegistryModuleVersionUpload -UploadUrl $new.data.links.upload -TarballPath "./vpc.tar.gz"

# Warn everybody who uses an old version
Update-TfcRegistryModuleVersion -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" `
    -Status "Deprecated" -Reason "Use version 2"

# Add a tag to several modules, or replace all tags of one
Add-TfcRegistryTagBinding -Type "modules" -Id "mod-abc123", "mod-def456" -TagBindings @{ key = "department"; value = "network" }
Set-TfcRegistryModuleTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -TagBindings @{ key = "environment"; value = "production" }

# Publish a Stack component configuration
$component = New-TfcRegistryComponent -Organization "my-org" -Name "eks-cluster"
$new = New-TfcRegistryComponentVersion -ComponentId $component.data.id -Version "1.0.0"
Invoke-TfcRegistryComponentVersionUpload -UploadUrl $new.data.links.upload -TarballPath "./eks.tar.gz"
```

### Git Connections

```powershell
# Connect Azure DevOps with a personal access token, for two projects only
$token = Read-Host -MaskInput "Token"
$client = New-TfcOAuthClient -Organization "my-org" -ServiceProvider "ado_services" `
    -HttpUrl "https://dev.azure.com" -ApiUrl "https://dev.azure.com" `
    -OAuthTokenString $token -ProjectIds "prj-abc123", "prj-def456"

# Add another project, and replace the token before it expires
Add-TfcOAuthClientProject -OAuthClientId $client.data.id -ProjectIds "prj-ghi789"
Update-TfcOAuthClient -OAuthClientId $client.data.id -OAuthTokenString (Read-Host -MaskInput "New token")
```

### Pagination

```powershell
# Automatic pagination
Get-TfcWorkspace -Organization "my-org" -AllPages

# Manual pagination
Get-TfcWorkspace -Organization "my-org" -PageNumber 2 -PageSize 50
```

### Filters

Lists take the filters of the API, so that you do not have to read everything to find a few entries. `Get-Help <FunctionName> -Parameter *` shows them for each function.

```powershell
# Workspaces with a tag whose current run failed
Get-TfcWorkspace -Organization "my-org" -Tag @{ env = "prod" } -CurrentRunStatus errored -AllPages

# Runs that are not finished, in the whole organization
Get-TfcOrganizationRun -Organization "my-org" -StatusGroup non_final -AllPages
```

### Verbose Output

```powershell
Get-TfcWorkspace -Organization "my-org" -Verbose
```

`-Verbose` and `-Debug` never show your token, or the signed addresses of uploads and downloads.

## Error Handling

```powershell
try {
    Get-TfcWorkspace -Organization "nonexistent-org"
}
catch {
    Write-Error "Failed: $($_.Exception.Message)"
}
```

The message has the status and, when HCP Terraform gives one, the reason:

```text
API call failed: Response status code does not indicate success: 422 (Unprocessable Entity). Name must only contain letters, numbers, dashes, and underscores (HTTP UnprocessableEntity)
```

Common error scenarios handled: authentication failures (401), authorization failures (403), resource not found (404), invalid ID formats, and network connectivity issues.

## Testing

The tests need no token and no network, and they change nothing in HCP Terraform. See [TESTING.md](TESTING.md) for what they check.

```powershell
./Build-Module.ps1 -SkipTests
./Tests/Invoke-AllTests.ps1
```

## Function Reference

For detailed help on any function:

```powershell
Get-Help Get-TfcWorkspace -Full
Get-Help Set-TfcWorkspaceVariable -Examples
Get-Command -Module TerraformCloud
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full development guide including commit conventions, local build workflow, and the automated release process.

## License

This project is licensed under the Apache 2.0 License. See [LICENSE](LICENSE) for details.

## Author

Seth T. Bacon - Copyright (c) 2025-2026
