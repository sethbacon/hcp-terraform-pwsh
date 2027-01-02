# HCP Terraform PowerShell Module - Function Reference

This document describes the 568 public functions of the HCP Terraform PowerShell module. `docs/Update-FunctionReference.ps1` writes it from the help in the source files: change the help there and run the script.

---

## Add-TfcAdminTeamSCIMGroup

**Synopsis:** Connects a team to a group of the identity provider

**Description:** Makes the members of a SCIM group the members of a team. Users who are not in the group lose their place in the team; service accounts
stay. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TeamId** (string): The ID of the team (format: team-xxxxx)
- **SCIMGroupId** (string): The ID of the group. Get-TfcAdminSCIMGroup lists them

**Examples:**

```powershell
Add-TfcAdminTeamSCIMGroup -TeamId "team-abc123" -SCIMGroupId "ef498761-2cc7-4569-9bd9-970a270dbb88"
```

---

## Add-TfcGitHubAppInstallation

**Synopsis:** Links a GitHub App installation to an organization

**Description:** Lets an organization use a GitHub App installation, so that its workspaces and modules can use the repositories.

**Parameters:**

- **OrganizationName** (string): The organization name
- **InstallationId** (string): The ID of the GitHub App installation (format: ghain-xxxxx). Get-TfcGitHubAppInstallation lists them

**Examples:**

```powershell
Add-TfcGitHubAppInstallation -OrganizationName "my-org" -InstallationId "ghain-123"
```

---

## Add-TfcIPAllowListAgentPool

**Synopsis:** Associates agent pools with an IP allowlist

**Description:** Adds one or more agent pools to an IP allowlist so that the allowlist enforces access for those pools

**Parameters:**

- **IPAllowListId** (string): The IP allowlist (CIDR range list) ID
- **AgentPoolId** (string[]): Array of agent pool IDs to associate

**Examples:**

```powershell
Add-TfcIPAllowListAgentPool -IPAllowListId "ial-abc123" -AgentPoolId @("apool-xyz789")
```

---

## Add-TfcIPAllowListRange

**Synopsis:** Adds CIDR ranges to an IP allowlist

**Description:** Adds one or more CIDR ranges to an existing IP allowlist, one request per range

**Parameters:**

- **IPAllowListId** (string): The ID of the IP allowlist
- **CidrRange** (string[]): One or more IPv4 CIDR ranges to add
- **Description** (string): Optional description of the ranges
- **Enabled** (bool): Whether the ranges are enforced (default: true)

**Examples:**

```powershell
Add-TfcIPAllowListRange -IPAllowListId "crl-abc123" -CidrRange "192.168.1.0/24" -Description "Office network"
```

```powershell
Add-TfcIPAllowListRange -IPAllowListId "crl-abc123" -CidrRange @("192.168.1.0/24", "10.0.0.0/8")
```

---

## Add-TfcOAuthClientProject

**Synopsis:** Makes an OAuth client available to projects

**Description:** Adds projects to an OAuth client that is not available to the whole organization. The other projects stay.
Update-TfcOAuthClient -OrganizationScoped $false limits a client to its projects.

**Parameters:**

- **OAuthClientId** (string): The ID of the OAuth client (format: oc-xxxxx)
- **ProjectIds** (string[]): The IDs of the projects (format: prj-xxxxx)

**Examples:**

```powershell
Add-TfcOAuthClientProject -OAuthClientId "oc-123" -ProjectIds "prj-123", "prj-456"
```

---

## Add-TfcOrganizationTagRelationship

**Synopsis:** Adds workspace relationships to a tag

**Description:** Associates one or more workspaces with a specific tag by creating tag-workspace relationships

**Parameters:**

- **TagId** (string): The tag ID
- **WorkspaceIds** (string[]): Array of workspace IDs to associate with the tag

**Examples:**

```powershell
Add-TfcOrganizationTagRelationship -TagId "tag-abc123" -WorkspaceIds @("ws-123", "ws-456")
```

---

## Add-TfcPolicySetPolicy

**Synopsis:** Adds policies to a policy set

**Description:** Attaches one or more policies to a policy set

**Parameters:**

- **PolicySetId** (string): The policy set ID
- **PolicyIds** (string[]): Array of policy IDs to add

**Examples:**

```powershell
Add-TfcPolicySetPolicy -PolicySetId "polset-123" -PolicyIds @("pol-1", "pol-2")
```

---

## Add-TfcPolicySetProjectExclusion

**Synopsis:** Excludes projects from a global policy set

**Description:** HCP Terraform then does not enforce the policy set in the workspaces of these projects.
Show-TfcPolicySet -Include project_exclusions lists them.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **ProjectIds** (string[]): The IDs of the projects

**Examples:**

```powershell
Add-TfcPolicySetProjectExclusion -PolicySetId "polset-123" -ProjectIds "prj-123", "prj-456"
```

---

## Add-TfcPolicySetStackExclusion

**Synopsis:** Excludes Stacks from a policy set

**Description:** HCP Terraform then does not enforce the policy set in these Stacks. Only a policy set of the kind
tfpolicy can have Stacks. Show-TfcPolicySet -Include stack_exclusions lists them.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **StackIds** (string[]): The IDs of the Stacks

**Examples:**

```powershell
Add-TfcPolicySetStackExclusion -PolicySetId "polset-123" -StackIds "st-123", "st-456"
```

---

## Add-TfcPolicySetTagSelector

**Synopsis:** Applies a policy set to workspaces with certain tags

**Description:** Adds tag selectors to a policy set. The tags must exist in the organization, and the policy set needs to know whether one or
all selectors have to match: set that with -TagMatchingLogic of New-TfcPolicySet or Update-TfcPolicySet. A policy set with
tag selectors cannot also have workspaces, projects or Stacks.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **TagSelectors** (hashtable[]): The tags, each a hashtable with key and value. Without a value, a selector matches tags that have only the key
- **Exclude** (switch): Exclude the workspaces with these tags from a global policy set

**Examples:**

```powershell
Add-TfcPolicySetTagSelector -PolicySetId "polset-123" -TagSelectors @{ key = "env"; value = "production" }
```

```powershell
Add-TfcPolicySetTagSelector -PolicySetId "polset-123" -TagSelectors @{ key = "sandbox" } -Exclude
```

---

## Add-TfcPolicySetWorkspaceExclusion

**Synopsis:** Excludes workspaces from a policy set

**Description:** HCP Terraform then does not enforce the policy set in these workspaces.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **WorkspaceIds** (string[]): The IDs of the workspaces

**Examples:**

```powershell
Add-TfcPolicySetWorkspaceExclusion -PolicySetId "polset-123" -WorkspaceIds "ws-123", "ws-456"
```

---

## Add-TfcProjectTeamAccess

**Synopsis:** Adds team access to a project

**Description:** Grants a team access to a project with configurable permission levels including runs, variables, state versions, sentinel mocks, and workspace locking

**Parameters:**

- **ProjectId** (string): The project ID
- **TeamId** (string): The team ID to grant access to
- **Access** (string): Access level ('read', 'write', 'maintain', 'admin', or 'custom')
- **RunsAccess** (string): Custom permission for runs ('read', 'plan', or 'apply'); this and the following ones need the access level 'custom'
- **VariablesAccess** (string): Custom permission for variables ('none', 'read', or 'write')
- **StateVersionsAccess** (string): Custom permission for state versions ('none', 'read-outputs', 'read', or 'write')
- **SentinelMocksAccess** (string): Custom permission for sentinel mocks ('none' or 'read')
- **WorkspaceLockingAccess** (bool): Whether the team may lock and unlock workspaces
- **SettingsAccess** (string): Custom permission for the settings of the project ('read', 'update', or 'delete')
- **TeamsAccess** (string): Custom permission for the teams of the project ('none', 'read', or 'manage')
- **WorkspaceCreateAccess** (bool): Whether the team may create workspaces in the project
- **WorkspaceDeleteAccess** (bool): Whether the team may delete workspaces of the project
- **WorkspaceMoveAccess** (bool): Whether the team may move workspaces into and out of the project
- **RunTasksAccess** (bool): Whether the team may manage the run tasks of the workspaces

**Examples:**

```powershell
Add-TfcProjectTeamAccess -ProjectId "prj-abc123" -TeamId "team-xyz789" -Access "read"
```

---

## Add-TfcRegistryTagBinding

**Synopsis:** Adds tags to several modules, providers or component configurations

**Description:** Adds tags to up to 100 registry entries of the same type, and keeps the other tags. HCP Terraform does this in the background:
Get-TfcRegistryTagBindingStatus tells when it is done.

**Parameters:**

- **Type** (string): The type of the entries: modules, providers or components
- **Id** (string[]): The IDs of the entries
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. At most 30

**Examples:**

```powershell
$job = Add-TfcRegistryTagBinding -Type "modules" -Id "mod-123", "mod-456" -TagBindings @{ key = "department"; value = "network" }
Get-TfcRegistryTagBindingStatus -BulkActionId $job.data.id
```

---

## Add-TfcRemoteStateConsumer

**Synopsis:** Lets other workspaces read the state of a workspace

**Description:** Adds remote state consumers to a workspace and keeps the existing ones. The workspace must not share its state with the
whole organization.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **ConsumerWorkspaceIds** (string[]): The IDs of the workspaces that may read the state

**Examples:**

```powershell
Add-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds "ws-456", "ws-789"
```

---

## Add-TfcTagWorkspace

**Synopsis:** Adds workspaces to a tag

**Description:** Associates one or more workspaces with a specific tag

**Parameters:**

- **TagId** (string): The tag ID
- **WorkspaceIds** (string[]): Array of workspace IDs to add to the tag

**Examples:**

```powershell
Add-TfcTagWorkspace -TagId "tag-abc123" -WorkspaceIds @("ws-abc123", "ws-def456")
```

---

## Add-TfcTeamMember

**Synopsis:** Adds members to a team

**Description:** Adds one or more organization members to a team, by their organization membership IDs or their user names

**Parameters:**

- **TeamId** (string): The team ID
- **OrganizationMembershipIds** (string[]): Array of organization membership IDs to add to the team
- **Usernames** (string[]): The user names to add to the team. The users must have accepted the invitation to the organization

**Examples:**

```powershell
Add-TfcTeamMember -TeamId "team-abc123" -OrganizationMembershipIds @("ou-123", "ou-456")
```

```powershell
Add-TfcTeamMember -TeamId "team-abc123" -Usernames "octocat", "octodog"
```

---

## Add-TfcWorkspaceRunTask

**Synopsis:** Attaches a run task to a workspace

**Description:** Creates a relationship between a run task and a workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **RunTaskId** (string): The run task ID to attach
- **EnforcementLevel** (string): Enforcement level: 'advisory' or 'mandatory'
- **Stage** (string): Stage to run: 'pre_plan', 'post_plan', 'pre_apply', or 'post_apply'
- **Stages** (string[]): When to run the task, in place of -Stage, if it runs more than once

**Examples:**

```powershell
Add-TfcWorkspaceRunTask -WorkspaceId "ws-123" -RunTaskId "task-abc" -EnforcementLevel "mandatory" -Stage "pre_plan"
```

---

## Add-TfcWorkspaceTeamAccess

**Synopsis:** Adds team access to a workspace

**Description:** Grants a team access to a workspace with specified permissions

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **TeamId** (string): The team ID to grant access
- **Access** (string): Access level: 'read', 'plan', 'write', 'admin', or 'custom'
- **Runs** (string): Custom permission for runs: 'read', 'plan', or 'apply'
- **Variables** (string): Custom permission for variables: 'none', 'read', or 'write'
- **StateVersions** (string): Custom permission for state: 'none', 'read', 'read-outputs', or 'write'
- **SentinelMocks** (string): Custom permission for sentinel mocks: 'none' or 'read'
- **WorkspaceLocking** (bool): Custom permission for locking: true or false
- **RunTasks** (bool): Custom permission for run tasks: true or false

**Examples:**

```powershell
Add-TfcWorkspaceTeamAccess -WorkspaceId "ws-123" -TeamId "team-abc" -Access "write"
```

```powershell
Add-TfcWorkspaceTeamAccess -WorkspaceId "ws-123" -TeamId "team-abc" -Access "custom" -Runs "plan" -Variables "read" -StateVersions "read"
```

---

## Approve-TfcStackDeploymentGroupPlans

**Synopsis:** Approves all plans in a stack deployment group

**Description:** Approves all pending plans for the deployments in a deployment group

**Parameters:**

- **StackDeploymentGroupId** (string): The deployment group ID

**Examples:**

```powershell
Approve-TfcStackDeploymentGroupPlans -StackDeploymentGroupId "sdg-abc123"
```

---

## Approve-TfcStackDeploymentRunPlans

**Synopsis:** Approves all plans in a stack deployment run

**Description:** Approves all pending plans for a stack deployment run

**Parameters:**

- **StackDeploymentRunId** (string): The deployment run ID

**Examples:**

```powershell
Approve-TfcStackDeploymentRunPlans -StackDeploymentRunId "sdr-abc123"
```

---

## Clear-TfcAdminOldOIDCKey

**Synopsis:** Deletes old keys that signed workload tokens

**Description:** Terraform Enterprise signs the tokens of dynamic provider credentials with this key. It deletes old
ones 30 days after a change itself, so this is only for a key that somebody else may have. Use Reset-TfcAdminOIDCKey first.
Only for site administrators of Terraform Enterprise.

**Examples:**

```powershell
Clear-TfcAdminOldOIDCKey
```

---

## Close-TfcChangeRequest

**Synopsis:** Archives a change request

**Description:** Archives a change request that is done. You can still see it afterwards.

**Parameters:**

- **ChangeRequestId** (string): The ID of the change request (format: wscr-xxxxx)

**Examples:**

```powershell
Close-TfcChangeRequest -ChangeRequestId "wscr-abc123"
```

---

## Confirm-TfcNoCodeWorkspaceUpgrade

**Synopsis:** Confirms a no-code workspace upgrade

**Description:** Confirms and applies an upgrade for a workspace provisioned from a no-code module

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module (format: ncm-xxxxx)
- **WorkspaceId** (string): The workspace ID
- **UpgradeId** (string): The upgrade ID to confirm
- **Message** (string): A message for the run

**Examples:**

```powershell
Confirm-TfcNoCodeWorkspaceUpgrade -NoCodeModuleId "ncm-abc123" -WorkspaceId "ws-xyz789" -UpgradeId "ncup-def456"
```

---

## Confirm-TfcRun

**Synopsis:** Applies a run

**Description:** Applies a run that is awaiting confirmation

**Parameters:**

- **RunId** (string): The run ID to apply
- **Comment** (string): Optional comment for the apply

**Examples:**

```powershell
Confirm-TfcRun -RunId "run-123" -Comment "Approved by admin"
```

---

## Deny-TfcRun

**Synopsis:** Discards a run

**Description:** Discards a run that is awaiting confirmation

**Parameters:**

- **RunId** (string): The run ID to discard
- **Comment** (string): Optional comment for the discard action

**Examples:**

```powershell
Deny-TfcRun -RunId "run-123" -Comment "Changes not approved"
```

---

## Disable-TfcAdminSCIM

**Synopsis:** Turns SCIM off and resets it

**Description:** Ends the work of the identity provider for the whole server. It also removes the groups of the site administrators and the site
auditors from the settings. To stop it only for a while, use Update-TfcAdminSCIMSettings -Paused $true.
Only for site administrators of Terraform Enterprise.

**Examples:**

```powershell
Disable-TfcAdminSCIM
```

---

## Disable-TfcDriftDetection

**Synopsis:** Disable drift detection for a workspace

**Description:** Turns off the health assessments of a workspace, which include drift detection

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace

**Examples:**

```powershell
Disable-TfcDriftDetection -WorkspaceId "ws-123"
```

---

## Disable-TfcSCIMConfiguration

**Synopsis:** Turns SCIM off for an organization

**Description:** HCP Terraform refuses the requests of the identity provider until SCIM is enabled again. Users, teams and tokens stay.
Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Disable-TfcSCIMConfiguration -Organization "my-org"
```

---

## Disable-TfcUserTwoFactor

**Synopsis:** Disable two-factor authentication for a user

**Description:** Turns off two-factor authentication for a user who has lost access to it. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)

**Examples:**

```powershell
Disable-TfcUserTwoFactor -UserId user-abc123
```

---

## Enable-TfcAdminSCIM

**Synopsis:** Turns SCIM on for Terraform Enterprise

**Description:** Lets an identity provider manage the users and groups of the whole server. SAML sign-on must already be on.
Only for site administrators of Terraform Enterprise.

**Examples:**

```powershell
Enable-TfcAdminSCIM
```

---

## Enable-TfcDriftDetection

**Synopsis:** Enable drift detection for a workspace

**Description:** Turns on the health assessments of a workspace, which include drift detection

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace

**Examples:**

```powershell
Enable-TfcDriftDetection -WorkspaceId "ws-123"
```

---

## Enable-TfcSCIMConfiguration

**Synopsis:** Turns SCIM on for an organization

**Description:** HCP Terraform accepts users and groups from the identity provider again.
Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Enable-TfcSCIMConfiguration -Organization "my-org"
```

---

## Export-TfcExplorerQuery

**Synopsis:** Saves the result of an explorer query as a CSV file

**Description:** Writes all rows of a query to a file, without pages. Invoke-TfcExplorerQuery returns them as objects.
HCP Terraform documents the fields and operators of each type:
https://developer.hashicorp.com/terraform/cloud-docs/api-docs/explorer

**Parameters:**

- **Organization** (string): The organization name
- **Type** (string): The data to query: 'workspaces', 'tf_versions', 'providers' or 'modules'
- **OutputPath** (string): The path of the file to write
- **Filter** (hashtable[]): Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them
- **Sort** (string): Optional field to sort by; a leading hyphen reverses the order
- **Field** (string[]): Optional fields to return instead of all

**Examples:**

```powershell
Export-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -OutputPath "./workspaces.csv"
```

```powershell
Export-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -OutputPath "./drifted.csv" -Filter @{ Field = "drifted"; Operator = "is"; Value = "true" } -Field "workspace_name", "project_name"
```

---

## Find-TfcRegistryModule

**Synopsis:** Search for registry modules

**Description:** Searches the private registry of an organization for modules matching the query

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **Query** (string): Search query string
- **Provider** (string): Filter by provider (e.g., "aws", "azurerm")
- **PageSize** (int): Number of results per page (default: 20)
- **PageNumber** (int): Page number to retrieve (default: 1)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Find-TfcRegistryModule -OrganizationName "my-org" -Query "vpc"
```

```powershell
Find-TfcRegistryModule -OrganizationName "my-org" -Query "vpc" -Provider "aws"
```

---

## Find-TfcRegistryProvider

**Synopsis:** Search for registry providers

**Description:** Searches the private registry of an organization for providers matching the query

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **Query** (string): Search query string
- **PageSize** (int): Number of results per page (default: 20)
- **PageNumber** (int): Page number to retrieve (default: 1)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Find-TfcRegistryProvider -OrganizationName "my-org" -Query "aws"
```

---

## Find-TfcWorkspace

**Synopsis:** Finds the workspaces of an organization by a part of their name

**Description:** Lists the workspaces of an organization whose names contain a text, or the organizations that you can access. It writes text for
reading: in a script, use Get-TfcWorkspace with -Search.

**Parameters:**

- **WorkspaceName** (string): The text to look for. Without it, all workspaces of the organization are listed
- **Organization** (string): The organization to search. Needed unless ListOrganizations is given
- **ListOrganizations** (switch): Switch to list all accessible organizations instead of searching for a workspace

**Examples:**

```powershell
Find-TfcWorkspace -WorkspaceName "my-workspace" -Organization "my-org"
```

```powershell
Find-TfcWorkspace -ListOrganizations
```

---

## Get-TfcAccount

**Synopsis:** Gets the current user account information

**Description:** Retrieves information about the current user account from HCP Terraform

**Examples:**

```powershell
Get-TfcAccount
```

---

## Get-TfcAdminBanner

**Synopsis:** Lists the announcements of Terraform Enterprise

**Description:** Shows the banners of Terraform Enterprise, also those that start later. Only site administrators can do this without -Active.

**Parameters:**

- **Active** (switch): Only what users see now. This does not need a site administrator

**Examples:**

```powershell
Get-TfcAdminBanner
```

```powershell
Get-TfcAdminBanner -Active
```

---

## Get-TfcAdminOrganization

**Synopsis:** Lists all organizations of Terraform Enterprise

**Description:** Shows the organizations of Terraform Enterprise, also those that you are not a member of, with their limits and what they share.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Organization** (string): The name of one organization
- **Search** (string): Only organizations with this text in their name or notification email
- **Name** (string): Only organizations with this text in their name. -Search has precedence
- **Email** (string): Only organizations with this text in their notification email. -Search has precedence
- **SharesModules** (Nullable[bool]): $true lists only organizations that share modules, $false only the others
- **SharesProviders** (Nullable[bool]): $true lists only organizations that share providers, $false only the others
- **IncludeOwners** (switch): Also return the owners, under "included"
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminOrganization -AllPages
```

```powershell
Get-TfcAdminOrganization -Organization "my-org" -IncludeOwners
```

```powershell
Get-TfcAdminOrganization -SharesModules $true
```

---

## Get-TfcAdminRegistryConsumer

**Synopsis:** Lists the organizations that can use the registry of another one

**Description:** Shows which organizations can use the private modules or providers of an organization. The list is empty when the organization
shares them with all organizations. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Organization** (string): The name of the organization
- **Type** (string): Whether to show who can use the modules or the providers
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminRegistryConsumer -Organization "my-org" -Type modules
```

---

## Get-TfcAdminRun

**Synopsis:** Lists the runs of all organizations

**Description:** Shows the runs of all organizations of Terraform Enterprise. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Search** (string): Only runs with this text in their ID, or in the name of their workspace, organization or repository
- **Status** (string[]): Only runs with one of these statuses
- **From** (datetime): Only runs that were created at or after this time
- **To** (datetime): Only runs that were created at or before this time
- **Include** (string[]): Also return these related objects, under "included": workspace, workspace.organization or workspace.organization.owners
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminRun -Status pending, plan_queued -Include workspace -AllPages
```

```powershell
Get-TfcAdminRun -From (Get-Date).AddDays(-1)
```

---

## Get-TfcAdminSAMLCertificate

**Synopsis:** Lists the certificates of the identity provider

**Description:** Shows the certificates with which Terraform Enterprise checks the answers of the identity provider, or one of them, with the PEM text
(cert) and the date when it expires. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **CertificateId** (string): The ID of one certificate (format: idpc-xxxxx)

**Examples:**

```powershell
(Get-TfcAdminSAMLCertificate).data.attributes | Select-Object display-name, expires-at
```

---

## Get-TfcAdminSCIMGroup

**Synopsis:** Lists the groups of the identity provider

**Description:** Shows the groups that the identity provider has sent to Terraform Enterprise with SCIM. Add-TfcAdminTeamSCIMGroup connects one to a
team. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Search** (string): Only groups with this text in their name
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminSCIMGroup -Search "platform"
```

---

## Get-TfcAdminSCIMSettings

**Synopsis:** Shows the SCIM settings of Terraform Enterprise

**Description:** Shows whether an identity provider manages the users and groups of the whole server, and which groups make users site administrators
and site auditors. Only for site administrators of Terraform Enterprise.

**Examples:**

```powershell
Get-TfcAdminSCIMSettings
```

---

## Get-TfcAdminSCIMToken

**Synopsis:** Lists the SCIM tokens of Terraform Enterprise

**Description:** Shows the tokens with which an identity provider signs in to the whole server, or one of them. The tokens themselves are not in the
answer. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TokenId** (string): The ID of one token (format: at-xxxxx)

**Examples:**

```powershell
Get-TfcAdminSCIMToken
```

---

## Get-TfcAdminSettings

**Synopsis:** Shows settings of Terraform Enterprise

**Description:** Retrieves one kind of settings of the whole server. Passwords and keys are not in the answer. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Type** (string): The kind of settings: general, cost-estimation, customization, saml, smtp or twilio

**Examples:**

```powershell
(Get-TfcAdminSettings -Type general).data.attributes
```

---

## Get-TfcAdminTeamSCIMGroup

**Synopsis:** Shows which group of the identity provider a team has

**Description:** Shows the SCIM group that decides who is in a team. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TeamId** (string): The ID of the team (format: team-xxxxx)

**Examples:**

```powershell
Get-TfcAdminTeamSCIMGroup -TeamId "team-abc123"
```

---

## Get-TfcAdminUser

**Synopsis:** Lists the users of Terraform Enterprise

**Description:** Retrieves the user accounts of the whole server, or those that match the filters. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Email** (string): Only list users with this email address
- **Username** (string): Only list users with this username
- **Admin** (Nullable[bool]): $true lists only site administrators, $false only the others
- **Suspended** (Nullable[bool]): $true lists only suspended users, $false only the others
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminUser
```

```powershell
Get-TfcAdminUser -Suspended $true -AllPages
```

---

## Get-TfcAdminUserToken

**Synopsis:** Lists the tokens of all users

**Description:** Shows the API tokens of all users of Terraform Enterprise, with their descriptions, when they were used and when they expire.
The tokens themselves are not in the list. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **ExpiryStatus** (string[]): Only tokens with one of these statuses
- **Sort** (string): Sort by expired-at or last-used-at. A minus sign in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminUserToken -ExpiryStatus no_expiration -Sort last-used-at -AllPages
```

---

## Get-TfcAdminWorkspace

**Synopsis:** Lists the workspaces of all organizations

**Description:** Shows the workspaces of all organizations of Terraform Enterprise. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **WorkspaceId** (string): The ID of one workspace (format: ws-xxxxx)
- **Search** (string): Only workspaces with this text in their name or the name of their organization
- **RunStatus** (string[]): Only workspaces whose current run has one of these statuses
- **Sort** (string): Sort by name, current-run.created-at or latest-change-at. A minus sign in front reverses the order
- **Include** (string[]): Also return these related objects, under "included": organization, organization.owners or current_run
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAdminWorkspace -Search "network" -AllPages
```

```powershell
Get-TfcAdminWorkspace -WorkspaceId "ws-abc123" -Include organization
```

---

## Get-TfcAgent

**Synopsis:** Gets agents in an agent pool

**Description:** Retrieves agents registered to an agent pool

**Parameters:**

- **AgentPoolId** (string): The agent pool ID
- **LastPingSince** (datetime): Only list agents that reported at this time or later
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAgent -AgentPoolId "apool-abc123"
```

```powershell
Get-TfcAgent -AgentPoolId "apool-123" -LastPingSince (Get-Date).AddHours(-1) -AllPages
```

---

## Get-TfcAgentDetails

**Synopsis:** Gets details of an agent

**Description:** Retrieves details of a specific agent by ID

**Parameters:**

- **AgentId** (string): The agent ID

**Examples:**

```powershell
Get-TfcAgentDetails -AgentId "agent-abc123"
```

---

## Get-TfcAgentPool

**Synopsis:** Gets agent pools for an organization

**Description:** Retrieves agent pools used for self-hosted Terraform execution

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results
- **Search** (string): Only list agent pools with this text in their name
- **AllowedWorkspaceName** (string): Only list agent pools that this workspace may use
- **AllowedProjectName** (string): Only list agent pools that this project may use
- **AllowedStackName** (string): Only list agent pools that this Stack may use
- **Sort** (string): The order of the list. A minus in front reverses the order

**Examples:**

```powershell
Get-TfcAgentPool -Organization "my-org"
```

```powershell
Get-TfcAgentPool -Organization "my-org" -AllowedWorkspaceName "app-prod"
```

---

## Get-TfcAgentPoolDetails

**Synopsis:** Gets details of an agent pool

**Description:** Retrieves details of a specific agent pool by ID

**Parameters:**

- **AgentPoolId** (string): The agent pool ID

**Examples:**

```powershell
Get-TfcAgentPoolDetails -AgentPoolId "apool-abc123"
```

---

## Get-TfcAgentToken

**Synopsis:** Gets agent tokens for an agent pool

**Description:** Retrieves authentication tokens for agents

**Parameters:**

- **AgentPoolId** (string): The agent pool ID
- **Sort** (string): The order of the list. A minus in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAgentToken -AgentPoolId "apool-abc123"
```

---

## Get-TfcAgentTokenDetails

**Synopsis:** Gets details of an agent token

**Description:** Retrieves details of a specific authentication token by ID

**Parameters:**

- **TokenId** (string): The authentication token ID

**Examples:**

```powershell
Get-TfcAgentTokenDetails -TokenId "at-abc123"
```

---

## Get-TfcApply

**Synopsis:** Gets applies for a run

**Description:** Retrieves apply information for a specific run

**Parameters:**

- **RunId** (string): The run ID

**Examples:**

```powershell
Get-TfcApply -RunId "run-123"
```

---

## Get-TfcApplyErroredState

**Synopsis:** Gets the errored state of an apply

**Description:** Retrieves the errored state output for a specific apply

**Parameters:**

- **ApplyId** (string): The apply ID

**Examples:**

```powershell
Get-TfcApplyErroredState -ApplyId "apply-abc123"
```

---

## Get-TfcApplyLog

**Synopsis:** Gets apply logs

**Description:** Retrieves the logs from an apply execution

**Parameters:**

- **ApplyId** (string): The apply ID

**Examples:**

```powershell
Get-TfcApplyLog -ApplyId "apply-abc123"
```

---

## Get-TfcAssessmentResult

**Synopsis:** Get assessment results for a workspace

**Description:** Retrieves drift detection and health check assessment results

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAssessmentResult -WorkspaceId ws-abc123
```

---

## Get-TfcAssessmentResultDetails

**Synopsis:** Get detailed assessment result information

**Description:** Retrieves detailed information about a specific assessment result

**Parameters:**

- **AssessmentResultId** (string): The ID of the assessment result (format: asmtrs-xxxxx)

**Examples:**

```powershell
Get-TfcAssessmentResultDetails -AssessmentResultId asmtrs-abc123
```

---

## Get-TfcAssessmentResultJsonOutput

**Synopsis:** Gets JSON output of an assessment result

**Description:** Retrieves the JSON output for a specific assessment result

**Parameters:**

- **AssessmentResultId** (string): The assessment result ID
- **Sanitized** (switch): Get the plan without sensitive values. Only for organizations that encrypt their data with their own key (HYOK)

**Examples:**

```powershell
Get-TfcAssessmentResultJsonOutput -AssessmentResultId "asmtresult-abc123"
```

---

## Get-TfcAssessmentResultJsonSchema

**Synopsis:** Gets JSON schema of an assessment result

**Description:** Retrieves the JSON schema for a specific assessment result

**Parameters:**

- **AssessmentResultId** (string): The assessment result ID

**Examples:**

```powershell
Get-TfcAssessmentResultJsonSchema -AssessmentResultId "asmtresult-abc123"
```

---

## Get-TfcAssessmentResultLog

**Synopsis:** Gets log output of an assessment result

**Description:** Retrieves the log output for a specific assessment result

**Parameters:**

- **AssessmentResultId** (string): The assessment result ID

**Examples:**

```powershell
Get-TfcAssessmentResultLog -AssessmentResultId "asmtresult-abc123"
```

---

## Get-TfcAuditTrail

**Synopsis:** Gets audit trail events

**Description:** Retrieves the audit trail events of the organization that the token belongs to.
HCP Terraform only accepts an organization token or an audit trail token here, not a user or team token.

**Parameters:**

- **Since** (datetime): Optional start date: only events after this time are returned
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcAuditTrail -Since (Get-Date).AddDays(-1) -AllPages
```

---

## Get-TfcChangeRequest

**Synopsis:** List change requests for a workspace

**Description:** Retrieves all change requests for a workspace

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **Archived** (bool): $true returns only archived change requests, $false only the others. Without it, you get both
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcChangeRequest -WorkspaceId "ws-abc123" -Archived $false
```

```powershell
Get-TfcChangeRequest -WorkspaceId ws-abc123
```

---

## Get-TfcChangeRequestDetails

**Synopsis:** Get detailed change request information

**Description:** Retrieves detailed information about a specific change request

**Parameters:**

- **ChangeRequestId** (string): The ID of the change request (format: chreq-xxxxx)

**Examples:**

```powershell
Get-TfcChangeRequestDetails -ChangeRequestId chreq-abc123
```

---

## Get-TfcComment

**Synopsis:** Gets comments on a run

**Description:** Retrieves comments added to a Terraform run for collaboration

**Parameters:**

- **RunId** (string): The run ID
- **CommentId** (string): Optional specific comment ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcComment -RunId "run-123"
```

---

## Get-TfcConfigurationVersion

**Synopsis:** Gets a specific configuration version

**Description:** Retrieves details of a specific configuration version by ID

**Parameters:**

- **ConfigurationVersionId** (string): The configuration version ID

**Examples:**

```powershell
Get-TfcConfigurationVersion -ConfigurationVersionId "cv-abc123"
```

---

## Get-TfcConfigurationVersionIngressAttributes

**Synopsis:** Gets ingress attributes for a configuration version

**Description:** Retrieves the ingress attributes (VCS metadata) associated with a configuration version

**Parameters:**

- **ConfigurationVersionId** (string): The configuration version ID

**Examples:**

```powershell
Get-TfcConfigurationVersionIngressAttributes -ConfigurationVersionId "cv-abc123"
```

---

## Get-TfcConfigurationVersionList

**Synopsis:** Lists configuration versions for a workspace

**Description:** Retrieves all configuration versions for a specific workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)

**Examples:**

```powershell
Get-TfcConfigurationVersionList -WorkspaceId "ws-abc123"
```

---

## Get-TfcCostEstimate

**Synopsis:** Gets a cost estimate

**Description:** Retrieves the cost estimate of a Terraform run, or a cost estimate by its ID

**Parameters:**

- **RunId** (string): The run ID
- **CostEstimateId** (string): The ID of the cost estimate (format: ce-xxxxx)

**Examples:**

```powershell
Get-TfcCostEstimate -RunId "run-abc123"
```

```powershell
Get-TfcCostEstimate -CostEstimateId "ce-abc123"
```

---

## Get-TfcCurrentStateVersion

**Synopsis:** Gets the current state version for a workspace

**Description:** Retrieves the current state version from an HCP Terraform workspace and optionally downloads the state file

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **OutputPath** (string): Optional path to save the state file

**Examples:**

```powershell
Get-TfcCurrentStateVersion -WorkspaceId "ws-123"
```

```powershell
Get-TfcCurrentStateVersion -WorkspaceId "ws-123" -OutputPath "./terraform.tfstate"
```

---

## Get-TfcCurrentStateVersionOutput

**Synopsis:** Gets the outputs of a workspace

**Description:** Retrieves the output values in the current state of a workspace. It needs no permission to read the state, and returns
sensitive values as null.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace

**Examples:**

```powershell
Get-TfcCurrentStateVersionOutput -WorkspaceId "ws-123"
```

```powershell
(Get-TfcCurrentStateVersionOutput -WorkspaceId "ws-123").data.attributes | Select-Object name, value
```

---

## Get-TfcCurrentUser

**Synopsis:** Gets user information from a token

**Description:** Retrieves user information for the specified user token

**Parameters:**

- **UserToken** (string): The user token to get information for (if not provided, uses current token)

**Examples:**

```powershell
Get-TfcCurrentUser
```

```powershell
Get-TfcCurrentUser -UserToken "user-token-here"
```

---

## Get-TfcDataRetentionPolicy

**Synopsis:** Shows how long Terraform Enterprise keeps data

**Description:** Retrieves the data retention policy of a workspace, an organization, or all organizations. A workspace without a policy of its own
shows the one of its organization. Without any policy, Terraform Enterprise keeps all data. Only in Terraform Enterprise.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **Organization** (string): The name of the organization
- **SiteWide** (switch): The setting for all organizations. Only for site administrators

**Examples:**

```powershell
Get-TfcDataRetentionPolicy -WorkspaceId "ws-abc123"
```

```powershell
Get-TfcDataRetentionPolicy -SiteWide
```

---

## Get-TfcDriftDetection

**Synopsis:** Get drift detection runs

**Description:** Retrieves the health assessments of a workspace, which include the drift detection

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **PageSize** (int): Number of results per page (default: 20)
- **PageNumber** (int): Page number to retrieve (default: 1)
- **AllPages** (switch): Retrieve all pages of results

**Examples:**

```powershell
Get-TfcDriftDetection -WorkspaceId "ws-123"
```

---

## Get-TfcDriftStatus

**Synopsis:** Get drift detection status

**Description:** Retrieves the latest health assessment of a workspace, which shows whether its resources have drifted

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace

**Examples:**

```powershell
Get-TfcDriftStatus -WorkspaceId "ws-123"
```

---

## Get-TfcExplorerView

**Synopsis:** Lists the saved views of the explorer

**Description:** Retrieves the queries that were saved in the explorer of an organization.

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcExplorerView -Organization "my-org"
```

---

## Get-TfcExplorerViewDetails

**Synopsis:** Gets one saved view of the explorer

**Description:** Retrieves the name and the query of a saved view. Invoke-TfcExplorerView runs the query.

**Parameters:**

- **Organization** (string): The organization name
- **ViewId** (string): The ID of the saved view (format: sq-xxxxx)

**Examples:**

```powershell
Get-TfcExplorerViewDetails -Organization "my-org" -ViewId "sq-abc123"
```

---

## Get-TfcFeatureSet

**Synopsis:** List feature sets

**Description:** Retrieves the feature sets (plans) of HCP Terraform, or only those that an organization can choose

**Parameters:**

- **OrganizationName** (string): Only the feature sets that this organization can choose. Get-TfcSubscription shows the one that it has
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcFeatureSet
```

```powershell
Get-TfcFeatureSet -OrganizationName my-org
```

---

## Get-TfcGitHubAppInstallation

**Synopsis:** List GitHub App installations

**Description:** Retrieves the GitHub App installations of an organization. Without an organization it retrieves those that you can
use in GitHub, for which HCP Terraform needs a user token.

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **Name** (string): Only the installation of this GitHub organization or user
- **GitHubInstallationId** (long): Only the installation with this number in GitHub. This is not the ID that HCP Terraform uses (ghain-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcGitHubAppInstallation -OrganizationName my-org
```

```powershell
Get-TfcGitHubAppInstallation -Name "octouser"
```

---

## Get-TfcGitHubAppInstallationDetails

**Synopsis:** Get detailed GitHub App installation information

**Description:** Retrieves detailed information about a specific GitHub App installation

**Parameters:**

- **InstallationId** (string): The ID of the GitHub App installation (format: ghain-xxxxx)

**Examples:**

```powershell
Get-TfcGitHubAppInstallationDetails -InstallationId ghain-abc123
```

---

## Get-TfcGitHubAppOAuthToken

**Synopsis:** Lists the GitHub App tokens of a user

**Description:** Retrieves the connections between a user and GitHub Apps. The answer does not have the tokens themselves.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcGitHubAppOAuthToken -UserId (Get-TfcAccount).data.id
```

---

## Get-TfcGitHubAppRepository

**Synopsis:** Lists the repositories of a GitHub App installation

**Description:** Retrieves the repositories that an organization can use through a GitHub App installation.

**Parameters:**

- **OrganizationName** (string): The organization name
- **InstallationId** (string): The ID of the GitHub App installation (format: ghain-xxxxx). Get-TfcGitHubAppInstallation lists them
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcGitHubAppRepository -OrganizationName "my-org" -InstallationId "ghain-123" -AllPages
```

---

## Get-TfcGPGKey

**Synopsis:** Lists GPG keys for a registry

**Description:** Retrieves GPG keys for a given registry namespace

**Parameters:**

- **RegistryName** (string): The registry name (e.g., "private")
- **Namespace** (string): The namespace (organization name)
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)

**Examples:**

```powershell
Get-TfcGPGKey -RegistryName "private" -Namespace "my-org"
```

---

## Get-TfcGPGKeyDetails

**Synopsis:** Gets details of a GPG key

**Description:** Retrieves details of a specific GPG key by namespace and key ID

**Parameters:**

- **RegistryName** (string): The registry name (e.g., "private")
- **Namespace** (string): The namespace (organization name)
- **KeyId** (string): The GPG key ID

**Examples:**

```powershell
Get-TfcGPGKeyDetails -RegistryName "private" -Namespace "my-org" -KeyId "12345"
```

---

## Get-TfcGroupMemberRole

**Synopsis:** Lists group member roles for a resource

**Description:** Retrieves group member roles for a specific resource type and ID

**Parameters:**

- **ResourceType** (string): The resource type (e.g., "organizations", "projects", "workspaces")
- **ResourceId** (string): The resource ID
- **Search** (string): Only list groups with this text in their name
- **Sort** (string): The order of the list. A minus in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcGroupMemberRole -ResourceType "organizations" -ResourceId "org-abc123"
```

---

## Get-TfcGroupMemberRoleDetails

**Synopsis:** Gets group member role details with group filter

**Description:** Retrieves group member roles for a specific resource, filtered by group

**Parameters:**

- **ResourceType** (string): The resource type (e.g., "organizations", "projects", "workspaces")
- **ResourceId** (string): The resource ID
- **GroupId** (string): The group ID to filter by
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcGroupMemberRoleDetails -ResourceType "organizations" -ResourceId "org-abc123" -GroupId "group-abc123"
```

---

## Get-TfcHYOKConfiguration

**Synopsis:** Lists HYOK configurations for an organization

**Description:** Retrieves Hold Your Own Key (HYOK) configurations for the specified organization.
Supports pagination and retrieving all pages of results.

**Parameters:**

- **Organization** (string): The name of the organization
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of results per page (default: 20, max: 100)
- **PageNumber** (int): Page number to retrieve (default: 1)

**Examples:**

```powershell
Get-TfcHYOKConfiguration -Organization "my-org"
```

```powershell
Get-TfcHYOKConfiguration -Organization "my-org" -AllPages
```

```powershell
Get-TfcHYOKConfiguration -Organization "my-org" -PageSize 50 -PageNumber 2
```

---

## Get-TfcHYOKConfigurationDetails

**Synopsis:** Gets details of a specific HYOK configuration

**Description:** Retrieves detailed information about a specific Hold Your Own Key (HYOK) configuration

**Parameters:**

- **ConfigurationId** (string): The ID of the HYOK configuration

**Examples:**

```powershell
Get-TfcHYOKConfigurationDetails -ConfigurationId "hyokc-abc123"
```

---

## Get-TfcHYOKEncryptedDataKey

**Synopsis:** Gets a HYOK encrypted data key

**Description:** Retrieves a specific HYOK encrypted data key by ID

**Parameters:**

- **EncryptedDataKeyId** (string): The HYOK encrypted data key ID

**Examples:**

```powershell
Get-TfcHYOKEncryptedDataKey -EncryptedDataKeyId "hyokdek-abc123"
```

---

## Get-TfcHYOKKeyVersion

**Synopsis:** Gets HYOK key versions for a configuration

**Description:** Retrieves key versions associated with a HYOK configuration

**Parameters:**

- **ConfigurationId** (string): The HYOK configuration ID
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)

**Examples:**

```powershell
Get-TfcHYOKKeyVersion -ConfigurationId "hyok-abc123"
```

---

## Get-TfcHYOKKeyVersionDetails

**Synopsis:** Gets details of a HYOK key version

**Description:** Retrieves details of a specific HYOK customer key version

**Parameters:**

- **KeyVersionId** (string): The HYOK customer key version ID

**Examples:**

```powershell
Get-TfcHYOKKeyVersionDetails -KeyVersionId "hyokkv-abc123"
```

---

## Get-TfcHYOKKeyVersionRefresh

**Synopsis:** Refreshes HYOK key versions

**Description:** Queries for newly available key versions for a HYOK configuration

**Parameters:**

- **ConfigurationId** (string): The HYOK configuration ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcHYOKKeyVersionRefresh -ConfigurationId "hyok-abc123"
```

---

## Get-TfcInvoice

**Synopsis:** List invoices

**Description:** Retrieves the earlier invoices of an organization that pays by credit card. Only in HCP Terraform.

**Parameters:**

- **OrganizationName** (string): The name of the organization

**Examples:**

```powershell
Get-TfcInvoice -OrganizationName my-org
```

---

## Get-TfcIPAllowList

**Synopsis:** Lists IP allowlists for an organization

**Description:** Retrieves CIDR range lists (IP allowlists) for an organization

**Parameters:**

- **Organization** (string): The organization name
- **Query** (string): Optional search query to filter allowlists by name
- **PageNumber** (int): The page number (default: 1)
- **PageSize** (int): Number of items per page (default: 20)
- **AllPages** (switch): Return all pages of results

**Examples:**

```powershell
Get-TfcIPAllowList -Organization "my-org"
```

---

## Get-TfcIPAllowListDetails

**Synopsis:** Gets details for a specific IP allowlist

**Description:** Retrieves an IP allowlist by ID, including its CIDR ranges and agent pool associations

**Parameters:**

- **IPAllowListId** (string): The IP allowlist (CIDR range list) ID

**Examples:**

```powershell
Get-TfcIPAllowListDetails -IPAllowListId "ial-abc123"
```

---

## Get-TfcIPAllowListRange

**Synopsis:** Lists CIDR ranges associated with an IP allowlist

**Description:** Retrieves all CIDR ranges that belong to a given IP allowlist

**Parameters:**

- **IPAllowListId** (string): The IP allowlist (CIDR range list) ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcIPAllowListRange -IPAllowListId "ial-abc123"
```

---

## Get-TfcIPAllowListRangeDetails

**Synopsis:** Gets details for a specific CIDR range

**Description:** Retrieves a single CIDR range by ID

**Parameters:**

- **CidrRangeId** (string): The CIDR range ID

**Examples:**

```powershell
Get-TfcIPAllowListRangeDetails -CidrRangeId "cidr-abc123"
```

---

## Get-TfcIPRange

**Synopsis:** Get HCP Terraform IP ranges

**Description:** Retrieves the IP ranges used by HCP Terraform for network configuration

**Examples:**

```powershell
Get-TfcIPRange
```

---

## Get-TfcMetricsToken

**Synopsis:** Lists the metrics tokens of an organization

**Description:** Retrieves the tokens with which monitoring tools read from the Metrics Service. HCP Terraform does not return the tokens themselves.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Get-TfcMetricsToken -Organization "my-org"
```

---

## Get-TfcNextInvoice

**Synopsis:** Gets the next invoice for an organization

**Description:** Retrieves the upcoming invoice of an organization that pays by credit card. Only in HCP Terraform.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Get-TfcNextInvoice -Organization "my-org"
```

---

## Get-TfcNoCodeModule

**Synopsis:** Get no-code module information

**Description:** Retrieves information about a no-code module

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module (format: ncm-xxxxx)
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcNoCodeModule -NoCodeModuleId ncm-abc123
```

---

## Get-TfcNoCodeWorkspaceUpgrade

**Synopsis:** Gets the status of a no-code workspace upgrade

**Description:** Retrieves information about a specific no-code workspace upgrade

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module (format: ncm-xxxxx)
- **WorkspaceId** (string): The workspace ID
- **UpgradeId** (string): The upgrade ID

**Examples:**

```powershell
Get-TfcNoCodeWorkspaceUpgrade -NoCodeModuleId "ncm-abc123" -WorkspaceId "ws-xyz789" -UpgradeId "ncup-def456"
```

---

## Get-TfcNotificationConfiguration

**Synopsis:** Gets notification configurations for a workspace

**Description:** Retrieves notification configurations (webhooks, Slack, etc.) for a workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcNotificationConfiguration -WorkspaceId "ws-123"
```

---

## Get-TfcNotificationConfigurationDetails

**Synopsis:** Gets a notification configuration by ID

**Description:** Retrieves a notification configuration of a workspace, project or team, with the answers to its last deliveries.

**Parameters:**

- **NotificationConfigurationId** (string): The ID of the notification configuration (format: nc-xxxxx)

**Examples:**

```powershell
Get-TfcNotificationConfigurationDetails -NotificationConfigurationId "nc-123"
```

---

## Get-TfcOAuthClient

**Synopsis:** Gets OAuth clients for an organization

**Description:** Retrieves VCS providers (OAuth clients) for an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcOAuthClient -Organization "my-org"
```

---

## Get-TfcOAuthClientDetails

**Synopsis:** Gets detailed OAuth client information

**Description:** Retrieves detailed OAuth client information with relationships

**Parameters:**

- **OAuthClientId** (string): The ID of the OAuth client to retrieve
- **Include** (string): Optional comma-separated list of relationships to include (e.g., "oauth_tokens,projects")

**Examples:**

```powershell
Get-TfcOAuthClientDetails -OAuthClientId "oc-123"
```

```powershell
Get-TfcOAuthClientDetails -OAuthClientId "oc-123" -Include "oauth_tokens,projects"
```

---

## Get-TfcOAuthToken

**Synopsis:** Lists the OAuth tokens of an OAuth client or an organization

**Description:** Retrieves the OAuth tokens of one OAuth client, or of all OAuth clients of an organization

**Parameters:**

- **OAuthClientId** (string): The ID of the OAuth client (format: oc-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results
- **Organization** (string): The organization name, to list the tokens of all its OAuth clients
- **Provider** (string): Only list the tokens for this VCS provider, for example github

**Examples:**

```powershell
Get-TfcOAuthToken -OAuthClientId oc-abc123
```

```powershell
Get-TfcOAuthToken -Organization "my-org" -Provider github
```

---

## Get-TfcOAuthTokenDetails

**Synopsis:** Get detailed OAuth token information

**Description:** Retrieves detailed information about a specific OAuth token

**Parameters:**

- **OAuthTokenId** (string): The ID of the OAuth token (format: ot-xxxxx)

**Examples:**

```powershell
Get-TfcOAuthTokenDetails -OAuthTokenId ot-abc123
```

---

## Get-TfcOAuthTokenRepository

**Synopsis:** Lists the repositories of a VCS connection

**Description:** Retrieves the repositories that an OAuth token can read. When there are more pages, meta.next-page of the answer has the number of the next one.

**Parameters:**

- **OAuthTokenId** (string): The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
- **VcsOrganization** (string): The name of the organization at the VCS provider. Azure DevOps needs it, and Get-TfcOAuthTokenVcsOrganization lists them
- **PageNumber** (int): The page number to retrieve
- **PageSize** (int): The number of results per page

**Examples:**

```powershell
Get-TfcOAuthTokenRepository -OAuthTokenId "ot-123"
```

```powershell
Get-TfcOAuthTokenRepository -OAuthTokenId "ot-123" -VcsOrganization "my-devops-org" -PageNumber 2
```

---

## Get-TfcOAuthTokenVcsOrganization

**Synopsis:** Lists the Azure DevOps organizations of a VCS connection

**Description:** Retrieves the organizations at the VCS provider that an OAuth token can read. Only connections to Azure DevOps have them.

**Parameters:**

- **OAuthTokenId** (string): The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them

**Examples:**

```powershell
Get-TfcOAuthTokenVcsOrganization -OAuthTokenId "ot-123"
```

---

## Get-TfcOIDCConfiguration

**Synopsis:** Gets an OIDC configuration by ID

**Description:** Shows how HCP Terraform signs in to a key management service.

**Parameters:**

- **OidcConfigurationId** (string): The ID of the OIDC configuration

**Examples:**

```powershell
Get-TfcOIDCConfiguration -OidcConfigurationId "awsoidc-123"
```

---

## Get-TfcOrganization

**Synopsis:** Gets organizations accessible to the current user

**Description:** Retrieves a list of organizations that the current user has access to

**Parameters:**

- **Name** (string): Optional organization name to filter results
- **AllPages** (switch): Switch to retrieve all pages of results
- **Search** (string): Only list organizations with this text in their name or notification email address. HCP Terraform then ignores -SearchName and -SearchEmail
- **SearchName** (string): Only list organizations with this text in their name
- **SearchEmail** (string): Only list organizations with this text in their notification email address

**Examples:**

```powershell
Get-TfcOrganization
```

```powershell
Get-TfcOrganization -Name "my-org"
```

---

## Get-TfcOrganizationEntitlements

**Synopsis:** Gets the entitlement set for an organization

**Description:** Retrieves the feature entitlements for a specific organization

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Get-TfcOrganizationEntitlements -Organization "my-org"
```

---

## Get-TfcOrganizationMembership

**Synopsis:** Gets organization memberships

**Description:** Retrieves organization memberships. Can list all memberships for an organization or get a specific membership by ID.

**Parameters:**

- **OrganizationName** (string): The organization name
- **MembershipId** (string): Optional membership ID to get a specific membership
- **Search** (string): Only list members with this text in their name or email address
- **Status** (string): Only list members with this status
- **Email** (string[]): Only list members with one of these email addresses
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcOrganizationMembership -OrganizationName "my-org"
```

```powershell
Get-TfcOrganizationMembership -OrganizationName "my-org" -MembershipId "ou-abc123"
```

```powershell
Get-TfcOrganizationMembership -OrganizationName "my-org" -Status invited -AllPages
```

---

## Get-TfcOrganizationMembershipDetails

**Synopsis:** Gets organization membership details

**Description:** Retrieves detailed information about an organization membership including relationships

**Parameters:**

- **MembershipId** (string): The ID of the organization membership
- **Include** (string[]): Optional array of relationships to include (user, teams, organization)

**Examples:**

```powershell
Get-TfcOrganizationMembershipDetails -MembershipId "om-123"
```

```powershell
Get-TfcOrganizationMembershipDetails -MembershipId "om-123" -Include @('user', 'teams')
```

---

## Get-TfcOrganizationModuleProducer

**Synopsis:** Lists the organizations that share modules with an organization

**Description:** Lists the organizations whose registry modules an organization can use through module sharing. Only in Terraform Enterprise.

**Parameters:**

- **Organization** (string): The name of the organization
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcOrganizationModuleProducer -Organization "my-org"
```

---

## Get-TfcOrganizationRun

**Synopsis:** Lists runs for an organization

**Description:** Retrieves runs across all workspaces in an organization

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Status** (string[]): Only list runs in one of these states, such as planned, applied or errored
- **StatusGroup** (string): Only list runs in this group of states
- **Operation** (string[]): Only list runs with one of these operations, such as plan_only, plan_and_apply, save_plan, refresh_only, destroy or empty_apply
- **Source** (string[]): Only list runs from one of these sources, such as tfe-ui, tfe-api or tfe-configuration-version
- **AgentPoolName** (string[]): Only list runs that used one of these agent pools
- **WorkspaceName** (string[]): Only list runs of these workspaces
- **Timeframe** (string): Only list runs of this year, such as 2027. The word year stands for the past year
- **Search** (string): Only list runs with this text in the VCS user name, commit, run ID or message. HCP Terraform ignores it next to -SearchUser or -SearchCommit
- **SearchUser** (string): Only list runs of this VCS user
- **SearchCommit** (string): Only list runs of this commit

**Examples:**

```powershell
Get-TfcOrganizationRun -Organization "my-org"
```

```powershell
Get-TfcOrganizationRun -Organization "my-org" -StatusGroup non_final -AllPages
```

---

## Get-TfcOrganizationSubscription

**Synopsis:** Gets the subscription for an organization

**Description:** Retrieves the subscription details for a specified organization

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Get-TfcOrganizationSubscription -Organization "my-org"
```

---

## Get-TfcOrganizationTag

**Synopsis:** Lists the tags of an organization

**Description:** Retrieves the tags that exist in an organization. Each one has its ID, its name and the number of workspaces that use it.

**Parameters:**

- **OrganizationName** (string): The organization name
- **AllPages** (switch): Retrieve all pages of results. Without it, HCP Terraform returns the first 20 tags.
- **Search** (string): Only list tags with this text in their name
- **ExcludeWorkspaceId** (string): Leave out the tags of this workspace

**Examples:**

```powershell
Get-TfcOrganizationTag -OrganizationName "my-org"
```

```powershell
(Get-TfcOrganizationTag -OrganizationName "my-org" -AllPages).data | Where-Object { $_.attributes.name -eq "production" }
```

---

## Get-TfcOrganizationTeamToken

**Synopsis:** Lists team tokens for an organization

**Description:** Retrieves team tokens for a specified organization

**Parameters:**

- **Organization** (string): The organization name
- **Search** (string): Only list tokens of teams with this text in their name
- **Status** (string[]): Only list tokens with one of these states
- **Sort** (string): The order of the list. A minus in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcOrganizationTeamToken -Organization "my-org"
```

```powershell
Get-TfcOrganizationTeamToken -Organization "my-org" -Status expired, expiring_in_7_days -AllPages
```

---

## Get-TfcOrganizationToken

**Synopsis:** Gets information about the token of an organization

**Description:** Shows when the API token of an organization was created and last used, and when it expires. HCP Terraform never returns the token itself.
Without a token the answer is 404.

**Parameters:**

- **Organization** (string): The organization name
- **AuditTrails** (switch): Get the audit trails token in place of the API token

**Examples:**

```powershell
Get-TfcOrganizationToken -Organization "my-org"
```

```powershell
Get-TfcOrganizationToken -Organization "my-org" -AuditTrails
```

---

## Get-TfcPlan

**Synopsis:** Gets plans for a run

**Description:** Retrieves plan information for a specific run

**Parameters:**

- **RunId** (string): The run ID

**Examples:**

```powershell
Get-TfcPlan -RunId "run-123"
```

---

## Get-TfcPlanExport

**Synopsis:** Gets a plan export

**Description:** Retrieves details of a plan export and optionally downloads it

**Parameters:**

- **PlanExportId** (string): The plan export ID
- **OutputPath** (string): Optional path to save the export file

**Examples:**

```powershell
Get-TfcPlanExport -PlanExportId "pe-abc123" -OutputPath "./plan-export.tar.gz"
```

---

## Get-TfcPlanJson

**Synopsis:** Gets plan JSON output

**Description:** Retrieves the JSON representation of a plan for programmatic analysis

**Parameters:**

- **PlanId** (string): The plan ID
- **RunId** (string): The ID of the run, in place of the one of the plan
- **Redacted** (switch): Get the version that HCP Terraform makes without sensitive values

**Examples:**

```powershell
Get-TfcPlanJson -PlanId "plan-abc123"
```

```powershell
Get-TfcPlanJson -PlanId "plan-abc123" -Redacted
```

```powershell
Get-TfcPlanJson -RunId "run-abc123"
```

---

## Get-TfcPlanJsonSchema

**Synopsis:** Gets the provider schemas of a plan

**Description:** Retrieves the schemas of the providers in a plan as JSON, like 'terraform providers schema -json'. Programs that read the JSON
of a plan need them to know the type of each attribute.

**Parameters:**

- **PlanId** (string): The plan ID
- **RunId** (string): The ID of the run, in place of the one of the plan

**Examples:**

```powershell
Get-TfcPlanJsonSchema -PlanId "plan-123"
```

```powershell
(Get-TfcPlanJsonSchema -RunId "run-123").provider_schemas
```

---

## Get-TfcPlanLog

**Synopsis:** Gets plan logs

**Description:** Retrieves the logs from a plan execution

**Parameters:**

- **PlanId** (string): The plan ID

**Examples:**

```powershell
Get-TfcPlanLog -PlanId "plan-abc123"
```

---

## Get-TfcPlanSanitized

**Synopsis:** Gets a plan as JSON without its sensitive values

**Description:** Retrieves the JSON plan that HCP Terraform makes without the sensitive values. Only workspaces that encrypt their data with a
key of the organization (HYOK) have one. Get-TfcPlanJson retrieves the full one.

**Parameters:**

- **PlanId** (string): The ID of the plan
- **RunId** (string): The ID of the run, in place of the one of the plan

**Examples:**

```powershell
Get-TfcPlanSanitized -PlanId "plan-123"
```

```powershell
Get-TfcPlanSanitized -RunId "run-123"
```

---

## Get-TfcPolicy

**Synopsis:** Gets policies in an organization

**Description:** Retrieves Sentinel or OPA policies for policy-as-code enforcement

**Parameters:**

- **OrganizationName** (string): The organization name
- **PolicyId** (string): Optional specific policy ID to retrieve
- **AllPages** (switch): Switch to retrieve all pages of results
- **Search** (string): Only list policies with this text in their name
- **Kind** (string): Only list policies of this kind

**Examples:**

```powershell
Get-TfcPolicy -OrganizationName "my-org"
```

```powershell
Get-TfcPolicy -OrganizationName "my-org" -PolicyId "pol-123"
```

```powershell
Get-TfcPolicy -OrganizationName "my-org" -Kind opa -AllPages
```

---

## Get-TfcPolicyCheck

**Synopsis:** Gets policy checks for a run

**Description:** Retrieves policy check results for a Terraform run

**Parameters:**

- **RunId** (string): The run ID
- **PolicyCheckId** (string): Optional specific policy check ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcPolicyCheck -RunId "run-123"
```

---

## Get-TfcPolicyCheckOutput

**Synopsis:** Gets the output of a policy check

**Description:** Retrieves the log of Sentinel for a policy check as text. There is no output before the check has run.

**Parameters:**

- **PolicyCheckId** (string): The ID of the policy check (format: polchk-xxxxx)

**Examples:**

```powershell
Get-TfcPolicyCheckOutput -PolicyCheckId "polchk-123"
```

---

## Get-TfcPolicyContent

**Synopsis:** Gets policy content (code)

**Description:** Downloads the policy code/content for a specific policy

**Parameters:**

- **PolicyId** (string): The ID of the policy to download content for
- **OutputPath** (string): Optional file path to save the downloaded policy content

**Examples:**

```powershell
Get-TfcPolicyContent -PolicyId "pol-123"
```

```powershell
Get-TfcPolicyContent -PolicyId "pol-123" -OutputPath "./policy.sentinel"
```

---

## Get-TfcPolicyEvaluationDetails

**Synopsis:** Gets detailed policy evaluation information

**Description:** Retrieves a specific policy evaluation. Get-TfcPolicySetOutcome shows its results.

**Parameters:**

- **PolicyEvaluationId** (string): The ID of the policy evaluation to retrieve

**Examples:**

```powershell
Get-TfcPolicyEvaluationDetails -PolicyEvaluationId "poleval-123"
```

---

## Get-TfcPolicyEvaluationTask

**Synopsis:** Gets policy evaluation tasks

**Description:** Retrieves policy evaluation tasks (OPA/Sentinel) for a task stage

**Parameters:**

- **TaskStageId** (string): The ID of the task stage to get policy tasks for
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcPolicyEvaluationTask -TaskStageId "ts-123"
```

---

## Get-TfcPolicyEvaluationTaskDetails

**Synopsis:** Gets detailed policy evaluation task information

**Description:** Retrieves detailed information for a specific policy evaluation task

**Parameters:**

- **PolicyEvaluationId** (string): The ID of the policy evaluation task to retrieve details for

**Examples:**

```powershell
Get-TfcPolicyEvaluationTaskDetails -PolicyEvaluationId "poleval-123"
```

---

## Get-TfcPolicySet

**Synopsis:** Gets policy sets in an organization

**Description:** Retrieves policy sets that group policies together for workspace targeting

**Parameters:**

- **OrganizationName** (string): The organization name
- **PolicySetId** (string): Optional specific policy set ID to retrieve
- **AllPages** (switch): Switch to retrieve all pages of results
- **Search** (string): Only list policy sets with this text in their name
- **Kind** (string): Only list policy sets of this kind
- **Versioned** (Nullable[bool]): $true lists the policy sets whose policies come from a repository or an upload, $false those with individual policies
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcPolicySet -OrganizationName "my-org"
```

```powershell
Get-TfcPolicySet -OrganizationName "my-org" -PolicySetId "polset-123"
```

```powershell
Get-TfcPolicySet -OrganizationName "my-org" -Kind opa -Include policies -AllPages
```

---

## Get-TfcPolicySetOutcome

**Synopsis:** Lists policy set outcomes for a policy evaluation

**Description:** Retrieves policy set outcomes for a specific policy evaluation

**Parameters:**

- **PolicyEvaluationId** (string): The policy evaluation ID
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Status** (string): Only list outcomes with this result
- **EnforcementLevel** (string): Only list outcomes with this enforcement level. HCP Terraform uses it only together with -Status passed or failed

**Examples:**

```powershell
Get-TfcPolicySetOutcome -PolicyEvaluationId "poleval-abc123"
```

```powershell
Get-TfcPolicySetOutcome -PolicyEvaluationId "poleval-123" -Status failed
```

---

## Get-TfcPolicySetOutcomeDetails

**Synopsis:** Gets details of a policy set outcome

**Description:** Retrieves details of a specific policy set outcome

**Parameters:**

- **PolicySetOutcomeId** (string): The policy set outcome ID

**Examples:**

```powershell
Get-TfcPolicySetOutcomeDetails -PolicySetOutcomeId "psout-abc123"
```

---

## Get-TfcPolicySetParameter

**Synopsis:** Gets policy set parameters

**Description:** Retrieves parameters for a policy set in HCP Terraform

**Parameters:**

- **PolicySetId** (string): The ID of the policy set to get parameters for
- **ParameterId** (string): Optional specific parameter ID to retrieve
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcPolicySetParameter -PolicySetId "polset-123"
```

```powershell
Get-TfcPolicySetParameter -PolicySetId "polset-123" -ParameterId "param-456"
```

---

## Get-TfcPolicySetVersion

**Synopsis:** Gets a policy set version

**Description:** Retrieves the status of a policy set version: pending, ingressing, ready or errored, with the error.

**Parameters:**

- **PolicySetVersionId** (string): The ID of the policy set version (format: polsetver-xxxxx)

**Examples:**

```powershell
Get-TfcPolicySetVersion -PolicySetVersionId "polsetver-123"
```

---

## Get-TfcPrewrittenPolicy

**Synopsis:** Lists HashiCorp's pre-written policies

**Description:** Retrieves the policies that HashiCorp maintains for the large cloud providers and compliance frameworks.
Get-TfcPrewrittenPolicyFilterOption lists the values for the filters.

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **Name** (string): Only list policies with this text in their name
- **Kind** (string): Only list policies of this kind
- **Provider** (string[]): Only list policies for these cloud providers, such as aws
- **Service** (string[]): Only list policies for these services, such as s3
- **GovernedResource** (string[]): Only list policies for these resource types, such as aws_s3_bucket
- **Library** (string[]): Only list policies of these compliance frameworks, such as cis-aws
- **ExcludePolicySetId** (string): Leave out the policies that this policy set already has
- **AllPages** (switch): Switch to retrieve all pages of results
- **Sort** (string): The order of the list. A minus in front reverses the order
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcPrewrittenPolicy -OrganizationName "my-org" -Kind sentinel -Provider aws -Service s3, ec2
```

```powershell
(Get-TfcPrewrittenPolicy -OrganizationName "my-org" -Name "encryption" -AllPages).data.attributes.name
```

---

## Get-TfcPrewrittenPolicyDetails

**Synopsis:** Gets one pre-written policy

**Description:** Retrieves the description, the provider, the service and the resource types of a policy that HashiCorp maintains.

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **PolicyId** (string): The ID of the pre-written policy (format: ootbpol-xxxxx)
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcPrewrittenPolicyDetails -OrganizationName "my-org" -PolicyId "ootbpol-123"
```

---

## Get-TfcPrewrittenPolicyFilterOption

**Synopsis:** Lists the filter values for pre-written policies

**Description:** Retrieves the providers, services, resource types and compliance frameworks that Get-TfcPrewrittenPolicy can filter by.

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **Kind** (string): Only list the compliance frameworks that have policies of this kind

**Examples:**

```powershell
Get-TfcPrewrittenPolicyFilterOption -OrganizationName "my-org"
```

```powershell
(Get-TfcPrewrittenPolicyFilterOption -OrganizationName "my-org" -Kind sentinel).data.attributes.libraries
```

---

## Get-TfcProject

**Synopsis:** Gets projects for an organization

**Description:** Retrieves projects from an HCP Terraform organization, or one project by its ID

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): Optional project name to get a specific project
- **ProjectId** (string): The ID of a project (format: prj-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list projects with this text in their name
- **CanCreateWorkspace** (switch): Only list projects in which you can create workspaces
- **CanUpdate** (switch): Only list projects that you can change
- **CanMoveStack** (switch): Only list projects between which you can move Stacks
- **Tag** (hashtable): Only list projects with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
- **Sort** (string): The order of the list. A minus in front reverses the order

**Examples:**

```powershell
Get-TfcProject -Organization "my-org"
```

```powershell
Get-TfcProject -Organization "my-org" -Name "production"
```

```powershell
Get-TfcProject -ProjectId "prj-abc123"
```

---

## Get-TfcProjectEffectiveTagBinding

**Synopsis:** Gets effective tag bindings for a project

**Description:** Retrieves the effective tag bindings for a project, including inherited tag bindings

**Parameters:**

- **ProjectId** (string): The project ID

**Examples:**

```powershell
Get-TfcProjectEffectiveTagBinding -ProjectId "prj-abc123"
```

---

## Get-TfcProjectNotificationConfiguration

**Synopsis:** Lists notification configurations for a project

**Description:** Retrieves the notification configurations attached to a project

**Parameters:**

- **ProjectId** (string): The project ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcProjectNotificationConfiguration -ProjectId "prj-abc123"
```

---

## Get-TfcProjectProviderSet

**Synopsis:** Lists the provider sets of a project

**Description:** Retrieves the provider sets of one project.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProjectId** (string): The ID of the project (format: prj-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcProjectProviderSet -ProjectId "prj-123"
```

---

## Get-TfcProjectTagBinding

**Synopsis:** Gets tag bindings for a project

**Description:** Retrieves the tag bindings associated with a specific project

**Parameters:**

- **ProjectId** (string): The project ID

**Examples:**

```powershell
Get-TfcProjectTagBinding -ProjectId "prj-abc123"
```

---

## Get-TfcProjectTeamAccess

**Synopsis:** Lists team access for a project

**Description:** Retrieves all team access configurations for a specific project

**Parameters:**

- **ProjectId** (string): The project ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcProjectTeamAccess -ProjectId "prj-abc123"
```

---

## Get-TfcProjectTeamAccessDetails

**Synopsis:** Gets team project access details

**Description:** Retrieves details of a specific team-project access relationship by its ID

**Parameters:**

- **TeamProjectId** (string): The team project relationship ID

**Examples:**

```powershell
Get-TfcProjectTeamAccessDetails -TeamProjectId "tprj-abc123"
```

---

## Get-TfcProjectVariableSet

**Synopsis:** Gets variable sets for a project

**Description:** Retrieves variable sets assigned to a specific project

**Parameters:**

- **ProjectId** (string): The project ID
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list variable sets with this text in their name

**Examples:**

```powershell
Get-TfcProjectVariableSet -ProjectId "prj-abc123"
```

```powershell
Get-TfcProjectVariableSet -ProjectId "prj-abc123" -AllPages
```

---

## Get-TfcProviderSet

**Synopsis:** Lists the provider sets of an organization

**Description:** Retrieves the provider configurations that HCP Terraform adds to no-code workspaces.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results
- **Search** (string): Only list provider sets with this text in their name

**Examples:**

```powershell
Get-TfcProviderSet -Organization "my-org"
```

```powershell
(Get-TfcProviderSet -Organization "my-org" -AllPages).data | Where-Object { $_.attributes.name -like "aws*" }
```

---

## Get-TfcProviderSetDetails

**Synopsis:** Gets a provider set by ID or name

**Description:** Retrieves a provider set with its configuration, projects and workspaces.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)
- **Organization** (string): The organization name, to find the provider set by its name
- **Name** (string): The name of the provider set

**Examples:**

```powershell
Get-TfcProviderSetDetails -Organization "my-org" -Name "aws"
```

```powershell
(Get-TfcProviderSetDetails -ProviderSetId "provset-123").data.attributes.'configuration-hcl'
```

---

## Get-TfcQuery

**Synopsis:** Lists query runs for a workspace

**Description:** Retrieves the query runs that have been created against a workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **PageNumber** (int): The page number (default: 1)
- **PageSize** (int): Number of items per page (default: 20)
- **AllPages** (switch): Return all pages of results

**Examples:**

```powershell
Get-TfcQuery -WorkspaceId "ws-abc123"
```

---

## Get-TfcQueryDetails

**Synopsis:** Gets details for a specific query run

**Description:** Retrieves a single query run by ID, including its current status and results

**Parameters:**

- **QueryId** (string): The query run ID

**Examples:**

```powershell
Get-TfcQueryDetails -QueryId "qry-abc123"
```

---

## Get-TfcRecoverableItem

**Synopsis:** Lists deleted workspaces and Stacks that can be restored

**Description:** Retrieves the deleted workspaces and Stacks of an organization that are still kept, and until when. The organization has to have this
turned on, with Update-TfcOrganization -RecoverableItemsEnabled $true.

**Parameters:**

- **Organization** (string): The organization name
- **Search** (string): Only list items with this text in their name or the name of their project
- **Type** (string): Only list workspaces or stacks
- **HasResources** (switch): Only list items that still managed resources when they were deleted
- **ExpiresAfter** (datetime): Only list items that are kept until after this time
- **Sort** (string): Sort by expires_at, recoverable_name or unmanaged_resources. A minus sign in front reverses the order
- **Include** (string[]): Also return these related objects, under "included": recoverable, deleted_by or project
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRecoverableItem -Organization "my-org" -Type workspaces -Sort expires_at
```

---

## Get-TfcRegistryComponent

**Synopsis:** Lists the Stack component configurations in the registry

**Description:** Retrieves the component configurations that an organization has published in its registry for the use in Stacks.

**Parameters:**

- **Organization** (string): The organization name
- **Search** (string): Only list entries with a word in their name or namespace that starts with this text
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryComponent -Organization "my-org" -AllPages
```

```powershell
Get-TfcRegistryComponent -Organization "my-org" -Search "eks"
```

---

## Get-TfcRegistryComponentDetails

**Synopsis:** Gets one Stack component configuration

**Description:** Retrieves the status of a component configuration, its versions and its repository.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)

**Examples:**

```powershell
Get-TfcRegistryComponentDetails -ComponentId "comp-123"
```

---

## Get-TfcRegistryComponentTagBinding

**Synopsis:** Lists the tags of a Stack component configuration

**Description:** Retrieves the tags of a Stack component configuration in the registry of an organization.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryComponentTagBinding -ComponentId "comp-123"
```

---

## Get-TfcRegistryComponentVersion

**Synopsis:** Lists the versions of a Stack component configuration

**Description:** Retrieves the published versions of a component configuration.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryComponentVersion -ComponentId "comp-123"
```

---

## Get-TfcRegistryComponentVersionTagBinding

**Synopsis:** Lists the tags of a version of a Stack component configuration

**Description:** Retrieves the tags of a version of a Stack component configuration in the registry of an organization.

**Parameters:**

- **ComponentVersionId** (string): The ID of the version (format: compver-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryComponentVersionTagBinding -ComponentVersionId "compver-123"
```

---

## Get-TfcRegistryModule

**Synopsis:** Gets registry modules

**Description:** Retrieves registry modules from an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): Optional module name to get a specific module
- **Provider** (string): Optional provider name (required with Name)
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list modules with this text in their name, namespace or provider
- **RegistryName** (string): Only list modules of this registry. public stands for the public modules that the organization curates

**Examples:**

```powershell
Get-TfcRegistryModule -Organization "my-org"
```

```powershell
Get-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws"
```

```powershell
Get-TfcRegistryModule -Organization "my-org" -Provider "aws" -RegistryName private -AllPages
```

---

## Get-TfcRegistryModuleTagBinding

**Synopsis:** Lists the tags of a module

**Description:** Retrieves the tags of a module in the registry of an organization.

**Parameters:**

- **ModuleId** (string): The ID of the module (format: mod-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryModuleTagBinding -ModuleId "mod-123"
```

---

## Get-TfcRegistryModuleTestRun

**Synopsis:** Lists test runs for a registry module

**Description:** Retrieves test runs for a specified private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **Source** (string[]): Only list test runs from one of these sources, such as tfe-api, tfe-cli or tfe-configuration-version
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryModuleTestRun -Organization "my-org" -ModuleName "vpc" -ProviderName "aws"
```

---

## Get-TfcRegistryModuleTestRunCleanup

**Synopsis:** Gets the cleanup of a module test run

**Description:** Retrieves one attempt to delete the resources that a test run of a private module left behind, with its status.

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **TestRunId** (string): The ID of the test run
- **CleanupId** (string): The ID of the cleanup

**Examples:**

```powershell
Get-TfcRegistryModuleTestRunCleanup -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -TestRunId "modtestrun-abc123" -CleanupId "abc123"
```

---

## Get-TfcRegistryModuleTestRunDetails

**Synopsis:** Gets details of a registry module test run

**Description:** Retrieves details of a specific test run for a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **TestRunId** (string): The test run ID

**Examples:**

```powershell
Get-TfcRegistryModuleTestRunDetails -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -TestRunId "modtestrun-abc123"
```

---

## Get-TfcRegistryModuleTestVariable

**Synopsis:** Lists test variables for a registry module

**Description:** Retrieves variables configured for testing a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name

**Examples:**

```powershell
Get-TfcRegistryModuleTestVariable -Organization "my-org" -ModuleName "vpc" -ProviderName "aws"
```

---

## Get-TfcRegistryModuleVersion

**Synopsis:** List registry module versions

**Description:** Lists all versions of a registry module

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name (e.g., "private")
- **Namespace** (string): The namespace of the module
- **Name** (string): The name of the module
- **Provider** (string): The provider name
- **Tag** (hashtable): Only list versions with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryModuleVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "vpc" -Provider "aws"
```

---

## Get-TfcRegistryModuleVersionDetails

**Synopsis:** Gets the details of a module version

**Description:** Retrieves the readme, the inputs, outputs, resources and dependencies of a private module, and whether the version is deprecated.
Without -Version, it is the latest one.

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the module
- **Provider** (string): The provider of the module, for example aws
- **Version** (string): The version, for example 1.2.0

**Examples:**

```powershell
Get-TfcRegistryModuleVersionDetails -Organization "my-org" -Name "vpc" -Provider "aws" -Version "1.2.0"
```

```powershell
(Get-TfcRegistryModuleVersionDetails -Organization "my-org" -Name "vpc" -Provider "aws").root.inputs
```

---

## Get-TfcRegistryModuleVersionTagBinding

**Synopsis:** Lists the tags of a module version

**Description:** Retrieves the tags of a module version in the registry of an organization.

**Parameters:**

- **ModuleVersionId** (string): The ID of the module version (format: modver-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryModuleVersionTagBinding -ModuleVersionId "modver-123"
```

---

## Get-TfcRegistryProvider

**Synopsis:** Gets registry providers

**Description:** Retrieves registry providers from an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): Optional provider name to get a specific provider
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list providers with this text in their name or namespace
- **RegistryName** (string): Only list providers of this registry. public stands for the public providers that the organization curates

**Examples:**

```powershell
Get-TfcRegistryProvider -Organization "my-org"
```

```powershell
Get-TfcRegistryProvider -Organization "my-org" -Name "aws"
```

---

## Get-TfcRegistryProviderPlatform

**Synopsis:** Get registry provider platforms

**Description:** Lists all platforms for a specific provider version

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Version** (string): The version string

**Examples:**

```powershell
Get-TfcRegistryProviderPlatform -OrganizationName "my-org" -RegistryName "private" -Namespace "hashicorp" -Name "aws" -Version "5.0.0"
```

---

## Get-TfcRegistryProviderPlatformDetails

**Synopsis:** Gets one platform of a provider version

**Description:** Retrieves the file name, the checksum and the upload state of one platform of a private provider version.

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The name of the provider
- **Version** (string): The version of the provider
- **Os** (string): The operating system, for example linux
- **Arch** (string): The architecture, for example amd64

**Examples:**

```powershell
Get-TfcRegistryProviderPlatformDetails -OrganizationName "my-org" -Name "internal" -Version "1.0.0" -Os "linux" -Arch "amd64"
```

---

## Get-TfcRegistryProviderTagBinding

**Synopsis:** Lists the tags of a provider

**Description:** Retrieves the tags of a provider in the registry of an organization.

**Parameters:**

- **ProviderId** (string): The ID of the provider (format: prov-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryProviderTagBinding -ProviderId "prov-123"
```

---

## Get-TfcRegistryProviderVersion

**Synopsis:** List registry provider versions

**Description:** Lists all versions of a registry provider

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Tag** (hashtable): Only list versions with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryProviderVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "hashicorp" -Name "aws"
```

---

## Get-TfcRegistryProviderVersionDetails

**Synopsis:** Get registry provider version details

**Description:** Retrieves detailed information about a specific provider version

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Version** (string): The version string

**Examples:**

```powershell
Get-TfcRegistryProviderVersionDetails -OrganizationName "my-org" -RegistryName "private" -Namespace "hashicorp" -Name "aws" -Version "5.0.0"
```

---

## Get-TfcRegistryProviderVersionTagBinding

**Synopsis:** Lists the tags of a provider version

**Description:** Retrieves the tags of a provider version in the registry of an organization.

**Parameters:**

- **ProviderVersionId** (string): The ID of the provider version (format: provver-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRegistryProviderVersionTagBinding -ProviderVersionId "provver-123"
```

---

## Get-TfcRegistryTagBindingStatus

**Synopsis:** Gets the status of a request that adds tags

**Description:** Retrieves the status of a request of Add-TfcRegistryTagBinding.

**Parameters:**

- **BulkActionId** (string): The ID from the answer of Add-TfcRegistryTagBinding (format: bulktagging-xxxxx)

**Examples:**

```powershell
Get-TfcRegistryTagBindingStatus -BulkActionId "bulktagging-123"
```

---

## Get-TfcRemoteStateConsumer

**Synopsis:** Lists the workspaces that may read the state of a workspace

**Description:** Retrieves the remote state consumers of a workspace. A workspace that shares its state with the whole organization
has every other workspace as a consumer.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRemoteStateConsumer -WorkspaceId "ws-123"
```

---

## Get-TfcReservedTagKey

**Synopsis:** Gets reserved tag keys

**Description:** Lists the tag keys that an organization has reserved, so that its projects and workspaces use the same keys

**Parameters:**

- **Organization** (string): The name of the organization

**Examples:**

```powershell
Get-TfcReservedTagKey -Organization "my-org"
```

---

## Get-TfcRun

**Synopsis:** Gets runs for a workspace

**Description:** Retrieves runs from an HCP Terraform workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Status** (string[]): Only list runs in one of these states, such as planned, applied or errored
- **StatusGroup** (string): Only list runs in this group of states
- **Operation** (string[]): Only list runs with one of these operations, such as plan_only, plan_and_apply, save_plan, refresh_only, destroy or empty_apply
- **Source** (string[]): Only list runs from one of these sources, such as tfe-ui, tfe-api or tfe-configuration-version
- **AgentPoolName** (string[]): Only list runs that used one of these agent pools
- **Timeframe** (string): Only list runs of this year, such as 2027. The word year stands for the past year
- **Search** (string): Only list runs with this text in the VCS user name, commit, run ID or message. HCP Terraform ignores it next to -SearchUser or -SearchCommit
- **SearchUser** (string): Only list runs of this VCS user
- **SearchCommit** (string): Only list runs of this commit

**Examples:**

```powershell
Get-TfcRun -WorkspaceId "ws-123"
```

```powershell
Get-TfcRun -WorkspaceId "ws-123" -Status errored, policy_soft_failed -AllPages
```

---

## Get-TfcRunDetails

**Synopsis:** Get detailed run information

**Description:** Retrieves detailed information about a specific run including relationships and additional data

**Parameters:**

- **RunId** (string): The ID of the run (format: run-xxxxx)

**Examples:**

```powershell
Get-TfcRunDetails -RunId run-abc123
```

---

## Get-TfcRunEvent

**Synopsis:** Gets run events

**Description:** Retrieves timeline events for a run (creation, status changes, etc.)

**Parameters:**

- **RunId** (string): The ID of the run

**Examples:**

```powershell
Get-TfcRunEvent -RunId "run-123"
```

---

## Get-TfcRunPermission

**Synopsis:** Gets run permissions for the current user

**Description:** Retrieves the permissions the current user has on a specific run

**Parameters:**

- **RunId** (string): The ID of the run

**Examples:**

```powershell
Get-TfcRunPermission -RunId "run-123"
```

---

## Get-TfcRunTask

**Synopsis:** Gets run tasks for an organization

**Description:** Retrieves run tasks configured in an organization

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcRunTask -Organization "my-org"
```

---

## Get-TfcRunTaskConfig

**Synopsis:** Gets the run task configurations of a project or an organization

**Description:** Retrieves the configurations that attach run tasks to a project, or the one that attaches a run task to the whole organization.

**Parameters:**

- **Organization** (string): The name of the organization
- **ProjectId** (string): The ID of the project
- **AllPages** (switch): Switch to retrieve all pages of results
- **RunTaskId** (string): The ID of a run task, to get its configuration for the whole organization

**Examples:**

```powershell
Get-TfcRunTaskConfig -Organization "my-org" -RunTaskId "task-123"
```

```powershell
Get-TfcRunTaskConfig -Organization "my-org" -ProjectId "prj-123"
```

---

## Get-TfcRunTaskDetails

**Synopsis:** Gets details of a run task

**Description:** Retrieves details of a specific run task by ID

**Parameters:**

- **TaskId** (string): The run task ID
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcRunTaskDetails -TaskId "task-abc123"
```

---

## Get-TfcRunTaskIntegration

**Synopsis:** Lists the services that HCP Terraform has run tasks for

**Description:** Retrieves the integrations that a run task can use, with the stages and settings of each.

**Parameters:**

- **Search** (string): Only list integrations with this text in their name
- **IncludeInactive** (switch): Also list integrations that are not active
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRunTaskIntegration
```

---

## Get-TfcRunTaskResultBody

**Synopsis:** Gets the data of a run task of HCP Terraform

**Description:** Retrieves the data of a result from a run task that runs in HCP Terraform itself. Results of other services have none, and the answer
is 404.

**Parameters:**

- **TaskResultId** (string): The ID of the run task result (format: taskrs-xxxxx)

**Examples:**

```powershell
Get-TfcRunTaskResultBody -TaskResultId "taskrs-123"
```

---

## Get-TfcRunTaskResultDetails

**Synopsis:** Get detailed run task result information

**Description:** Retrieves detailed information about a specific run task result

**Parameters:**

- **TaskResultId** (string): The ID of the task result (format: taskrs-xxxxx)

**Examples:**

```powershell
Get-TfcRunTaskResultDetails -TaskResultId taskrs-abc123
```

---

## Get-TfcRunTaskResultOutcome

**Synopsis:** Gets the findings of a run task

**Description:** Retrieves the outcomes that a service sent with its run task result, each with a description, tags and a link.
When body-uploaded is true, the outcome also has a text in Markdown.

**Parameters:**

- **TaskResultId** (string): The ID of the run task result (format: taskrs-xxxxx), to list all its outcomes
- **OutcomeId** (string): The ID of one outcome (format: taskrso-xxxxx)
- **Body** (switch): Get the text of the outcome in place of its description, tags and link
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRunTaskResultOutcome -TaskResultId "taskrs-123"
```

```powershell
Get-TfcRunTaskResultOutcome -OutcomeId "taskrso-123" -Body
```

---

## Get-TfcRunTaskStage

**Synopsis:** Gets run task stages

**Description:** Retrieves the run task stages for a run (pre-plan, post-plan, pre-apply, post-apply)

**Parameters:**

- **RunId** (string): The ID of the run
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRunTaskStage -RunId "run-123"
```

---

## Get-TfcRunTaskStageDetails

**Synopsis:** Gets one task stage

**Description:** Retrieves a stage of a run in which run tasks or policies run, with its status and the IDs of its results.

**Parameters:**

- **TaskStageId** (string): The ID of the task stage (format: ts-xxxxx)

**Examples:**

```powershell
Get-TfcRunTaskStageDetails -TaskStageId "ts-123"
```

---

## Get-TfcRunTaskWorkspace

**Synopsis:** Lists the workspaces that use a run task

**Description:** Retrieves the connections between a run task and workspaces, with the stages and the enforcement level of each.

**Parameters:**

- **RunTaskId** (string): The ID of the run task (format: task-xxxxx)
- **Include** (string[]): Also return these related objects, under "included"
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcRunTaskWorkspace -RunTaskId "task-123" -Include workspace
```

---

## Get-TfcRunTrigger

**Synopsis:** Gets run triggers for a workspace

**Description:** Retrieves run triggers that link workspaces together for orchestration

**Parameters:**

- **WorkspaceId** (string): The workspace ID to get triggers for
- **AllPages** (switch): Switch to retrieve all pages of results
- **Type** (string): 'inbound' (default): the triggers that start runs in the workspace. 'outbound': the triggers that start runs in other workspaces.

**Examples:**

```powershell
Get-TfcRunTrigger -WorkspaceId "ws-123"
```

```powershell
Get-TfcRunTrigger -WorkspaceId "ws-123" -Type outbound
```

---

## Get-TfcSCIMConfiguration

**Synopsis:** Gets the SCIM configuration of an organization

**Description:** Shows whether HCP Terraform accepts users and groups from the identity provider of the organization.
Without a configuration the answer is 404. Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Get-TfcSCIMConfiguration -Organization "my-org"
```

---

## Get-TfcSCIMGroup

**Synopsis:** Lists the groups that an identity provider has sent

**Description:** Shows the groups that an identity provider such as Entra ID or Okta manages, with their members. The groups are in Resources.
This needs a SCIM token in TFE_SCIM_TOKEN. Create one only for this, and keep it secret: it can also change users and groups.

**Parameters:**

- **SCIMConfigurationId** (string): The ID of the SCIM configuration (format: scimconf-xxxxx). HCP Terraform needs it, Terraform Enterprise has none
- **GroupId** (string): The ID of one group, which is the id in the answer
- **Name** (string): Only the group with this name
- **ExternalId** (string): Only the group with this ID in the identity provider
- **WithoutMembers** (switch): Leave out the members, which is faster for large groups
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
(Get-TfcSCIMGroup -SCIMConfigurationId "scimconf-abc123" -Name "Platform").Resources.members.display
```

```powershell
(Get-TfcSCIMGroup -WithoutMembers -AllPages).Resources.displayName
```

---

## Get-TfcSCIMToken

**Synopsis:** Lists the SCIM tokens of an organization

**Description:** Retrieves the tokens with which the identity provider signs in, without the tokens themselves. Remove-TfcUserToken deletes one by its ID.
Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **SCIMConfigurationId** (string): The ID of the SCIM configuration (format: scimconf-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcSCIMToken -SCIMConfigurationId (Get-TfcSCIMConfiguration -Organization "my-org").data.id
```

---

## Get-TfcSCIMUser

**Synopsis:** Lists the users that an identity provider has sent

**Description:** Shows the users that an identity provider such as Entra ID or Okta manages: their IDs there, whether they are active, and when they
last changed. The users are in Resources. Get-TfcOrganizationMembership shows all members of an organization.
This needs a SCIM token in TFE_SCIM_TOKEN. Create one only for this, and keep it secret: it can also change users and groups.

**Parameters:**

- **SCIMConfigurationId** (string): The ID of the SCIM configuration (format: scimconf-xxxxx). HCP Terraform needs it, Terraform Enterprise has none
- **UserId** (string): The ID of one user, which is the id in the answer and not the one that starts with user-
- **UserName** (string): Only the user with this user name in the identity provider, such as an email address
- **ExternalId** (string): Only the user with this ID in the identity provider
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
(Get-TfcSCIMUser -SCIMConfigurationId "scimconf-abc123" -AllPages).Resources | Where-Object active -EQ $false
```

```powershell
(Get-TfcSCIMUser -UserName "jane@example.com").Resources.meta.lastModified
```

---

## Get-TfcSSHKey

**Synopsis:** Gets SSH keys for an organization

**Description:** Retrieves SSH keys used for accessing private Git repositories

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcSSHKey -Organization "my-org"
```

---

## Get-TfcSSHKeyDetails

**Synopsis:** Gets an SSH key by ID

**Description:** Retrieves the name of an SSH key. HCP Terraform never returns the key itself.

**Parameters:**

- **SSHKeyId** (string): The ID of the SSH key (format: sshkey-xxxxx)

**Examples:**

```powershell
Get-TfcSSHKeyDetails -SSHKeyId "sshkey-123"
```

---

## Get-TfcStack

**Synopsis:** List stacks in an organization

**Description:** Retrieves a list of stacks for the specified organization

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **PageSize** (int): Number of results per page (default: 20, max: 100)
- **PageNumber** (int): Page number to retrieve (default: 1)
- **AllPages** (switch): Retrieve all pages of results
- **Sort** (string): The order of the list. A minus in front reverses the order

**Examples:**

```powershell
Get-TfcStack -OrganizationName "my-org"
```

```powershell
Get-TfcStack -OrganizationName "my-org" -AllPages
```

---

## Get-TfcStackApproval

**Synopsis:** Gets details for a stack approval

**Description:** Retrieves an approval record by ID. Approvals gate stack deployments that
require manual sign-off before applying.

**Parameters:**

- **StackApprovalId** (string): The stack approval ID

**Examples:**

```powershell
Get-TfcStackApproval -StackApprovalId "sa-abc123"
```

---

## Get-TfcStackConfiguration

**Synopsis:** Get stack configurations

**Description:** Lists the configurations of a stack

**Parameters:**

- **StackId** (string): The ID of the stack
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackConfiguration -StackId "stack-123"
```

---

## Get-TfcStackConfigurationDetails

**Synopsis:** Gets one Stack configuration

**Description:** Retrieves the status of a Stack configuration, its components and deployments.

**Parameters:**

- **StackConfigurationId** (string): The ID of the Stack configuration (format: stc-xxxxx)

**Examples:**

```powershell
Get-TfcStackConfigurationDetails -StackConfigurationId "stc-123"
```

---

## Get-TfcStackConfigurationDiagnostic

**Synopsis:** Lists diagnostics for a stack configuration

**Description:** Retrieves the diagnostic messages produced when parsing/validating a stack configuration

**Parameters:**

- **StackConfigurationId** (string): The stack configuration ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackConfigurationDiagnostic -StackConfigurationId "stackcfg-abc123"
```

---

## Get-TfcStackConfigurationSummary

**Synopsis:** Lists the configurations of a Stack with the state of their deployments

**Description:** Retrieves for each configuration of a Stack how many deployment groups and deployment runs have which status.

**Parameters:**

- **StackId** (string): The ID of the Stack (format: st-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackConfigurationSummary -StackId "st-123" -AllPages
```

---

## Get-TfcStackConfigurationUploadUrl

**Synopsis:** Gets the upload URL for a stack configuration

**Description:** Retrieves the URL used to upload the source bundle for a stack configuration

**Parameters:**

- **StackConfigurationId** (string): The stack configuration ID

**Examples:**

```powershell
Get-TfcStackConfigurationUploadUrl -StackConfigurationId "stackcfg-abc123"
```

---

## Get-TfcStackDeployment

**Synopsis:** List stack deployments

**Description:** Retrieves deployments for a specific stack

**Parameters:**

- **StackId** (string): The ID of the stack
- **PageSize** (int): Number of results per page (default: 20)
- **PageNumber** (int): Page number to retrieve (default: 1)
- **AllPages** (switch): Retrieve all pages of results
- **Search** (string): Only list deployments with this text in their name
- **Sort** (string): The order of the list. A minus in front reverses the order

**Examples:**

```powershell
Get-TfcStackDeployment -StackId "stack-123"
```

---

## Get-TfcStackDeploymentGroup

**Synopsis:** Lists deployment groups for a stack configuration

**Description:** Retrieves the deployment groups associated with a stack configuration. A
deployment group ties one or more deployments together for coordinated execution.

**Parameters:**

- **StackConfigurationId** (string): The stack configuration ID
- **Name** (string): Optional deployment group name to retrieve a specific group by name
- **Status** (string[]): Only list groups with one of these states, such as pending, deploying, succeeded, failed or abandoned
- **Search** (string): Only list groups with this text in their name
- **Sort** (string): The order of the list. A minus in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackDeploymentGroup -StackConfigurationId "stackcfg-abc123"
```

```powershell
Get-TfcStackDeploymentGroup -StackConfigurationId "stackcfg-abc123" -Name "prod-group"
```

---

## Get-TfcStackDeploymentGroupDetails

**Synopsis:** Gets details for a specific stack deployment group

**Description:** Retrieves a deployment group by ID

**Parameters:**

- **StackDeploymentGroupId** (string): The deployment group ID

**Examples:**

```powershell
Get-TfcStackDeploymentGroupDetails -StackDeploymentGroupId "sdg-abc123"
```

---

## Get-TfcStackDeploymentGroupSummary

**Synopsis:** Lists the deployment groups of a Stack configuration with the state of their runs

**Description:** Retrieves for each deployment group of a Stack configuration how many deployment runs have which status.

**Parameters:**

- **StackConfigurationId** (string): The ID of the Stack configuration (format: stc-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackDeploymentGroupSummary -StackConfigurationId "stc-123"
```

---

## Get-TfcStackDeploymentRun

**Synopsis:** Lists the deployment runs of a Stack

**Description:** Retrieves the runs of a deployment group (-StackDeploymentGroupId), of a Stack configuration
(-StackConfigurationId) or of one deployment of a Stack (-StackId and -DeploymentName).

**Parameters:**

- **StackDeploymentGroupId** (string): The deployment group ID
- **StackId** (string): The stack ID (use with -DeploymentName)
- **DeploymentName** (string): The deployment name (use with -StackId)
- **StackConfigurationId** (string): The ID of the Stack configuration (format: stc-xxxxx)
- **Status** (string[]): Only list runs with one of these statuses. Running and pending also match the more detailed statuses, such as deploying and acquiring-lock
- **LatestOnly** (switch): Only list the latest run of each deployment of the group
- **Search** (string): Only list runs with this text in the name of their deployment, or of their deployment group with -StackConfigurationId
- **Sort** (string): The order of the list: deployment, or deployment-group-name with -StackConfigurationId, or status-priority with -StackDeploymentGroupId. A minus in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackDeploymentRun -StackDeploymentGroupId "sdg-abc123"
```

```powershell
Get-TfcStackDeploymentRun -StackConfigurationId "stc-abc123" -Status "failed", "pending-operator" -AllPages
```

```powershell
Get-TfcStackDeploymentRun -StackId "stack-abc123" -DeploymentName "production"
```

---

## Get-TfcStackDeploymentRunDetails

**Synopsis:** Gets details for a stack deployment run

**Description:** Retrieves a single deployment run by ID

**Parameters:**

- **StackDeploymentRunId** (string): The deployment run ID

**Examples:**

```powershell
Get-TfcStackDeploymentRunDetails -StackDeploymentRunId "sdr-abc123"
```

---

## Get-TfcStackDeploymentStep

**Synopsis:** Lists deployment steps for a deployment run

**Description:** Retrieves the individual steps that make up a stack deployment run

**Parameters:**

- **StackDeploymentRunId** (string): The deployment run ID
- **Include** (string[]): Optional related data: stack_operation, stack_operation.policy_evaluation, stack_approval, stack_approval.user or stack_state. The policy evaluation has the ID that Get-TfcStackPolicyEvaluation needs
- **Sort** (string): The order of the list. A minus in front reverses the order
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackDeploymentStep -StackDeploymentRunId "sdr-abc123"
```

```powershell
Get-TfcStackDeploymentStep -StackDeploymentRunId "sdr-abc123" -Include "stack_operation.policy_evaluation"
```

---

## Get-TfcStackDeploymentStepArtifact

**Synopsis:** Gets an artifact produced by a stack deployment step

**Description:** Retrieves an artifact emitted by a deployment step

**Parameters:**

- **StackDeploymentStepId** (string): The deployment step ID
- **Name** (string): The artifact: 'plan-description', 'plan-debug-log', 'apply-description' or 'apply-debug-log'

**Examples:**

```powershell
Get-TfcStackDeploymentStepArtifact -StackDeploymentStepId "sds-abc123" -Name plan-description
```

---

## Get-TfcStackDeploymentStepDetails

**Synopsis:** Gets details for a stack deployment step

**Description:** Retrieves a single deployment step by ID

**Parameters:**

- **StackDeploymentStepId** (string): The deployment step ID
- **Include** (string[]): Optional related data: stack_operation, stack_operation.policy_evaluation, stack_approval, stack_approval.user or stack_state. The policy evaluation has the ID that Get-TfcStackPolicyEvaluation needs

**Examples:**

```powershell
Get-TfcStackDeploymentStepDetails -StackDeploymentStepId "sds-abc123"
```

```powershell
Get-TfcStackDeploymentStepDetails -StackDeploymentStepId "sds-abc123" -Include "stack_operation.policy_evaluation"
```

---

## Get-TfcStackDeploymentStepDiagnostic

**Synopsis:** Lists diagnostics for a stack deployment step

**Description:** Retrieves the diagnostic messages emitted while executing a deployment step

**Parameters:**

- **StackDeploymentStepId** (string): The deployment step ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackDeploymentStepDiagnostic -StackDeploymentStepId "sds-abc123"
```

---

## Get-TfcStackDetails

**Synopsis:** Get details of a specific stack

**Description:** Retrieves detailed information about a stack including its configuration and relationships

**Parameters:**

- **StackId** (string): The ID of the stack

**Examples:**

```powershell
Get-TfcStackDetails -StackId "stack-123"
```

---

## Get-TfcStackDiagnosticDetails

**Synopsis:** Gets a diagnostic of a Stack

**Description:** Retrieves one error or warning of a Stack configuration or deployment step. Get-TfcStackConfigurationDiagnostic and
Get-TfcStackDeploymentStepDiagnostic list them.

**Parameters:**

- **StackDiagnosticId** (string): The ID of the diagnostic

**Examples:**

```powershell
Get-TfcStackDiagnosticDetails -StackDiagnosticId "stf-123"
```

---

## Get-TfcStackOutputConsumer

**Synopsis:** Lists links between the outputs of Stacks

**Description:** Shows which Stacks use the published outputs of a Stack (downstream), or whose outputs the Stack itself uses (upstream).

**Parameters:**

- **StackId** (string): The ID of the Stack (format: st-xxxxx)
- **Direction** (string): downstream for the Stacks that use the outputs of this one, upstream for the Stacks whose outputs this one uses
- **AllPages** (switch): Switch to retrieve all pages of results
- **Sort** (string): Sort by deployment, stack_name, upstream_name or upstream_publish_output_address. A minus sign in front reverses the order

**Examples:**

```powershell
Get-TfcStackOutputConsumer -StackId "st-123" -Direction downstream
```

---

## Get-TfcStackOutputSummary

**Synopsis:** Gets the latest outputs of a Stack

**Description:** Retrieves a summary of the latest outputs of all deployments of a Stack. The answer is 404 as long as the Stack has no outputs.

**Parameters:**

- **StackId** (string): The ID of the Stack (format: st-xxxxx)

**Examples:**

```powershell
Get-TfcStackOutputSummary -StackId "st-123"
```

---

## Get-TfcStackPolicyEvaluation

**Synopsis:** Gets a policy evaluation of a Stack

**Description:** Retrieves the status of a policy evaluation, and how many policies passed and failed for the plan of a deployment.

**Parameters:**

- **StackPolicyEvaluationId** (string): The ID of the policy evaluation (format: speval-xxxxx)
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcStackPolicyEvaluation -StackPolicyEvaluationId "speval-123"
```

---

## Get-TfcStackPolicySetOutcome

**Synopsis:** Lists the policy sets of a policy evaluation of a Stack

**Description:** Retrieves for each policy set how many of its policies passed and failed.

**Parameters:**

- **StackPolicyEvaluationId** (string): The ID of the policy evaluation (format: speval-xxxxx)
- **Status** (string): Only list policy sets with a policy that has this status
- **EnforcementLevel** (string): Only list policy sets with a policy that has this enforcement level. This needs Status
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackPolicySetOutcome -StackPolicyEvaluationId "speval-123"
```

```powershell
Get-TfcStackPolicySetOutcome -StackPolicyEvaluationId "speval-123" -Status "failed" -EnforcementLevel "mandatory"
```

---

## Get-TfcStackPublishedOutput

**Synopsis:** Lists the published outputs of a Stack configuration

**Description:** Retrieves the outputs that a configuration of a Stack publishes for other Stacks.
There are none before the configuration is deployed.

**Parameters:**

- **StackConfigurationId** (string): The ID of the configuration (format: stc-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackPublishedOutput -StackConfigurationId "stc-123"
```

---

## Get-TfcStackState

**Synopsis:** Lists the states of a Stack

**Description:** Retrieves the states of all deployments of a Stack, with their components.

**Parameters:**

- **StackId** (string): The ID of the Stack (format: st-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStackState -StackId "st-123" -AllPages
```

---

## Get-TfcStackStateDescription

**Synopsis:** Gets the content of a Stack state

**Description:** Retrieves the outputs, the components and the resources of a Stack state. Returns nothing as long as the state has no content.

**Parameters:**

- **StackStateId** (string): The ID of the Stack state (format: sts-xxxxx)

**Examples:**

```powershell
Get-TfcStackStateDescription -StackStateId "sts-123"
```

---

## Get-TfcStackStateDetails

**Synopsis:** Gets one state of a Stack

**Description:** Retrieves the deployment, the status and the components of a Stack state.

**Parameters:**

- **StackStateId** (string): The ID of the Stack state (format: sts-xxxxx)

**Examples:**

```powershell
Get-TfcStackStateDetails -StackStateId "sts-123"
```

---

## Get-TfcStateFile

**Synopsis:** Downloads the state file from a state version

**Description:** Downloads the raw Terraform state file content from a state version

**Parameters:**

- **StateVersionId** (string): The ID of the state version
- **OutputPath** (string): Optional path to save the state file

**Examples:**

```powershell
Get-TfcStateFile -StateVersionId "sv-123" -OutputPath "terraform.tfstate"
```

```powershell
Get-TfcStateFile -StateVersionId "sv-123"
```

---

## Get-TfcStateVersion

**Synopsis:** Gets state versions for a workspace

**Description:** Retrieves state versions from an HCP Terraform workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **StateVersionId** (string): Optional state version ID to get a specific version
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Status** (string): Only list state versions with this status

**Examples:**

```powershell
Get-TfcStateVersion -WorkspaceId "ws-123"
```

```powershell
Get-TfcStateVersion -StateVersionId "sv-abc123"
```

---

## Get-TfcStateVersionOutput

**Synopsis:** Gets state version outputs

**Description:** Retrieves outputs from a specific state version

**Parameters:**

- **StateVersionId** (string): The state version ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcStateVersionOutput -StateVersionId "sv-abc123"
```

---

## Get-TfcStateVersionOutputDetails

**Synopsis:** Gets details of a state version output

**Description:** Retrieves details of a specific state version output by ID

**Parameters:**

- **StateVersionOutputId** (string): The state version output ID

**Examples:**

```powershell
Get-TfcStateVersionOutputDetails -StateVersionOutputId "wsout-abc123"
```

---

## Get-TfcSubscription

**Synopsis:** Gets a subscription

**Description:** Retrieves the subscription of an organization, or a subscription by its ID

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **SubscriptionId** (string): The ID of the subscription (format: sub-xxxxx)

**Examples:**

```powershell
Get-TfcSubscription -OrganizationName my-org
```

```powershell
Get-TfcSubscription -SubscriptionId "sub-123"
```

---

## Get-TfcSystemDiagnostics

**Synopsis:** Checks the parts of Terraform Enterprise in detail

**Description:** Runs the checks for the parts of Terraform Enterprise, such as the database and the storage, and shows warnings and errors.
This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Parameters:**

- **Check** (string[]): Only these groups of checks or single checks, such as redis or database.valid_config
- **Node** (string[]): Only these nodes
- **TimeoutSeconds** (int): How long all checks together may take, 1 to 300 seconds

**Examples:**

```powershell
(Get-TfcSystemDiagnostics).checks | Where-Object status -NE "OK"
```

```powershell
Get-TfcSystemDiagnostics -Check redis, database -TimeoutSeconds 60
```

---

## Get-TfcSystemDrainStatus

**Synopsis:** Shows whether a node of Terraform Enterprise can be stopped

**Description:** Shows for each node whether it still works on something. is_safe_to_terminate is $true once a node that was told to finish
has no work left. This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Parameters:**

- **Node** (string[]): Only the nodes with these names
- **Local** (switch): Only the node that gets the request. Set TFE_SYSTEM_ADDRESS to the address of that node, not of a load balancer

**Examples:**

```powershell
(Get-TfcSystemDrainStatus).data.attributes | Select-Object hostname, status, is_safe_to_terminate
```

```powershell
(Get-TfcSystemDrainStatus -Local).is_safe_to_terminate
```

---

## Get-TfcSystemNode

**Synopsis:** Lists the nodes of Terraform Enterprise

**Description:** Shows the IDs of the servers that Terraform Enterprise runs on. Other functions take them as -Node.
This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Examples:**

```powershell
(Get-TfcSystemNode).data
```

---

## Get-TfcSystemReadiness

**Synopsis:** Shows whether Terraform Enterprise is ready

**Description:** Checks the storage, the database and the other parts that Terraform Enterprise needs. A server that is not ready is not an error:
its status is ERROR or DRAINING then. Without -AllNodes it is the node that gets the request, and no token is needed.

**Parameters:**

- **AllNodes** (switch): Check all nodes. This uses the system API, which needs TFE_SYSTEM_TOKEN
- **TimeoutSeconds** (int): How long the check may take, 1 to 30 seconds

**Examples:**

```powershell
(Get-TfcSystemReadiness).status
```

```powershell
Get-TfcSystemReadiness -AllNodes | Where-Object status -NE "OK"
```

---

## Get-TfcSystemSupportBundle

**Synopsis:** Lists the support bundles of Terraform Enterprise

**Description:** Shows the files with information for the support of HashiCorp, or one of them, and whether they are finished.
This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Parameters:**

- **BundleId** (object): The ID of one support bundle, which is the time of the request (format: 2027-01-31T09:21:06Z)
- **Status** (string): Only support bundles with this status: generating, finished or errored
- **Node** (string[]): Only support bundles with these nodes
- **CreatedAfter** (datetime): Only support bundles from after this time
- **CreatedBefore** (datetime): Only support bundles from before this time
- **PageNumber** (int): The page to show
- **PageSize** (int): The number of support bundles on a page, up to 100

**Examples:**

```powershell
(Get-TfcSystemSupportBundle -Status finished).data
```

```powershell
(Get-TfcSystemSupportBundle -BundleId "2027-01-31T09:21:06Z").data.attributes.status
```

---

## Get-TfcSystemUsage

**Synopsis:** Shows how much Terraform Enterprise is used

**Description:** Gets the usage report for HashiCorp, such as the number of workspaces, for servers that cannot send it themselves.
This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Examples:**

```powershell
Get-TfcSystemUsage | ConvertTo-Json -Depth 20 | Set-Content usage.json
```

---

## Get-TfcTeam

**Synopsis:** Gets teams for an organization

**Description:** Retrieves teams from an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results
- **Search** (string): Only list teams with this text in their name
- **Name** (string[]): Only list teams with one of these names

**Examples:**

```powershell
Get-TfcTeam -Organization "my-org"
```

```powershell
Get-TfcTeam -Organization "my-org" -Name "owners", "developers"
```

---

## Get-TfcTeamAccess

**Synopsis:** Gets team access for a workspace

**Description:** Retrieves team access permissions for a specific workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTeamAccess -WorkspaceId "ws-123"
```

---

## Get-TfcTeamDetails

**Synopsis:** Gets details of a team

**Description:** Retrieves details of a specific team by ID

**Parameters:**

- **TeamId** (string): The team ID

**Examples:**

```powershell
Get-TfcTeamDetails -TeamId "team-abc123"
```

---

## Get-TfcTeamMember

**Synopsis:** Lists members of a team

**Description:** Retrieves all organization membership relationships for a specific team

**Parameters:**

- **TeamId** (string): The team ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTeamMember -TeamId "team-abc123"
```

---

## Get-TfcTeamNotificationConfiguration

**Synopsis:** Lists notification configurations for a team

**Description:** Retrieves the notification configurations attached to a team

**Parameters:**

- **TeamId** (string): The team ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTeamNotificationConfiguration -TeamId "team-abc123"
```

---

## Get-TfcTerraformAction

**Synopsis:** Lists the Terraform actions of a workspace

**Description:** Retrieves the actions in the configuration of a workspace, with their last invocation. Terraform actions are operations of a provider
that Terraform runs next to creating and changing resources. New-TfcRun -ActionAddress runs one on its own.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **Provider** (string): Only list actions of this provider, such as aws
- **ModuleAddress** (string): Only list actions of this module, such as module.app. system:root_module stands for the root module
- **InvokedSince** (datetime): Only list actions whose last invocation was at this time or later
- **InvokedUntil** (datetime): Only list actions whose last invocation was at this time or earlier
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTerraformAction -WorkspaceId "ws-123"
```

```powershell
(Get-TfcTerraformAction -WorkspaceId "ws-123" -Provider "aws" -AllPages).data.attributes.address
```

---

## Get-TfcTerraformActionDetails

**Synopsis:** Gets a Terraform action by ID

**Description:** Retrieves a Terraform action, with the number of its invocations.

**Parameters:**

- **ActionId** (string): The ID of the action (format: action-xxxxx)

**Examples:**

```powershell
Get-TfcTerraformActionDetails -ActionId "action-123"
```

---

## Get-TfcTerraformActionFilterOption

**Synopsis:** Lists the values for the filters of Terraform actions

**Description:** With a workspace, lists the providers for Get-TfcTerraformAction.
With an action, lists the users for Get-TfcTerraformActionRunSummary. system:not_a_user stands for invocations without a user.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **ActionId** (string): The ID of the action (format: action-xxxxx)

**Examples:**

```powershell
(Get-TfcTerraformActionFilterOption -WorkspaceId "ws-123").data.attributes.providers
```

```powershell
(Get-TfcTerraformActionFilterOption -ActionId "action-123").data.attributes.'invoked-by'
```

---

## Get-TfcTerraformActionInvocation

**Synopsis:** Lists the invocations of a Terraform action in a run

**Description:** Retrieves the invocations in the order in which they ran, with their result and the resource that triggered them.

**Parameters:**

- **ActionId** (string): The ID of the action (format: action-xxxxx)
- **RunId** (string): The ID of the run (format: run-xxxxx)
- **Status** (string[]): Only list invocations with this result
- **Query** (string): Only list invocations with this text in their key, status, event or resource address
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTerraformActionInvocation -ActionId "action-123" -RunId "run-123"
```

```powershell
Get-TfcTerraformActionInvocation -ActionId "action-123" -RunId "run-123" -Status failed, not_invoked
```

---

## Get-TfcTerraformActionResourceGroup

**Synopsis:** Lists the resources that triggered a Terraform action in a run

**Description:** Retrieves one entry for each resource, with the invocations that it triggered. Invocations of an action on its own are not part of it.

**Parameters:**

- **ActionId** (string): The ID of the action (format: action-xxxxx)
- **RunId** (string): The ID of the run (format: run-xxxxx)
- **Status** (string[]): Only list resources whose invocations had this result
- **Query** (string): Only list resources with this text in their address, or in the key, status or event of an invocation
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTerraformActionResourceGroup -ActionId "action-123" -RunId "run-123"
```

---

## Get-TfcTerraformActionRunSummary

**Synopsis:** Lists the runs that invoked a Terraform action

**Description:** Retrieves one entry for each run, with the number of successful and failed invocations.
Get-TfcTerraformActionInvocation lists the invocations of one run.

**Parameters:**

- **ActionId** (string): The ID of the action (format: action-xxxxx)
- **RunId** (string): Only return the entry of this run (format: run-xxxxx)
- **InvocationMethod** (string[]): Only list runs that invoked the action on its own (direct) or with a resource (lifecycle)
- **Status** (string[]): Only list runs in which the invocations had this result
- **InvokedBy** (string[]): Only list runs of these users. Get-TfcTerraformActionFilterOption lists the names
- **Source** (string[]): Only list runs that were started in this way
- **InvokedSince** (datetime): Only list runs whose last invocation was at this time or later
- **InvokedUntil** (datetime): Only list runs whose last invocation was at this time or earlier
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTerraformActionRunSummary -ActionId "action-123"
```

```powershell
Get-TfcTerraformActionRunSummary -ActionId "action-123" -Status not_successful -InvokedSince (Get-Date).AddDays(-7) -AllPages
```

---

## Get-TfcTerraformPolicyEvaluation

**Synopsis:** Lists the Terraform policy evaluations of a run

**Description:** Retrieves the evaluations of policy sets of the kind tfpolicy, one for each stage of the run. Get-TfcPolicyEvaluationTask
retrieves those of OPA and Sentinel.

**Parameters:**

- **RunId** (string): The ID of the run
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTerraformPolicyEvaluation -RunId "run-123"
```

---

## Get-TfcTerraformPolicyEvaluationDetails

**Synopsis:** Gets one Terraform policy evaluation

**Description:** Retrieves the status of an evaluation, how many policies passed and failed, and whether it can be overridden.

**Parameters:**

- **EvaluationId** (string): The ID of the evaluation (format: tfpeval-xxxxx)
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcTerraformPolicyEvaluationDetails -EvaluationId "tfpeval-123"
```

---

## Get-TfcTerraformPolicySetOutcome

**Synopsis:** Lists the policy sets of a Terraform policy evaluation

**Description:** Retrieves for each policy set how many of its policies passed and failed, with the address of the full results.

**Parameters:**

- **EvaluationId** (string): The ID of the evaluation (format: tfpeval-xxxxx)
- **Status** (string): Only list policy sets with a policy of this status
- **EnforcementLevel** (string): Only list policy sets with a policy of this enforcement level
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcTerraformPolicySetOutcome -EvaluationId "tfpeval-123"
```

```powershell
Get-TfcTerraformPolicySetOutcome -EvaluationId "tfpeval-123" -Status failed -EnforcementLevel mandatory
```

---

## Get-TfcTerraformPolicySetOutcomeDetails

**Synopsis:** Gets the outcome of one policy set of a Terraform policy evaluation

**Description:** Retrieves how many policies of the policy set passed and failed, with the address of the full results.

**Parameters:**

- **OutcomeId** (string): The ID of the policy set outcome (format: tfpsout-xxxxx)

**Examples:**

```powershell
Get-TfcTerraformPolicySetOutcomeDetails -OutcomeId "tfpsout-123"
```

---

## Get-TfcTokenTtlPolicy

**Synopsis:** Lists the rules for how long tokens may last

**Description:** Retrieves the longest lifetime that an organization allows for each type of token. Types without a rule are not in the list.
max-ttl-ms is in milliseconds.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Get-TfcTokenTtlPolicy -Organization "my-org"
```

---

## Get-TfcToolVersion

**Synopsis:** Lists the tool versions of Terraform Enterprise

**Description:** Shows the versions of Terraform, OPA, Sentinel or the Terraform policy plugin that Terraform Enterprise knows, and whether
they are enabled. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Tool** (string): The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
- **ToolVersionId** (string): The ID of the version (format: tool-xxxxx)
- **Version** (string): Only the version with exactly this number. -Search has no effect then
- **Search** (string): Only versions that match this text, such as 1.1
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcToolVersion -Tool terraform -AllPages
```

```powershell
Get-TfcToolVersion -Tool opa -Version "0.55.0"
```

---

## Get-TfcUser

**Synopsis:** Gets a user by ID

**Description:** Retrieves the name and the picture of a user. The ID comes from other answers, for example the members of a team or the creator of a run.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)

**Examples:**

```powershell
Get-TfcUser -UserId "user-123"
```

---

## Get-TfcUserMembership

**Synopsis:** Lists organization memberships for the current user

**Description:** Retrieves all organization memberships for the authenticated user

**Parameters:**

- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)

**Examples:**

```powershell
Get-TfcUserMembership
```

---

## Get-TfcUserToken

**Synopsis:** Gets user tokens

**Description:** Retrieves API tokens for the current user

**Parameters:**

- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcUserToken
```

---

## Get-TfcVariableSet

**Synopsis:** Gets variable sets for an organization

**Description:** Retrieves variable sets from an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list variable sets with this text in their name

**Examples:**

```powershell
Get-TfcVariableSet -Organization "my-org"
```

```powershell
Get-TfcVariableSet -Organization "my-org" -AllPages
```

---

## Get-TfcVariableSetDetails

**Synopsis:** Gets details of a specific variable set

**Description:** Retrieves detailed information about a variable set by its ID

**Parameters:**

- **VariableSetId** (string): The variable set ID

**Examples:**

```powershell
Get-TfcVariableSetDetails -VariableSetId "varset-abc123"
```

---

## Get-TfcVariableSetVariable

**Synopsis:** Gets variables from a variable set

**Description:** Retrieves variables from a variable set. Can list all variables or get a specific variable by ID.

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **VariableId** (string): Optional variable ID to get a specific variable
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcVariableSetVariable -VariableSetId "varset-abc123"
```

```powershell
Get-TfcVariableSetVariable -VariableSetId "varset-abc123" -VariableId "var-xyz789"
```

---

## Get-TfcVCSEvent

**Synopsis:** Gets the VCS events of an organization

**Description:** Retrieves version control system events for debugging VCS connections. Without a period,
HCP Terraform returns the events of the last 10 days.

**Parameters:**

- **Organization** (string): The organization name
- **From** (datetime): Optional start of the period
- **To** (datetime): Optional end of the period
- **Level** (string): Optional level of the events: 'info' or 'error'
- **AllPages** (switch): Switch to retrieve all pages of results
- **OAuthClientId** (string[]): Only list events of these OAuth clients
- **Include** (string[]): Related objects to add to the answer, under included

**Examples:**

```powershell
Get-TfcVCSEvent -Organization "my-org" -Level "error"
```

---

## Get-TfcVcsRepository

**Synopsis:** Checks whether a VCS connection can read a repository

**Description:** Asks the VCS provider for a repository. The attribute exists of the answer says whether it is there and can be read.

**Parameters:**

- **Organization** (string): The organization name
- **OAuthTokenId** (string): The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
- **Repository** (string): The repository, for example my-github-org/my-repo

**Examples:**

```powershell
(Get-TfcVcsRepository -Organization "my-org" -OAuthTokenId "ot-123" -Repository "my-github-org/my-repo").data.attributes.exists
```

---

## Get-TfcVcsRepositoryDirectory

**Synopsis:** Lists the directories of a repository

**Description:** Retrieves the directories of a repository through a VCS connection, for example to choose the working directory of a workspace.
Files are not in the list.

**Parameters:**

- **Organization** (string): The organization name
- **OAuthTokenId** (string): The ID of the OAuth token (format: ot-xxxxx). Get-TfcOAuthToken lists them
- **Repository** (string): The repository, for example my-github-org/my-repo
- **Branch** (string): The branch, tag or commit. Without it, the default branch is used

**Examples:**

```powershell
Get-TfcVcsRepositoryDirectory -Organization "my-org" -OAuthTokenId "ot-123" -Repository "my-github-org/my-repo" -Branch "main"
```

---

## Get-TfcWorkspace

**Synopsis:** Gets workspaces from an organization

**Description:** Retrieves workspaces from an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): Optional workspace name to get a specific workspace
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list workspaces with a name like this text
- **NamePattern** (string): Only list workspaces whose name matches this pattern, with * at the start, the end or both, such as *-prod
- **ProjectId** (string): Only list workspaces of this project
- **Tag** (hashtable): Only list workspaces with all of these tags: a hashtable with the keys and values, such as @{ env = "prod" }. An empty value stands for any value of that key
- **TagName** (string[]): Only list workspaces with all of these tags, for tags without a value
- **ExcludeTagName** (string[]): Leave out workspaces with any of these tags
- **CurrentRunStatus** (string[]): Only list workspaces whose current run is in one of these states
- **Sort** (string): The order of the list. A minus in front reverses the order

**Examples:**

```powershell
Get-TfcWorkspace -Organization "my-org"
```

```powershell
Get-TfcWorkspace -Organization "my-org" -Name "my-workspace"
```

```powershell
Get-TfcWorkspace -Organization "my-org" -AllPages
```

```powershell
Get-TfcWorkspace -Organization "my-org" -Tag @{ env = "prod" } -CurrentRunStatus errored -AllPages
```

---

## Get-TfcWorkspaceEffectiveTagBinding

**Synopsis:** Lists the key-value tags that apply to a workspace

**Description:** Retrieves the tags with a key and a value of the workspace, with those that it inherits from its project.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace

**Examples:**

```powershell
Get-TfcWorkspaceEffectiveTagBinding -WorkspaceId "ws-123"
```

---

## Get-TfcWorkspaceProviderSet

**Synopsis:** Lists the provider sets of a workspace

**Description:** Retrieves the provider sets of one workspace.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcWorkspaceProviderSet -WorkspaceId "ws-123"
```

---

## Get-TfcWorkspaceResource

**Synopsis:** Gets workspace resources

**Description:** Retrieves resources managed by a workspace from the latest state

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcWorkspaceResource -WorkspaceId "ws-123"
```

---

## Get-TfcWorkspaceRunTask

**Synopsis:** Gets workspace run tasks

**Description:** Retrieves run tasks attached to a workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcWorkspaceRunTask -WorkspaceId "ws-123"
```

---

## Get-TfcWorkspaceRunTaskDetails

**Synopsis:** Gets one run task of a workspace

**Description:** Retrieves how a run task is attached to a workspace: its stages and its enforcement level.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **WorkspaceTaskId** (string): The ID of the workspace task (format: wstask-xxxxx)

**Examples:**

```powershell
Get-TfcWorkspaceRunTaskDetails -WorkspaceId "ws-123" -WorkspaceTaskId "wstask-456"
```

---

## Get-TfcWorkspaceTag

**Synopsis:** Gets tags from a workspace

**Description:** Retrieves all tags assigned to a workspace

**Parameters:**

- **Organization** (string): The organization name
- **Workspace** (string): The workspace name
- **WorkspaceId** (string): The ID of the workspace, in place of its organization and name

**Examples:**

```powershell
Get-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace"
```

```powershell
Get-TfcWorkspaceTag -WorkspaceId "ws-abc123"
```

---

## Get-TfcWorkspaceTagBinding

**Synopsis:** Lists the key-value tags of a workspace

**Description:** Retrieves the tags with a key and a value that are set on the workspace itself. Get-TfcWorkspaceEffectiveTagBinding also
returns those that the workspace inherits from its project.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace

**Examples:**

```powershell
Get-TfcWorkspaceTagBinding -WorkspaceId "ws-123"
```

---

## Get-TfcWorkspaceTransfer

**Synopsis:** Lists the transfers of workspaces to other organizations

**Description:** Shows the transfers that you have access to, or one of them, with the status and what it waits for. Only in Terraform Enterprise.

**Parameters:**

- **TransferId** (string): The ID of one transfer (format: wt-xxxxx)
- **IncludeEvents** (switch): Also return what happened in a transfer, such as errors, under "included"
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Get-TfcWorkspaceTransfer -AllPages
```

```powershell
Get-TfcWorkspaceTransfer -TransferId "wt-abc123" -IncludeEvents
```

---

## Get-TfcWorkspaceVariable

**Synopsis:** Gets variables from a workspace

**Description:** Retrieves the variables that a workspace has itself or, with -IncludeVariableSets, also the ones from variable sets

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **VariableId** (string): Only the variable with this ID (format: var-xxxxx)
- **IncludeVariableSets** (switch): Also list the variables that the workspace gets from variable sets

**Examples:**

```powershell
Get-TfcWorkspaceVariable -WorkspaceId "ws-1234567890abcdef"
```

```powershell
Get-TfcWorkspaceVariable -WorkspaceId "ws-1234567890abcdef" -IncludeVariableSets
```

---

## Get-TfcWorkspaceVariableSet

**Synopsis:** Gets variable sets for a workspace

**Description:** Retrieves the variable sets assigned to a workspace or, with -Available, the ones that could be

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **AllPages** (switch): Switch to retrieve all pages of results
- **PageSize** (int): Number of items per page (1-100, default 20)
- **PageNumber** (int): Page number to retrieve (default 1)
- **Search** (string): Only list variable sets with this text in their name
- **Available** (switch): List the variable sets that the workspace does not have yet, but can get

**Examples:**

```powershell
Get-TfcWorkspaceVariableSet -WorkspaceId "ws-abc123"
```

```powershell
Get-TfcWorkspaceVariableSet -WorkspaceId "ws-abc123" -AllPages
```

---

## Grant-TfcAdminPrivilege

**Synopsis:** Grant admin privileges to a user

**Description:** Makes a user a site administrator. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)

**Examples:**

```powershell
Grant-TfcAdminPrivilege -UserId user-abc123
```

---

## Grant-TfcSiteAuditor

**Synopsis:** Makes a user a site auditor

**Description:** Lets a user see everything in all organizations of Terraform Enterprise without changing it. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)

**Examples:**

```powershell
Grant-TfcSiteAuditor -UserId "user-abc123"
```

---

## Invoke-TfcConfigurationUpload

**Synopsis:** Uploads configuration files to a configuration version

**Description:** Uploads a tarball of Terraform configuration files to a configuration version.
The tarball should be gzipped and contain .tf files at the root or in a subdirectory.

**Parameters:**

- **UploadUrl** (string): The upload URL from the configuration version (data.attributes.upload-url)
- **TarballPath** (string): Path to the .tar.gz file containing Terraform configuration

**Examples:**

```powershell
$cv = New-TfcConfigurationVersion -WorkspaceId "ws-abc123"
Invoke-TfcConfigurationUpload -UploadUrl $cv.data.attributes.'upload-url' -TarballPath "./config.tar.gz"
```

---

## Invoke-TfcConfigurationVersionArchive

**Synopsis:** Archives a configuration version

**Description:** Lets HCP Terraform delete the uploaded files of a configuration version. This only works when the API or the CLI created the
version, no run is using it, and it is not the current version of a workspace.

**Parameters:**

- **ConfigurationVersionId** (string): The configuration version ID to archive

**Examples:**

```powershell
Invoke-TfcConfigurationVersionArchive -ConfigurationVersionId "cv-abc123"
```

---

## Invoke-TfcExplorerQuery

**Synopsis:** Queries the explorer of an organization

**Description:** Returns data about the workspaces, Terraform versions, providers or modules of an organization.
HCP Terraform documents the fields and operators of each type:
https://developer.hashicorp.com/terraform/cloud-docs/api-docs/explorer

**Parameters:**

- **Organization** (string): The organization name
- **Type** (string): The view to query: 'workspaces', 'tf_versions', 'providers' or 'modules'
- **Filter** (hashtable[]): Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them. The operator is_within needs two values.
- **Sort** (string): Optional field to sort by; a leading hyphen reverses the order
- **Field** (string[]): Optional fields to return instead of all
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Invoke-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -Filter @{ Field = "workspace_name"; Operator = "contains"; Value = "prod" }
```

```powershell
Invoke-TfcExplorerQuery -Organization "my-org" -Type "workspaces" -Filter @{ Field = "workspace_created_at"; Operator = "is_within"; Value = "2026-01-01", "2026-02-01" }
```

```powershell
Invoke-TfcExplorerQuery -Organization "my-org" -Type "providers" -Sort "-workspace_count" -AllPages
```

---

## Invoke-TfcExplorerView

**Synopsis:** Runs a saved view of the explorer

**Description:** Runs the query of a saved view and returns the current rows.

**Parameters:**

- **Organization** (string): The organization name
- **ViewId** (string): The ID of the saved view (format: sq-xxxxx)
- **AllPages** (switch): Switch to retrieve all pages of results

**Examples:**

```powershell
Invoke-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123" -AllPages
```

---

## Invoke-TfcNoCodeWorkspaceUpgrade

**Synopsis:** Initiates an upgrade for a no-code workspace

**Description:** Triggers an upgrade process for a workspace provisioned from a no-code module

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module (format: nocode-xxxxx)
- **WorkspaceId** (string): The workspace ID to upgrade
- **Variables** (hashtable): Values for the Terraform variables of the module, as a hashtable with the names of the variables. Numbers, booleans, lists and hashtables are converted to HCL
- **SensitiveVariables** (hashtable): The same for values that nobody can read in HCP Terraform afterwards, such as passwords
- **Message** (string): The message of the run for the upgrade

**Examples:**

```powershell
Invoke-TfcNoCodeWorkspaceUpgrade -NoCodeModuleId "nocode-abc123" -WorkspaceId "ws-xyz789"
```

```powershell
Invoke-TfcNoCodeWorkspaceUpgrade -NoCodeModuleId "nocode-abc123" -WorkspaceId "ws-xyz789" -Variables @{ region = "us-east-1" } -Message "Upgrade to 2.0.0"
```

---

## Invoke-TfcOrganizationMembershipInvite

**Synopsis:** Sends an organization membership invitation

**Description:** Invites a user to join an organization via email

**Parameters:**

- **Organization** (string): The name of the organization
- **Email** (string): The email address of the user to invite
- **TeamIds** (string[]): Optional array of team IDs to add the user to

**Examples:**

```powershell
Invoke-TfcOrganizationMembershipInvite -Organization "my-org" -Email "user@example.com"
```

```powershell
Invoke-TfcOrganizationMembershipInvite -Organization "my-org" -Email "user@example.com" -TeamIds @("team-123", "team-456")
```

---

## Invoke-TfcPolicySetVersionUpload

**Synopsis:** Uploads the files of a policy set version

**Description:** Uploads a tar.gz file with the policies and their configuration. New-TfcPolicySetVersion returns the address, which is valid
for one hour.

**Parameters:**

- **UploadUrl** (string): The address from the policy set version (data.links.upload)
- **TarballPath** (string): The path of the tar.gz file

**Examples:**

```powershell
$version = New-TfcPolicySetVersion -PolicySetId "polset-123"
Invoke-TfcPolicySetVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./policies.tar.gz"
```

---

## Invoke-TfcPolicyUpload

**Synopsis:** Uploads policy code content

**Description:** Uploads or updates the code content for a Sentinel or OPA policy

**Parameters:**

- **PolicyId** (string): The policy ID
- **PolicyCode** (string): The policy code content

**Examples:**

```powershell
Invoke-TfcPolicyUpload -PolicyId "pol-123" -PolicyCode $code
```

---

## Invoke-TfcRegistryComponentVersionUpload

**Synopsis:** Uploads the files of a version of a Stack component configuration

**Description:** Uploads a tar.gz file with the files of a component configuration to a version that New-TfcRegistryComponentVersion created.

**Parameters:**

- **UploadUrl** (string): The upload link from the answer of New-TfcRegistryComponentVersion
- **TarballPath** (string): The path of the tar.gz file

**Examples:**

```powershell
$version = New-TfcRegistryComponentVersion -ComponentId "comp-123" -Version "1.0.0"
Invoke-TfcRegistryComponentVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./component.tar.gz"
```

---

## Invoke-TfcRegistryModuleTestConfigUpload

**Synopsis:** Uploads a test configuration to a registry module

**Description:** Uploads a tarball containing test configuration to the upload URL from New-TfcRegistryModuleTestConfigVersion

**Parameters:**

- **UploadUrl** (string): The upload URL from the configuration version response
- **TarballPath** (string): Path to the tar.gz file containing the test configuration

**Examples:**

```powershell
Invoke-TfcRegistryModuleTestConfigUpload -UploadUrl "https://archivist.terraform.io/v1/object/..." -TarballPath "./test-config.tar.gz"
```

---

## Invoke-TfcRegistryModuleVersionUpload

**Synopsis:** Uploads a registry module version tarball

**Description:** Uploads a tarball containing Terraform module source code to a registry module version.
The upload URL is obtained from a previously created module version.

**Parameters:**

- **UploadUrl** (string): The upload URL from the module version (data.links.upload)
- **TarballPath** (string): Path to the .tar.gz file containing the module source code

**Examples:**

```powershell
$version = New-TfcRegistryModuleVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0"
Invoke-TfcRegistryModuleVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./module.tar.gz"
```

---

## Invoke-TfcRegistryProviderPlatformUpload

**Synopsis:** Uploads a registry provider platform binary

**Description:** Uploads a provider platform binary to a registry provider platform.
The upload URL is obtained from a previously created provider platform.

**Parameters:**

- **UploadUrl** (string): The upload URL from the provider platform (data.links.provider-binary-upload)
- **FilePath** (string): Path to the provider binary file to upload (e.g., terraform-provider-custom_1.0.0_linux_amd64.zip)

**Examples:**

```powershell
$platform = New-TfcRegistryProviderPlatform -OrganizationName "my-org" -RegistryName "private" -Namespace "my-org" -Name "custom" -Version "1.0.0" -Os "linux" -Arch "amd64" -Shasum "abc123..." -Filename "terraform-provider-custom_1.0.0_linux_amd64.zip"
Invoke-TfcRegistryProviderPlatformUpload -UploadUrl $platform.data.links.'provider-binary-upload' -FilePath "./terraform-provider-custom_1.0.0_linux_amd64.zip"
```

---

## Invoke-TfcRegistryProviderVersionUpload

**Synopsis:** Uploads the checksums of a registry provider version

**Description:** Uploads the file with the checksums of a provider version, or its signature. New-TfcRegistryProviderVersion returns an address
for each. Invoke-TfcRegistryProviderPlatformUpload uploads the provider itself.

**Parameters:**

- **UploadUrl** (string): The upload URL from the provider version (data.links.shasums-upload or data.links.shasums-sig-upload)
- **FilePath** (string): Path to the file to upload (SHA256SUMS or SHA256SUMS.sig)

**Examples:**

```powershell
$version = New-TfcRegistryProviderVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-org" -Name "custom" -Version "1.0.0" -KeyId "abc123" -Protocols @("5.0")
Invoke-TfcRegistryProviderVersionUpload -UploadUrl $version.data.links.'shasums-upload' -FilePath "./SHA256SUMS"
```

---

## Invoke-TfcRunForceExecute

**Synopsis:** Force executes a run

**Description:** Starts a pending run at once. HCP Terraform cancels all earlier runs of the workspace that are not complete.

**Parameters:**

- **RunId** (string): The run ID to force execute

**Examples:**

```powershell
Invoke-TfcRunForceExecute -RunId "run-abc123"
```

---

## Invoke-TfcStackConfigurationUpload

**Synopsis:** Uploads the files of a Stack configuration

**Description:** Uploads a tar.gz file with the files of a Stack to a configuration that New-TfcStackConfiguration created.
Get-TfcStackConfigurationUploadUrl returns the address. HCP Terraform then starts to plan the deployments.

**Parameters:**

- **UploadUrl** (string): The address from Get-TfcStackConfigurationUploadUrl
- **TarballPath** (string): The path of the tar.gz file

**Examples:**

```powershell
$url = (Get-TfcStackConfigurationUploadUrl -StackConfigurationId "stc-123").data.'source-upload-url'
Invoke-TfcStackConfigurationUpload -UploadUrl $url -TarballPath "./stack.tar.gz"
```

---

## Invoke-TfcStackDeploymentStepAdvance

**Synopsis:** Advances a stack deployment step

**Description:** Signals a paused stack deployment step to proceed to the next stage

**Parameters:**

- **StackDeploymentStepId** (string): The deployment step ID

**Examples:**

```powershell
Invoke-TfcStackDeploymentStepAdvance -StackDeploymentStepId "sds-abc123"
```

---

## Invoke-TfcStackDeploymentStepFail

**Synopsis:** Makes a deployment step of a Stack fail

**Description:** Marks a step of a Stack deployment as failed, for example when it hangs.

**Parameters:**

- **StackDeploymentStepId** (string): The ID of the deployment step (format: sds-xxxxx)
- **Reason** (string): Why the step fails

**Examples:**

```powershell
Invoke-TfcStackDeploymentStepFail -StackDeploymentStepId "sds-123" -Reason "The apply hangs"
```

---

## Invoke-TfcStackFetchLatestVCS

**Synopsis:** Fetches the latest stack configuration from VCS

**Description:** Triggers HCP Terraform to fetch the latest stack configuration from the
connected VCS provider.

**Parameters:**

- **StackId** (string): The stack ID

**Examples:**

```powershell
Invoke-TfcStackFetchLatestVCS -StackId "stack-abc123"
```

---

## Invoke-TfcStateRollback

**Synopsis:** Rollback workspace to previous state

**Description:** Rolls back a workspace to a previous state version. Lock the workspace first.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **StateVersionId** (string): The ID of the state version to roll back to (format: sv-xxxxx)

**Examples:**

```powershell
Invoke-TfcStateRollback -WorkspaceId ws-abc123 -StateVersionId sv-xyz789
```

---

## Invoke-TfcWorkspaceForceUnlock

**Synopsis:** Force unlocks a workspace

**Description:** Force unlocks a workspace, even if it was locked by another user or a run

**Parameters:**

- **WorkspaceId** (string): The workspace ID to force unlock

**Examples:**

```powershell
Invoke-TfcWorkspaceForceUnlock -WorkspaceId "ws-abc123"
```

---

## Lock-TfcWorkspace

**Synopsis:** Locks a workspace

**Description:** Locks a workspace to prevent runs

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The workspace name
- **Reason** (string): Optional reason for locking the workspace

**Examples:**

```powershell
Lock-TfcWorkspace -Organization "my-org" -Name "my-workspace" -Reason "Maintenance"
```

---

## Move-TfcWorkspaceToProject

**Synopsis:** Moves workspace(s) to a project

**Description:** Moves one or more workspaces into a specified project

**Parameters:**

- **ProjectId** (string): The project ID to move workspaces into
- **WorkspaceIds** (string[]): Array of workspace IDs to move into the project

**Examples:**

```powershell
Move-TfcWorkspaceToProject -ProjectId "prj-abc123" -WorkspaceIds @("ws-123", "ws-456")
```

---

## New-TfcAdminBanner

**Synopsis:** Shows an announcement on all pages of Terraform Enterprise

**Description:** Puts a banner on all pages, now or at a given time. There can only be one: delete the old one first. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Title** (string): The heading, up to 100 characters
- **Body** (string): The text, up to 500 characters. It can have HTML
- **Style** (string): How the banner looks: info, warning or critical
- **SignedInOnly** (switch): Do not show the banner on the sign-in page
- **PublishAt** (datetime): Show the banner from this time on. It needs -ExpireAt, too
- **ExpireAt** (datetime): Show the banner until this time. It needs -PublishAt, too

**Examples:**

```powershell
New-TfcAdminBanner -Title "Maintenance" -Body "No runs on Saturday." -Style warning
```

```powershell
New-TfcAdminBanner -Title "Maintenance" -Body "No runs now." -PublishAt "2027-02-06 08:00" -ExpireAt "2027-02-06 12:00"
```

---

## New-TfcAdminSAMLCertificate

**Synopsis:** Adds a certificate of the identity provider

**Description:** Makes Terraform Enterprise trust one more certificate. Add the new one before the identity provider uses it, and delete the old one
later. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Name** (string): A name for the certificate
- **Certificate** (string): The certificate as PEM text

**Examples:**

```powershell
New-TfcAdminSAMLCertificate -Name "Entra ID 2027" -Certificate (Get-Content ./entra.pem -Raw)
```

---

## New-TfcAdminSCIMToken

**Synopsis:** Creates a SCIM token for Terraform Enterprise

**Description:** Creates a token with which an identity provider signs in to the whole server. Only the answer to this request contains the token
(data.attributes.token). Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Description** (string): What the token is for
- **ExpiresAt** (datetime): When the token expires: at least 29 and at most 365 days from now. 365 days is the default

**Examples:**

```powershell
$token = New-TfcAdminSCIMToken -Description "Entra ID" -ExpiresAt (Get-Date).AddDays(90)
$token.data.attributes.token
```

---

## New-TfcAgentPool

**Synopsis:** Creates an agent pool

**Description:** Creates a new agent pool for self-hosted agents. Supports scoping the pool to
specific projects (allowed-projects) and excluding specific workspaces from
using it (excluded-workspaces).

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The agent pool name
- **OrganizationScoped** (bool): Whether the pool is available to all workspaces (default: true)
- **AllowedProjects** (string[]): Array of project IDs allowed to use this pool (only when -OrganizationScoped:$false)
- **ExcludedWorkspaces** (string[]): Array of workspace IDs that should NOT use this pool
- **AllowedWorkspaces** (string[]): The IDs of the workspaces that can use this pool (only when -OrganizationScoped:$false)
- **AllowedStacks** (string[]): The IDs of the Stacks that can use this pool (only when -OrganizationScoped:$false)
- **AllowedModules** (string[]): The IDs of the registry modules whose tests can use this pool (only when -OrganizationScoped:$false)
- **ExcludedStacks** (string[]): The IDs of the Stacks that cannot use this pool
- **ExcludedModules** (string[]): The IDs of the registry modules whose tests cannot use this pool

**Examples:**

```powershell
New-TfcAgentPool -Organization "my-org" -Name "production-agents"
```

```powershell
New-TfcAgentPool -Organization "my-org" -Name "scoped-pool" -OrganizationScoped $false -AllowedProjects @("prj-abc123")
```

---

## New-TfcAgentToken

**Synopsis:** Creates an agent token

**Description:** Creates a new authentication token for agents to register with a pool

**Parameters:**

- **AgentPoolId** (string): The agent pool ID
- **Description** (string): Description for the token

**Examples:**

```powershell
New-TfcAgentToken -AgentPoolId "apool-abc123" -Description "Production agent token"
```

---

## New-TfcChangeRequest

**Synopsis:** Creates a change request

**Description:** Creates a change request on one or more workspaces of an organization

**Parameters:**

- **Organization** (string): The organization name
- **WorkspaceId** (string[]): The IDs of the workspaces that the change request is for (format: ws-xxxxx)
- **Subject** (string): The subject line of the change request
- **Message** (string): The message of the change request, as Markdown

**Examples:**

```powershell
New-TfcChangeRequest -Organization "my-org" -WorkspaceId "ws-abc123" -Subject "Pin the providers" -Message "Please pin every provider version."
```

---

## New-TfcComment

**Synopsis:** Creates a comment on a run

**Description:** Adds a comment to a Terraform run for collaboration

**Parameters:**

- **RunId** (string): The run ID
- **Body** (string): The comment text

**Examples:**

```powershell
New-TfcComment -RunId "run-123" -Body "Approved for production deployment"
```

---

## New-TfcConfigurationVersion

**Synopsis:** Creates a new configuration version

**Description:** Creates a new configuration version for a workspace to prepare for code upload

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **Speculative** (switch): Whether this is a speculative plan (optional, default false)
- **Provisional** (switch): Whether this configuration version can be used for planning (optional)
- **AutoQueueRuns** (bool): Whether to automatically queue a run after upload (optional, default true)

**Examples:**

```powershell
New-TfcConfigurationVersion -WorkspaceId "ws-abc123"
```

```powershell
New-TfcConfigurationVersion -WorkspaceId "ws-abc123" -Speculative -AutoQueueRuns:$false
```

---

## New-TfcExplorerView

**Synopsis:** Saves a view in the explorer

**Description:** Saves a query under a name, so that everybody who can use the explorer of the organization can run it again.
HCP Terraform documents the fields and operators of each type:
https://developer.hashicorp.com/terraform/cloud-docs/api-docs/explorer

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the view
- **Type** (string): The data to query: 'workspaces', 'tf_versions', 'providers' or 'modules'
- **Filter** (hashtable[]): Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them
- **Sort** (string[]): Optional fields to sort by; a leading hyphen reverses the order
- **Field** (string[]): Optional fields to return instead of all

**Examples:**

```powershell
New-TfcExplorerView -Organization "my-org" -Name "Drifted workspaces" -Type "workspaces" -Filter @{ Field = "drifted"; Operator = "is"; Value = "true" }
```

---

## New-TfcGPGKey

**Synopsis:** Creates a new GPG key

**Description:** Uploads a new GPG key to the specified registry

**Parameters:**

- **RegistryName** (string): The registry name (e.g., "private")
- **Namespace** (string): The namespace (organization name)
- **AsciiArmor** (string): The ASCII-armored GPG public key

**Examples:**

```powershell
New-TfcGPGKey -RegistryName "private" -Namespace "my-org" -AsciiArmor "-----BEGIN PGP PUBLIC KEY BLOCK-----..."
```

---

## New-TfcHYOKConfiguration

**Synopsis:** Creates a new HYOK configuration

**Description:** Creates a new Hold Your Own Key (HYOK) configuration for the specified organization

**Parameters:**

- **Organization** (string): The name of the organization
- **Name** (string): The name of the HYOK configuration
- **KekId** (string): The name or identifier of the key encryption key in your key management service
- **AgentPoolId** (string): The ID of the agent pool that reaches the key management service
- **OidcConfigurationId** (string): The ID of the OIDC configuration that gives access to the key management service
- **OidcConfigurationType** (string): The key management service of the OIDC configuration: 'aws', 'azure', 'gcp' or 'vault'
- **KmsOptions** (hashtable): Additional options of some key management services, for example key_region for AWS
- **Primary** (switch): Use this configuration for the encryption. Only one configuration can be the primary one.

**Examples:**

```powershell
New-TfcHYOKConfiguration -Organization "my-org" -Name "prod-key" -KekId "my-key" -AgentPoolId "apool-abc123" -OidcConfigurationId "voidc-abc123" -OidcConfigurationType "vault"
```

---

## New-TfcIPAllowList

**Synopsis:** Creates an IP allowlist (CIDR range list)

**Description:** Creates a new IP allowlist in an organization to scope access by source IP

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The allowlist name
- **Description** (string): Optional description
- **EnforcementScope** (string): Where the allowlist is enforced: 'organization', 'all_agent_pools' or 'selected_agent_pools'. An allowlist for the organization blocks every address that it does not contain.

**Examples:**

```powershell
New-TfcIPAllowList -Organization "my-org" -Name "office-network" -EnforcementScope "selected_agent_pools" -Description "Corporate office IPs"
```

---

## New-TfcMetricsToken

**Synopsis:** Creates a metrics token

**Description:** Creates a token with which a monitoring tool can read from the Metrics Service.
Only the answer to this request contains the token (data.attributes.token).

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the token
- **ExpiresAt** (datetime): When the token expires

**Examples:**

```powershell
$token = New-TfcMetricsToken -Organization "my-org" -Name "grafana"
$token.data.attributes.token
```

---

## New-TfcNoCodeModule

**Synopsis:** Create a no-code module

**Description:** Creates a no-code module for self-service infrastructure provisioning

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryModuleId** (string): The ID of the registry module to use
- **Name** (string): The name of the no-code module
- **Enabled** (bool): Whether the module is enabled for use
- **VersionPin** (string): The version of the module to use. Without it, new workspaces get the latest one
- **VariableOptions** (hashtable): The values that people can choose from, for each variable, such as @{ region = "us-east-1", "eu-west-1"; size = 1, 3 }

**Examples:**

```powershell
New-TfcNoCodeModule -OrganizationName my-org -RegistryModuleId rm-abc123 -Name "S3 Bucket" -Enabled $true
```

---

## New-TfcNoCodeWorkspace

**Synopsis:** Creates a workspace from a no-code module

**Description:** Creates a new workspace using a no-code module for self-service provisioning.
Optionally allows setting variable values for the workspace.

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module (format: nocode-xxxxx)
- **Name** (string): The name for the new workspace
- **Variables** (hashtable): Values for the Terraform variables of the module, as a hashtable with the names of the variables. Numbers, booleans, lists and hashtables are converted to HCL
- **SensitiveVariables** (hashtable): The same for values that nobody can read in HCP Terraform afterwards, such as passwords
- **ProjectId** (string): The ID of the project for the workspace. Without it, the workspace is created in the default project of the organization
- **Description** (string): Optional description for the workspace
- **AutoApply** (switch): Whether to automatically apply successful plans
- **ExecutionMode** (string): Where Terraform runs: 'remote' or 'agent'
- **AgentPoolId** (string): The ID of the agent pool, for the execution mode 'agent'
- **TerraformVersion** (string): The Terraform version to use. Without it, the workspace uses the latest version
- **Message** (string): The message of the first run
- **SourceName** (string): The name of the program that creates the workspace, which HCP Terraform shows with it
- **SourceUrl** (string): The address of the program that creates the workspace

**Examples:**

```powershell
New-TfcNoCodeWorkspace -NoCodeModuleId "nocode-abc123" -Name "my-s3-bucket"
```

```powershell
New-TfcNoCodeWorkspace -NoCodeModuleId "nocode-abc123" -Name "my-s3-bucket" -Variables @{bucket_name="my-bucket"; region="us-east-1"}
```

```powershell
New-TfcNoCodeWorkspace -NoCodeModuleId "nocode-abc123" -Name "my-database" -ProjectId "prj-123" -Variables @{ zones = "a", "b" } -SensitiveVariables @{ password = $password }
```

---

## New-TfcNotificationConfiguration

**Synopsis:** Creates a notification configuration

**Description:** Creates a new notification configuration for a workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **DestinationType** (string): Type: 'slack', 'generic', 'email', or 'microsoft-teams'
- **Name** (string): Configuration name
- **Url** (string): Webhook URL (for slack, generic, microsoft-teams)
- **Enabled** (bool): Whether enabled (default: true)
- **Triggers** (string[]): Array of triggers: 'run:created', 'run:planning', 'run:needs_attention', 'run:applying', 'run:completed', 'run:errored'
- **EmailAddresses** (string[]): Email addresses (for email type)
- **EmailUserIds** (string[]): User IDs to email (for email type)
- **Token** (string): A secret that HCP Terraform signs each message with, so that the receiver can check where it comes from

**Examples:**

```powershell
New-TfcNotificationConfiguration -WorkspaceId "ws-123" -DestinationType "slack" -Name "Slack Alerts" -Url "https://hooks.slack.com/..." -Triggers @("run:completed", "run:errored")
```

---

## New-TfcOAuthClient

**Synopsis:** Creates a new OAuth client

**Description:** Connects an organization to a Git provider, with an access token (OAuthTokenString) or with the key and secret of an OAuth
application.

**Parameters:**

- **Organization** (string): The organization name to create the OAuth client in
- **ServiceProvider** (string): The Git provider. Use ado_services for Azure DevOps Services and ado_server for Azure DevOps Server, and github for every organization on github.com
- **HttpUrl** (string): The HTTP URL of the VCS provider
- **ApiUrl** (string): The API URL of the VCS provider
- **Key** (string): OAuth application key/client ID
- **Secret** (string): OAuth application secret
- **Name** (string): Optional display name for the OAuth client
- **OAuthTokenString** (string): The access token of the Git provider (a personal access token). With it, no OAuth application is needed
- **PrivateKey** (string): The SSH private key of the account in Azure DevOps Server, which needs one
- **RsaPublicKey** (string): The SSH public key of the application link in Bitbucket Data Center. The private key goes into Secret
- **AdoOrganizationName** (string): The name of the Azure DevOps organization, for a token that is limited to one organization
- **ProjectIds** (string[]): Make the client available to these projects only. Without it, the whole organization can use the client
- **AgentPoolId** (string): The agent pool that connects to a Git provider in a private network

**Examples:**

```powershell
New-TfcOAuthClient -Organization "my-org" -ServiceProvider "github" -HttpUrl "https://github.com" -ApiUrl "https://api.github.com" -Key "clientid" -Secret "secret"
```

```powershell
New-TfcOAuthClient -Organization "my-org" -ServiceProvider "ado_services" -HttpUrl "https://dev.azure.com" -ApiUrl "https://dev.azure.com" -OAuthTokenString $token -ProjectIds "prj-123"
```

---

## New-TfcOIDCConfiguration

**Synopsis:** Creates an OIDC configuration for your own encryption keys

**Description:** Describes how HCP Terraform signs in to the key management service of AWS, Azure, Google Cloud or Vault. New-TfcHYOKConfiguration
needs the ID of the result. Hold your own key (HYOK) needs an entitlement of the organization.

**Parameters:**

- **Organization** (string): The organization name
- **RoleArn** (string): The AWS role to assume
- **ClientId** (string): The client ID of the Entra ID application
- **SubscriptionId** (string): The ID of the Azure subscription
- **TenantId** (string): The tenant ID of the Entra ID application
- **ServiceAccountEmail** (string): The Google Cloud service account
- **WorkloadProviderName** (string): The full path of the workload identity provider: projects/<number>/locations/global/workloadIdentityPools/<pool>/providers/<provider>
- **ProjectNumber** (string): The number of the Google Cloud project
- **VaultAddress** (string): The address of Vault
- **VaultRole** (string): The role in the JWT auth method of Vault
- **VaultNamespace** (string): The namespace of the JWT auth method
- **VaultAuthPath** (string): The path of the JWT auth method. The default is jwt
- **VaultCACertificate** (string): The certificate of Vault in Base64, when a public authority did not sign it

**Examples:**

```powershell
New-TfcOIDCConfiguration -Organization "my-org" -RoleArn "arn:aws:iam::123456789012:role/hyok"
```

```powershell
New-TfcOIDCConfiguration -Organization "my-org" -VaultAddress "https://vault.example.com" -VaultRole "hyok" -VaultNamespace "admin"
```

---

## New-TfcOrganization

**Synopsis:** Creates a new organization

**Description:** Creates a new organization in HCP Terraform

**Parameters:**

- **Name** (string): The organization name
- **Email** (string): Admin email address for the organization
- **SessionTimeout** (int): Session timeout in minutes (optional)
- **SessionRemember** (int): Session remember duration in minutes (optional)
- **CollaboratorAuthPolicy** (string): Authentication policy: 'password', 'two_factor_mandatory' (optional)
- **DefaultExecutionMode** (string): Where runs of the workspaces take place by default: remote, local or agent
- **DefaultAgentPoolId** (string): The ID of the agent pool for the default execution mode agent
- **AssessmentsEnforced** (bool): Whether all workspaces have health assessments, whatever their own setting says
- **CostEstimationEnabled** (bool): Whether the plans show estimated costs
- **AllowForceDeleteWorkspaces** (bool): Whether administrators of a workspace can delete it while it still manages resources
- **AggregatedCommitStatusEnabled** (bool): Whether a commit gets one status for all its workspaces
- **SendPassingStatuses** (bool): Whether a commit gets a status from the workspaces whose files it does not change too. Only without -AggregatedCommitStatusEnabled
- **SpeculativePlanManagementEnabled** (bool): Whether a new commit cancels the plans of the commits before it in the same pull request
- **OwnersTeamSamlRoleId** (string): The name of the team in your SAML provider whose members are owners
- **EnforceHyok** (bool): Whether new workspaces encrypt their data with your own key
- **UserTokensEnabled** (bool): Whether user tokens have access to the organization. Without it, only team and organization tokens work

**Examples:**

```powershell
New-TfcOrganization -Name "my-new-org" -Email "admin@example.com"
```

---

## New-TfcOrganizationToken

**Synopsis:** Creates an organization token

**Description:** Creates the API token of an organization, or its audit trails token. An organization has one of each: a new one replaces
the old one, which stops working at once. Get-TfcOrganizationToken shows whether there is one.

**Parameters:**

- **Organization** (string): The organization name
- **ExpiredAt** (string): Optional expiration date (RFC3339 format)
- **AuditTrails** (switch): Create the audit trails token, which can only read the audit trails, in place of the API token

**Examples:**

```powershell
New-TfcOrganizationToken -Organization "my-org"
```

```powershell
New-TfcOrganizationToken -Organization "my-org" -AuditTrails -ExpiredAt "2027-12-31T00:00:00Z"
```

---

## New-TfcPlanExport

**Synopsis:** Creates a plan export

**Description:** Exports the data of a plan, which Sentinel can use as mock data. Get-TfcPlanExport shows when the export is finished, and
Save-TfcPlanExport downloads it. HCP Terraform keeps it for an hour.

**Parameters:**

- **PlanId** (string): The plan ID to export
- **DataType** (string): Export data type: 'sentinel-mock-bundle-v0' or 'opa-bundle-v0'. HashiCorp only documents 'sentinel-mock-bundle-v0'

**Examples:**

```powershell
New-TfcPlanExport -PlanId "plan-abc123" -DataType "sentinel-mock-bundle-v0"
```

---

## New-TfcPolicy

**Synopsis:** Creates a new policy

**Description:** Creates a Sentinel or OPA policy for compliance enforcement

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The policy name
- **Description** (string): Optional policy description
- **Kind** (string): Policy kind: sentinel, opa or tfpolicy
- **EnforcementLevel** (string): Enforcement level. For sentinel: advisory, soft-mandatory or hard-mandatory. For opa: advisory or mandatory. For tfpolicy: advisory, mandatory or mandatory_overridable
- **PolicyCode** (string): The policy code content
- **Query** (string): The query that returns the violations, such as data.terraform.deny. Only for the kind opa, which needs one
- **PolicySetIds** (string[]): The IDs of the policy sets that get the policy

**Examples:**

```powershell
New-TfcPolicy -OrganizationName "my-org" -Name "require-tags" -Kind "sentinel" -EnforcementLevel "soft-mandatory" -PolicyCode $code
```

```powershell
New-TfcPolicy -OrganizationName "my-org" -Name "no-public-buckets" -Kind "opa" -EnforcementLevel "mandatory" -Query "data.terraform.deny" -PolicyCode (Get-Content "./policy.rego" -Raw)
```

---

## New-TfcPolicySet

**Synopsis:** Creates a new policy set

**Description:** Creates a policy set to group policies and target workspaces or projects

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The policy set name
- **Description** (string): Optional policy set description
- **Global** (switch): Whether this is a global policy set (applies to all workspaces)
- **Kind** (string): Policy kind: sentinel, opa or tfpolicy
- **Overridable** (switch): Whether policy checks can be overridden
- **AgentEnabled** (bool): Whether the policies run in the agent, which Sentinel policies need to be overridable. Only for the kind sentinel
- **PolicyToolVersion** (string): The version of Sentinel or OPA that evaluates the policies, such as 0.40.0
- **VcsRepo** (hashtable): The repository with the policies, as a hashtable with identifier, branch, oauth-token-id and so on
- **PoliciesPath** (string): The folder in the repository that has the policies
- **TagMatchingLogic** (string): Whether any or all tag selectors must match a workspace. Add selectors with Add-TfcPolicySetTagSelector
- **WorkspaceIds** (string[]): The IDs of the workspaces that the policy set applies to
- **ProjectIds** (string[]): The IDs of the projects that the policy set applies to
- **StackIds** (string[]): The IDs of the Stacks that the policy set applies to (only for the kind tfpolicy)
- **ExcludedWorkspaceIds** (string[]): The IDs of the workspaces that the policy set leaves out
- **ExcludedProjectIds** (string[]): The IDs of the projects that a global policy set leaves out
- **ExcludedStackIds** (string[]): The IDs of the Stacks that the policy set leaves out (only for the kind tfpolicy)
- **ScopingType** (string): What decides where the policy set applies: explicit for the lists of IDs, tag for -TagSelectors
- **TagSelectors** (hashtable[]): The tags of the workspaces that the policy set applies to (needs -TagMatchingLogic), each a hashtable with key and value, such as @{ key = "env"; value = "prod" }. A global policy set leaves workspaces out with exclude = $true. A workspace or project must have the tag already
- **PolicyUpdatePatterns** (string[]): Patterns for the files of the repository whose changes update the policy set, such as "policies/**/*"

**Examples:**

```powershell
New-TfcPolicySet -OrganizationName "my-org" -Name "production-policies" -Kind "sentinel"
```

```powershell
New-TfcPolicySet -OrganizationName "my-org" -Name "production" -Kind "sentinel" -TagMatchingLogic "any" -TagSelectors @{ key = "env"; value = "prod" }
```

---

## New-TfcPolicySetParameter

**Synopsis:** Creates a new policy set parameter

**Description:** Creates a new parameter for a policy set in HCP Terraform

**Parameters:**

- **PolicySetId** (string): The ID of the policy set to add the parameter to
- **Key** (string): The parameter key/name
- **Value** (string): The parameter value
- **Category** (string): The parameter category: 'policy-set' (default)
- **Sensitive** (switch): Whether the parameter value is sensitive

**Examples:**

```powershell
New-TfcPolicySetParameter -PolicySetId "polset-123" -Key "environment" -Value "production"
```

```powershell
New-TfcPolicySetParameter -PolicySetId "polset-123" -Key "api_key" -Value "secret123" -Sensitive
```

---

## New-TfcPolicySetVersion

**Synopsis:** Creates a policy set version

**Description:** Creates a version of a policy set that takes its policies from files but has no repository. Upload the files with
Invoke-TfcPolicySetVersionUpload.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set

**Examples:**

```powershell
$version = New-TfcPolicySetVersion -PolicySetId "polset-123"
Invoke-TfcPolicySetVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./policies.tar.gz"
```

---

## New-TfcProject

**Synopsis:** Creates a new project

**Description:** Creates a new project in an HCP Terraform organization. Supports project-level
defaults that inherit to workspaces (execution mode, agent pool, auto-destroy).

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The project name
- **Description** (string): Optional description for the project
- **DefaultExecutionMode** (string): Project-level default execution mode for workspaces: 'remote', 'local', or 'agent'
- **DefaultAgentPoolId** (string): Default agent pool ID (required when DefaultExecutionMode is 'agent')
- **AutoDestroyActivityDuration** (string): Inactivity duration before auto-destroy (e.g., "14d", "30d")
- **TagBindings** (hashtable[]): The tags of the project, each a hashtable with key and value. Its workspaces inherit them
- **StacksDefaultExecutionMode** (string): Where runs of the Stacks in the project take place by default: remote or agent
- **StacksDefaultAgentPoolId** (string): The ID of the agent pool for the default execution mode agent of the Stacks

**Examples:**

```powershell
New-TfcProject -Organization "my-org" -Name "production" -Description "Production workspaces"
```

```powershell
New-TfcProject -Organization "my-org" -Name "production" -TagBindings @{ key = "env"; value = "production" }
```

```powershell
New-TfcProject -Organization "my-org" -Name "agent-project" -DefaultExecutionMode "agent" -DefaultAgentPoolId "apool-abc123"
```

---

## New-TfcProjectNotificationConfiguration

**Synopsis:** Creates a project-scoped notification configuration

**Description:** Creates a notification configuration attached to a project. Use the existing
Update/Remove/Test-TfcNotificationConfiguration cmdlets to manage the resource
after creation (the underlying PATCH/DELETE/verify endpoints are shared with
workspace notifications).

**Parameters:**

- **ProjectId** (string): The project ID
- **DestinationType** (string): Type: 'slack', 'generic', 'email', or 'microsoft-teams'
- **Name** (string): Configuration name
- **Url** (string): Webhook URL (for slack, generic, microsoft-teams)
- **Enabled** (bool): Whether enabled (default: true)
- **Triggers** (string[]): Array of triggers
- **EmailAddresses** (string[]): Email addresses (for email type)
- **EmailUserIds** (string[]): User IDs to email (for email type)
- **Token** (string): Optional secure token for authenticity verification
- **EmailAllMembers** (bool): Whether all members of the project get the emails (only for the destination type email)

**Examples:**

```powershell
New-TfcProjectNotificationConfiguration -ProjectId "prj-abc123" -DestinationType "slack" -Name "Project Alerts" -Url "https://hooks.slack.com/..." -Triggers @("run:completed")
```

---

## New-TfcProviderSet

**Synopsis:** Creates a provider set

**Description:** Creates a provider configuration that HCP Terraform adds to the no-code workspaces of the chosen projects, or of the whole organization.
A module without a provider block can then be a no-code module.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the provider set
- **ProviderSource** (string): The full address of the provider, such as registry.terraform.io/hashicorp/aws
- **Configuration** (string): The provider block in HCL
- **Description** (string): A description of the provider set
- **Global** (switch): Use the provider set for every no-code workspace of the organization
- **Priority** (switch): Use this configuration in place of one that is set for a project or workspace
- **ProjectIds** (string[]): The IDs of the projects that use the provider set. Not together with -Global
- **WorkspaceIds** (string[]): The IDs of the workspaces that use the provider set. Not together with -Global

**Examples:**

```powershell
$configuration = @'
provider "aws" {
  region = "us-east-2"
}
'@
New-TfcProviderSet -Organization "my-org" -Name "aws-east" -ProviderSource "registry.terraform.io/hashicorp/aws" -Configuration $configuration -ProjectIds "prj-123"
```

---

## New-TfcQuery

**Synopsis:** Creates a new query run

**Description:** Creates an asynchronous query run against a workspace to retrieve information about
workspace resources and configurations. Queries do not change infrastructure.

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **ConfigurationVersionId** (string): Optional configuration version to query against (defaults to the latest)
- **Variables** (hashtable): Values for input variables, such as @{ region = "us-east-1"; size = 3 }
- **GenerateConfigOut** (bool): Whether the query also writes configuration for the resources that it finds (default: true)
- **PolicyEvaluationOptIn** (bool): Whether the policies of the workspace check the query (default: true)
- **PolicyPaths** (string[]): Folders of the configuration with policies that check the query too

**Examples:**

```powershell
New-TfcQuery -WorkspaceId "ws-abc123"
```

```powershell
New-TfcQuery -WorkspaceId "ws-abc123" -Variables @{ region = "us-east-1" } -GenerateConfigOut $false
```

---

## New-TfcRegistryComponent

**Synopsis:** Publishes a Stack component configuration in the registry

**Description:** Creates a component configuration, either from a repository or for your own uploads:
- With a repository, each tag with a version number becomes a version.
- Without one, create the versions with New-TfcRegistryComponentVersion.

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the component configuration. With a repository, its name is the default
- **VcsRepoIdentifier** (string): The repository, for example my-org/eks-cluster
- **OAuthTokenId** (string): The ID of the OAuth token of the VCS connection (format: ot-xxxxx)
- **GitHubAppInstallationId** (string): The ID of the GitHub App installation, in place of an OAuth token (format: ghain-xxxxx)
- **SourceDirectory** (string): The folder of the component configuration in the repository
- **TagPrefix** (string): Only use tags of the repository that start with this text

**Examples:**

```powershell
New-TfcRegistryComponent -Organization "my-org" -Name "eks-cluster"
```

```powershell
New-TfcRegistryComponent -Organization "my-org" -VcsRepoIdentifier "my-org/eks-cluster" -OAuthTokenId "ot-123"
```

---

## New-TfcRegistryComponentVersion

**Synopsis:** Creates a version of a Stack component configuration

**Description:** Creates a version of a component configuration that has no repository. The answer contains the address for its files,
which Invoke-TfcRegistryComponentVersionUpload uploads.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)
- **Version** (string): The version of the component configuration

**Examples:**

```powershell
$version = New-TfcRegistryComponentVersion -ComponentId "comp-123" -Version "1.0.0"
Invoke-TfcRegistryComponentVersionUpload -UploadUrl $version.data.links.upload -TarballPath "./component.tar.gz"
```

---

## New-TfcRegistryModule

**Synopsis:** Creates a registry module

**Description:** Creates a module in the registry of an organization:
- From a repository. Each tag with a version number becomes a version.
- Without a repository. Create its versions with New-TfcRegistryModuleVersion.
- From the public registry. With Namespace, the public module appears in the registry of the organization.

**Parameters:**

- **Organization** (string): The organization name
- **VcsRepoIdentifier** (string): The VCS repository identifier (e.g., "org/repo")
- **OAuthTokenId** (string): The OAuth token ID for VCS authentication
- **Name** (string): The name of a module without a repository, or of a public module
- **Provider** (string): The provider of a module without a repository, or of a public module, for example aws
- **Namespace** (string): The namespace of a public module, for example terraform-aws-modules
- **Branch** (string): The branch to publish versions from. Without it, every tag with a version number becomes a version
- **InitialVersion** (string): The number of the first version from a branch
- **TestConfig** (hashtable): The tests of the module, a hashtable with the keys of the API, such as @{ "tests-enabled" = $true }. They need -Branch
- **NoCode** (bool): Whether people can create workspaces from the module without writing code

**Examples:**

```powershell
New-TfcRegistryModule -Organization "my-org" -VcsRepoIdentifier "myorg/terraform-aws-vpc" -OAuthTokenId "ot-abc123"
```

```powershell
New-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws"
```

```powershell
New-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws" -Namespace "terraform-aws-modules"
```

---

## New-TfcRegistryModuleTestConfigVersion

**Synopsis:** Creates a configuration version for module tests

**Description:** Creates a new configuration version for testing a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name

**Examples:**

```powershell
New-TfcRegistryModuleTestConfigVersion -Organization "my-org" -ModuleName "vpc" -ProviderName "aws"
```

---

## New-TfcRegistryModuleTestRun

**Synopsis:** Creates a new test run for a registry module

**Description:** Initiates a new test run for a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **ConfigurationVersionId** (string): Optional configuration version ID to use for the test
- **Filters** (string[]): The test files to run, such as "tests/network.tftest.hcl". Without it, all of them run
- **TestDirectory** (string): The folder with the tests (default: tests)
- **Variables** (hashtable): Values for input variables of the tests, such as @{ region = "us-east-1"; size = 3 }
- **Detailed** (switch): Shows the plan or the state of each run block

**Examples:**

```powershell
New-TfcRegistryModuleTestRun -Organization "my-org" -ModuleName "vpc" -ProviderName "aws"
```

---

## New-TfcRegistryModuleTestVariable

**Synopsis:** Creates a test variable for a registry module

**Description:** Creates a new environment variable for testing a private registry module. To set a Terraform variable of the module, put
TF_VAR_ in front of its name

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **Key** (string): The name of the environment variable, such as AWS_REGION, or TF_VAR_region for the Terraform variable "region"
- **Value** (string): The variable value
- **Category** (string): The variable category. Only "env" is possible, which is also the default
- **HCL** (bool): Whether the value is HCL
- **Sensitive** (bool): Whether the variable is sensitive
- **Description** (string): What the variable is for

**Examples:**

```powershell
New-TfcRegistryModuleTestVariable -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -Key "TF_VAR_region" -Value "us-east-1"
```

---

## New-TfcRegistryModuleVersion

**Synopsis:** Create a new registry module version

**Description:** Creates a new version of a registry module

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the module
- **Name** (string): The name of the module
- **Provider** (string): The provider name
- **Version** (string): The version string (e.g., "1.0.0")
- **CommitSha** (string): The commit that the files of the version come from

**Examples:**

```powershell
New-TfcRegistryModuleVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "vpc" -Provider "aws" -Version "1.1.0"
```

---

## New-TfcRegistryProvider

**Synopsis:** Creates a registry provider

**Description:** Creates a private provider in the registry of an organization. With Namespace, a provider of the public registry appears there

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The provider name
- **RegistryName** (string): The registry name (default: "private", or "public" with Namespace)
- **Namespace** (string): The namespace of a public provider, for example hashicorp

**Examples:**

```powershell
New-TfcRegistryProvider -Organization "my-org" -Name "custom-provider"
```

```powershell
New-TfcRegistryProvider -Organization "my-org" -Name "aws" -Namespace "hashicorp"
```

---

## New-TfcRegistryProviderPlatform

**Synopsis:** Create a registry provider platform

**Description:** Adds a new platform to a provider version

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Version** (string): The version string
- **Os** (string): Operating system (e.g., "linux", "darwin", "windows")
- **Arch** (string): Architecture (e.g., "amd64", "arm64", "386")
- **Shasum** (string): SHA256 checksum of the binary
- **Filename** (string): Filename of the binary

**Examples:**

```powershell
New-TfcRegistryProviderPlatform -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "custom" -Version "1.0.0" -Os "linux" -Arch "amd64" -Shasum "abc123..." -Filename "terraform-provider-custom_1.0.0_linux_amd64.zip"
```

---

## New-TfcRegistryProviderVersion

**Synopsis:** Create a new registry provider version

**Description:** Creates a new version of a registry provider

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Version** (string): The version string
- **KeyId** (string): GPG key ID for signing
- **Protocols** (string[]): Array of supported protocol versions (e.g., @("5.0", "6.0"))

**Examples:**

```powershell
New-TfcRegistryProviderVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "custom" -Version "1.0.0" -Protocols @("5.0")
```

---

## New-TfcReservedTagKey

**Synopsis:** Creates a reserved tag key

**Description:** Reserves a tag key of an organization, so that its projects and workspaces use the same key. With DisableOverrides, a
workspace cannot change a tag with this key that it gets from its project.

**Parameters:**

- **Organization** (string): The name of the organization
- **Key** (string): The tag key to reserve
- **DisableOverrides** (bool): Whether workspaces have to use the value that their project has for the key

**Examples:**

```powershell
New-TfcReservedTagKey -Organization "my-org" -Key "environment" -DisableOverrides $true
```

---

## New-TfcRun

**Synopsis:** Creates a new run

**Description:** Creates a new run in an HCP Terraform workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **Message** (string): Optional message for the run
- **IsDestroy** (switch): Whether this is a destroy run
- **AutoApply** (switch): Whether to auto-apply this run. Without it the run waits for a confirmation, also in a workspace that applies runs by itself
- **ConfigurationVersionId** (string): Optional configuration version ID
- **TargetAddrs** (string[]): Optional resource addresses to limit the run to
- **ReplaceAddrs** (string[]): Optional resource addresses to replace, even when they have no changes
- **Variables** (hashtable): Values of Terraform variables for this run only, as a hashtable with the names of the variables. Texts, numbers, booleans, lists and hashtables are converted to HCL
- **PlanOnly** (switch): Only plan: the run cannot be applied
- **TerraformVersion** (string): The Terraform version for this run, such as 1.14.0. Only together with -PlanOnly
- **RefreshOnly** (switch): Only update the state, without changing any resource. Not together with -IsDestroy
- **NoRefresh** (switch): Do not refresh the state before the plan
- **SavePlan** (switch): Save the plan: the run only becomes the current run of the workspace when it is confirmed
- **AllowEmptyApply** (switch): Allow applying a plan without changes, for example to upgrade the state to a new Terraform version
- **AllowConfigGeneration** (switch): Let Terraform write the configuration of resources that import blocks name and that have none
- **DebuggingMode** (switch): Write detailed logs, as TF_LOG=TRACE does
- **ActionAddress** (string): The address of a Terraform action to run on its own, such as action.aws_lambda_invoke.example. Get-TfcTerraformAction lists the addresses. Not together with -TargetAddrs or -IsDestroy

**Examples:**

```powershell
New-TfcRun -WorkspaceId "ws-123" -Message "Deploy new infrastructure"
```

```powershell
New-TfcRun -WorkspaceId "ws-123" -IsDestroy -Message "Destroy test environment"
```

```powershell
New-TfcRun -WorkspaceId "ws-123" -PlanOnly -TerraformVersion "1.14.0" -Message "Try the new Terraform version"
```

```powershell
New-TfcRun -WorkspaceId "ws-123" -Variables @{ region = "us-east-2"; replicas = 3; zones = "a", "b" }
```

```powershell
New-TfcRun -WorkspaceId "ws-123" -ActionAddress "action.aws_lambda_invoke.example"
```

---

## New-TfcRunTask

**Synopsis:** Creates a run task

**Description:** Creates a new run task in an organization. Optionally routes the run task
through a self-hosted agent pool (requires HCP Terraform Premium plan and the
private_run_tasks feature entitlement).

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The run task name
- **Url** (string): The URL of the external service to call
- **HmacKey** (string): Optional HMAC key for request signing
- **Enabled** (bool): Whether the task is enabled (default: true)
- **Description** (string): Optional description
- **AgentPoolId** (string): Optional agent pool ID — when set, requests for this run task are routed through the specified self-hosted agent pool (private run tasks)

**Examples:**

```powershell
New-TfcRunTask -Organization "my-org" -Name "security-scan" -Url "https://scanner.example.com/validate"
```

```powershell
New-TfcRunTask -Organization "my-org" -Name "private-scan" -Url "https://internal.example.com/scan" -AgentPoolId "apool-abc123"
```

---

## New-TfcRunTaskConfig

**Synopsis:** Attaches a run task to an organization or to projects

**Description:** Creates a run task configuration. The run task then applies to every workspace of the organization, or to every workspace
in the given projects. Add-TfcWorkspaceRunTask attaches a run task to one workspace.

**Parameters:**

- **Organization** (string): The name of the organization
- **RunTaskId** (string): The ID of the run task (format: task-xxxxx)
- **EnforcementLevel** (string): What happens when the run task fails: advisory shows a warning, mandatory stops the run
- **Stages** (string[]): The stages in which the run task starts
- **Global** (switch): Apply the run task to every workspace of the organization
- **ProjectIds** (string[]): Apply the run task to the workspaces of the projects with these IDs

**Examples:**

```powershell
New-TfcRunTaskConfig -Organization "my-org" -RunTaskId "task-123" -EnforcementLevel advisory -Global
```

```powershell
New-TfcRunTaskConfig -Organization "my-org" -RunTaskId "task-123" -EnforcementLevel mandatory -Stages pre_plan, post_plan -ProjectIds "prj-123"
```

---

## New-TfcRunTrigger

**Synopsis:** Creates a run trigger

**Description:** Creates a link between a source workspace and a target workspace for run orchestration

**Parameters:**

- **SourceWorkspaceId** (string): The source workspace ID that will trigger runs
- **TargetWorkspaceId** (string): The target workspace ID that will be triggered

**Examples:**

```powershell
New-TfcRunTrigger -SourceWorkspaceId "ws-source123" -TargetWorkspaceId "ws-target456"
```

---

## New-TfcSCIMConfiguration

**Synopsis:** Creates the SCIM configuration of an organization

**Description:** Lets the identity provider of an organization add and remove users and teams. The organization needs single sign-on, and it can have
one SCIM configuration. New-TfcSCIMToken creates the token for the identity provider.
Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **Organization** (string): The organization name
- **Disabled** (switch): Create the configuration without accepting requests yet. Enable-TfcSCIMConfiguration turns it on

**Examples:**

```powershell
New-TfcSCIMConfiguration -Organization "my-org"
```

```powershell
New-TfcSCIMConfiguration -Organization "my-org" -Disabled
```

---

## New-TfcSCIMToken

**Synopsis:** Creates a SCIM token

**Description:** Creates a token with which the identity provider signs in to HCP Terraform.
Only the answer to this request contains the token (data.attributes.token). Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **SCIMConfigurationId** (string): The ID of the SCIM configuration (format: scimconf-xxxxx)
- **Description** (string): A description of the token
- **ExpiresAt** (datetime): When the token expires: at least 30 days and at most one year from now. One year is the default

**Examples:**

```powershell
$token = New-TfcSCIMToken -SCIMConfigurationId "scimconf-123" -Description "Entra ID" -ExpiresAt (Get-Date).AddDays(90)
$token.data.attributes.token
```

---

## New-TfcSSHKey

**Synopsis:** Creates an SSH key

**Description:** Uploads an SSH private key for accessing private Git repositories

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The SSH key name
- **Value** (string): The SSH private key content

**Examples:**

```powershell
$sshKey = Get-Content ~/.ssh/id_rsa -Raw
New-TfcSSHKey -Organization "my-org" -Name "GitHub Key" -Value $sshKey
```

---

## New-TfcStack

**Synopsis:** Create a new stack

**Description:** Creates a Terraform Stack, which can deploy the same configuration several times, for example for each region

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **Name** (string): The name of the stack
- **Description** (string): Optional description of the stack
- **VcsRepoIdentifier** (string): VCS repository identifier (e.g., "org/repo"). Invoke-TfcStackFetchLatestVCS fetches the first configuration from it
- **OAuthTokenId** (string): OAuth token ID for VCS integration
- **ProjectId** (string): The project to create the stack in (default: the default project of the organization)
- **WorkingDirectory** (string): The folder of the repository that has the Stack configuration
- **TriggerPatterns** (string[]): The files whose changes start a new configuration, as glob patterns such as "envs/**/*"
- **SpeculativeEnabled** (bool): Whether pull requests start a plan (default: $false)
- **ExecutionMode** (string): Where Terraform runs: 'remote' or 'agent'. With 'inherit' the Stack uses the mode and the agent pool of its project
- **AgentPoolId** (string): The ID of the agent pool, for the execution mode 'agent'
- **DebuggingMode** (bool): Whether plans and applies write debug logs
- **VcsRepo** (hashtable): Version control repository as a hashtable with the keys of the API, for example for a GitHub App: @{ identifier = "my-org/my-repo"; "github-app-installation-id" = "ghain-123" }

**Examples:**

```powershell
New-TfcStack -OrganizationName "my-org" -Name "production-stack" -Description "Production infrastructure"
```

```powershell
New-TfcStack -OrganizationName "my-org" -Name "network" -ExecutionMode agent -AgentPoolId "apool-123"

Runs Terraform on your own agents
```

---

## New-TfcStackConfiguration

**Synopsis:** Creates a Stack configuration

**Description:** Creates a configuration of a Stack. Where its files come from depends on Source:
- manual: you upload them with Invoke-TfcStackConfigurationUpload. This is the default.
- fetch: HCP Terraform reads them from the repository of the Stack.
- reuse: HCP Terraform takes those of the latest configuration, for example to correct drift or to destroy everything.

**Parameters:**

- **StackId** (string): The ID of the Stack (format: st-xxxxx)
- **Source** (string): Where the files come from: manual, fetch or reuse
- **Speculative** (switch): Only plan the configuration, so that nobody can apply it
- **DestroyAll** (switch): Destroy the infrastructure of all deployments of the Stack

**Examples:**

```powershell
$configuration = New-TfcStackConfiguration -StackId "st-123"
$url = (Get-TfcStackConfigurationUploadUrl -StackConfigurationId $configuration.data.id).data.'source-upload-url'
Invoke-TfcStackConfigurationUpload -UploadUrl $url -TarballPath "./stack.tar.gz"
```

```powershell
New-TfcStackConfiguration -StackId "st-123" -Source "reuse" -DestroyAll
```

---

## New-TfcStateVersion

**Synopsis:** Creates a new state version

**Description:** Creates a new state version in an HCP Terraform workspace

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **StateData** (string): The state JSON data as a string
- **MD5** (string): MD5 hash of the state data
- **Serial** (int): The serial number for the state
- **Lineage** (string): The lineage for the state
- **Force** (switch): Force push even if serial/lineage don't match
- **JsonState** (string): The output of 'terraform show -json' for this state
- **JsonStateOutputs** (string): The outputs of this state as JSON, as in the values of 'terraform show -json'. With it, the outputs of the workspace are there at once
- **RunId** (string): The ID of the run that made this state

**Examples:**

```powershell
$stateJson = Get-Content ./terraform.tfstate -Raw
New-TfcStateVersion -WorkspaceId "ws-123" -StateData $stateJson -MD5 "abc123..." -Serial 1
```

---

## New-TfcStateVersionJson

**Synopsis:** Creates a new state version with JSON content

**Description:** Creates a new state version by uploading JSON state content

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **StateJson** (object): The JSON state content as a string or hashtable
- **MD5Hash** (string): MD5 hash of the state content (auto-calculated if not provided)
- **Serial** (int): Serial number for the state version (auto-incremented if not provided)
- **Force** (switch): Force creation without confirmation

**Examples:**

```powershell
New-TfcStateVersionJson -WorkspaceId "ws-123" -StateJson $stateContent
```

```powershell
$state = Get-Content terraform.tfstate -Raw | ConvertFrom-Json
New-TfcStateVersionJson -WorkspaceId "ws-123" -StateJson $state -Force
```

---

## New-TfcSystemSupportBundle

**Synopsis:** Creates a support bundle of Terraform Enterprise

**Description:** Starts to collect information for the support of HashiCorp, such as logs. Get-TfcSystemSupportBundle shows when it is finished,
and Save-TfcSystemSupportBundle downloads it. This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Parameters:**

- **Node** (string[]): Only from these nodes

**Examples:**

```powershell
$bundle = New-TfcSystemSupportBundle
Get-TfcSystemSupportBundle -BundleId $bundle.data.id
```

---

## New-TfcTeam

**Synopsis:** Creates a new team

**Description:** Creates a new team in an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The team name
- **Visibility** (string): Team visibility: 'secret' (default), 'organization'
- **OrganizationAccess** (hashtable): Hashtable of organization-level permissions (manage-workspaces, manage-policies, etc.)
- **SsoTeamId** (string): The ID of the group in your identity provider that belongs to the team. With single sign-on, HCP Terraform adds the people of this group to the team
- **AllowMemberTokenManagement** (bool): Whether the members of the team can manage its tokens (default: $true)

**Examples:**

```powershell
New-TfcTeam -Organization "my-org" -Name "developers"
```

```powershell
New-TfcTeam -Organization "my-org" -Name "developers" -SsoTeamId "my-identity-provider-group" -AllowMemberTokenManagement $false
```

```powershell
New-TfcTeam -Organization "my-org" -Name "admins" -OrganizationAccess @{ "manage-workspaces" = $true }
```

---

## New-TfcTeamNotificationConfiguration

**Synopsis:** Creates a team-scoped notification configuration

**Description:** Creates a notification configuration attached to a team. Use the existing
Update/Remove/Test-TfcNotificationConfiguration cmdlets to manage the resource
after creation.

**Parameters:**

- **TeamId** (string): The team ID
- **DestinationType** (string): Type: 'slack', 'generic', 'email', or 'microsoft-teams'
- **Name** (string): Configuration name
- **Url** (string): Webhook URL (for slack, generic, microsoft-teams)
- **Enabled** (bool): Whether enabled (default: true)
- **Triggers** (string[]): Array of triggers
- **EmailAddresses** (string[]): Email addresses (for email type)
- **EmailUserIds** (string[]): User IDs to email (for email type)
- **Token** (string): Optional secure token for authenticity verification
- **EmailAllMembers** (bool): Whether all members of the team get the emails (only for the destination type email)

**Examples:**

```powershell
New-TfcTeamNotificationConfiguration -TeamId "team-abc123" -DestinationType "slack" -Name "Team Alerts" -Url "https://hooks.slack.com/..."
```

---

## New-TfcTeamToken

**Synopsis:** Creates a team token

**Description:** Generates an API token for a team. A team can have several tokens, each with its own description. Without -Description, the new
token replaces the token of the team that has no description.

**Parameters:**

- **TeamId** (string): The team ID
- **ExpiredAt** (string): Optional expiration date (RFC3339 format)
- **Description** (string): What the token is for. No other token of the team may have the same description

**Examples:**

```powershell
New-TfcTeamToken -TeamId "team-abc123"
```

```powershell
New-TfcTeamToken -TeamId "team-abc123" -Description "deployment" -ExpiredAt "2027-12-31T00:00:00Z"
```

---

## New-TfcToolVersion

**Synopsis:** Adds a tool version to Terraform Enterprise

**Description:** Makes a version of Terraform, OPA, Sentinel or the Terraform policy plugin available. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Tool** (string): The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
- **Version** (string): The version number, such as 1.17.2 or 1.17.2-internal
- **Archs** (hashtable[]): A hashtable for each build, with url (the download address), sha (the SHA-256 checksum), os and arch. Without os and arch it is linux and amd64
- **Official** (bool): Whether this is an official release. An official version cannot be removed
- **Enabled** (bool): Whether workspaces and policy sets may use the version
- **Beta** (bool): Whether this is a beta version
- **Deprecated** (bool): Whether the version is deprecated
- **DeprecatedReason** (string): Why the version is deprecated

**Examples:**

```powershell
New-TfcToolVersion -Tool terraform -Version "1.17.2" -Archs @{ url = "https://example.com/terraform_1.17.2_linux_amd64.zip"; sha = "63a5a4..." }
```

```powershell
New-TfcToolVersion -Tool opa -Version "1.0.0" -Enabled $false -Archs @(
    @{ url = "https://example.com/opa_linux_amd64_static"; sha = "633829..."; os = "linux"; arch = "amd64" }
    @{ url = "https://example.com/opa_linux_arm64_static"; sha = "883e22..."; os = "linux"; arch = "arm64" }
)
```

---

## New-TfcUserImpersonation

**Synopsis:** Impersonate a user

**Description:** Creates an impersonation token to act as another user. The audit log records it. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user to impersonate (format: user-xxxxx)

**Examples:**

```powershell
New-TfcUserImpersonation -UserId user-abc123
```

---

## New-TfcUserToken

**Synopsis:** Creates a user token

**Description:** Generates a new API token for the current user

**Parameters:**

- **Description** (string): Description for the token
- **ExpiredAt** (string): Optional expiration date (RFC3339 format)

**Examples:**

```powershell
New-TfcUserToken -Description "CI/CD Pipeline Token"
```

---

## New-TfcVariableSet

**Synopsis:** Creates a new variable set

**Description:** Creates a new variable set in an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The variable set name
- **Description** (string): Optional description for the variable set
- **Global** (switch): Whether this variable set should be applied to all workspaces
- **Priority** (switch): Whether variable set variables override workspace variables (optional)

**Examples:**

```powershell
New-TfcVariableSet -Organization "my-org" -Name "aws-creds"
```

```powershell
New-TfcVariableSet -Organization "my-org" -Name "global-vars" -Global -Description "Global variables"
```

---

## New-TfcVariableSetVariable

**Synopsis:** Creates a variable in a variable set

**Description:** Creates a new variable within a variable set, supporting both Terraform and environment variable categories

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **Key** (string): The variable name/key
- **Value** (string): The variable value
- **Description** (string): Optional description for the variable
- **Category** (string): The variable category ('terraform' or 'env', default: 'terraform')
- **Sensitive** (bool): Whether the variable is sensitive (default: false)
- **HCL** (bool): Whether the variable should be parsed as HCL (default: false)

**Examples:**

```powershell
New-TfcVariableSetVariable -VariableSetId "varset-abc123" -Key "region" -Value "us-east-1" -Category "terraform"
```

---

## New-TfcWorkspace

**Synopsis:** Creates a new workspace

**Description:** Creates a new workspace in an HCP Terraform organization

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The workspace name
- **TerraformVersion** (string): The Terraform version to use (default: "latest")
- **WorkingDirectory** (string): The working directory for Terraform operations
- **Description** (string): Optional description for the workspace
- **AutoApply** (switch): Whether to automatically apply successful plans
- **VcsRepo** (hashtable): VCS repository configuration (hashtable with repo-identifier, branch, etc.)
- **ProjectId** (string): The ID of the project for the workspace. Without it, the workspace is created in the default project of the organization
- **ExecutionMode** (string): Where Terraform runs: 'remote', 'local' or 'agent'. Without it, the workspace uses the mode of its project
- **AgentPoolId** (string): The ID of the agent pool, for the execution mode 'agent'
- **AutoApplyRunTrigger** (bool): Whether to automatically apply the runs that a run trigger starts
- **QueueAllRuns** (bool): Whether a change in the repository starts a run before the first run was started by hand
- **SpeculativeEnabled** (bool): Whether pull requests start a plan (default: $true)
- **FileTriggersEnabled** (bool): Whether only changes of certain files start a run. With $false every push starts one (default: $true)
- **TriggerPatterns** (string[]): The files whose changes start a run, as glob patterns such as "modules/**/*.tf"
- **GlobalRemoteState** (bool): Whether all workspaces of the organization can read the state of this one
- **AllowDestroyPlan** (bool): Whether destroy plans are allowed (default: $true)
- **AssessmentsEnabled** (bool): Whether health assessments, such as drift detection, run. HCP Terraform ignores this without an error when the plan of the organization does not have them
- **AutoDestroyAt** (datetime): When to destroy the resources of the workspace. HCP Terraform ignores this without an error when the plan of the organization does not have it
- **AutoDestroyActivityDuration** (string): Destroy the resources after this time without activity, in days or hours, such as "14d" or "24h". HCP Terraform ignores this without an error when the plan of the organization does not have it
- **TagBindings** (hashtable[]): The tags of the workspace, each a hashtable with key and value
- **SourceName** (string): The name of the program that creates the workspace, which HCP Terraform shows with it
- **SourceUrl** (string): The address of the program that creates the workspace
- **HyokEnabled** (bool): Whether to encrypt the artifacts of the workspace with your own key. HCP Terraform ignores this without an error when the organization does not have it
- **TriggerPrefixes** (string[]): Folders of the repository, next to the working directory, whose changes start a run. Use -TriggerPatterns or this
- **ProjectRemoteState** (bool): Whether all workspaces of the project can read the state (Terraform Enterprise only). Do not use it together with -GlobalRemoteState

**Examples:**

```powershell
New-TfcWorkspace -Organization "my-org" -Name "new-workspace"
```

```powershell
New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -AutoApply -TerraformVersion "1.5.0"
```

```powershell
New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -ProjectId "prj-123" -ExecutionMode agent -AgentPoolId "apool-123"

Creates the workspace in a project and runs Terraform on your own agents
```

```powershell
New-TfcWorkspace -Organization "my-org" -Name "new-workspace" -TagBindings @{ key = "env"; value = "test" }
```

---

## New-TfcWorkspaceTransfer

**Synopsis:** Moves a workspace to another organization

**Description:** Copies a workspace with its runs, states, variables and tags to another organization. Then the transfer waits until
Resume-TfcWorkspaceTransfer approves it, and deletes the workspace in the old organization. The new workspace keeps the ID.
Connections to a repository, SSH keys, variable sets, notifications, run triggers, agent pools, run tasks and team access are not
copied. It needs a user token of a site administrator or of an owner of both organizations. Only in Terraform Enterprise.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace to move (format: ws-xxxxx). It must not be locked
- **DestinationOrganizationId** (string): The ID of the other organization (format: org-xxxxx), data.attributes.external-id of Get-TfcOrganization
- **DestinationProjectId** (string): The ID of a project in the other organization (format: prj-xxxxx)
- **NamePrefix** (string): A text to put before the name of the workspace
- **NameSuffix** (string): A text to put after the name of the workspace
- **HistorySince** (datetime): Only copy runs and states after this time. The default is all
- **SkipVariables** (switch): Do not copy the variables
- **SkipPolicySets** (switch): Do not connect policy sets that have the same name in the other organization
- **CleanupOnFailure** (switch): Delete the new workspace when the transfer fails
- **AutoApprove** (switch): Delete the workspace in the old organization without waiting for an approval

**Examples:**

```powershell
New-TfcWorkspaceTransfer -WorkspaceId "ws-abc123" -DestinationOrganizationId "org-abc123" -DestinationProjectId "prj-abc123"
```

---

## Remove-TfcAdminBanner

**Synopsis:** Removes an announcement from Terraform Enterprise

**Description:** Stops showing a banner. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **BannerId** (string): The ID of the banner (format: ab-xxxxx)

**Examples:**

```powershell
Remove-TfcAdminBanner -BannerId "ab-abc123"
```

---

## Remove-TfcAdminOrganization

**Synopsis:** Deletes an organization of Terraform Enterprise

**Description:** Deletes an organization with all its workspaces, also when you are not a member of it. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Organization** (string): The name of the organization

**Examples:**

```powershell
Remove-TfcAdminOrganization -Organization "my-org"
```

---

## Remove-TfcAdminSAMLCertificate

**Synopsis:** Deletes a certificate of the identity provider

**Description:** Makes Terraform Enterprise stop trusting a certificate. While SAML is on, the last certificate cannot be deleted. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **CertificateId** (string): The ID of the certificate (format: idpc-xxxxx)

**Examples:**

```powershell
Remove-TfcAdminSAMLCertificate -CertificateId "idpc-abc123"
```

---

## Remove-TfcAdminSCIMToken

**Synopsis:** Deletes a SCIM token of Terraform Enterprise

**Description:** Deletes a token with which an identity provider signs in to the whole server. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TokenId** (string): The ID of the token (format: at-xxxxx)

**Examples:**

```powershell
Remove-TfcAdminSCIMToken -TokenId "at-abc123"
```

---

## Remove-TfcAdminTeamSCIMGroup

**Synopsis:** Disconnects a team from its group of the identity provider

**Description:** Ends the connection of a team with a SCIM group. The current members stay in the team. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TeamId** (string): The ID of the team (format: team-xxxxx)

**Examples:**

```powershell
Remove-TfcAdminTeamSCIMGroup -TeamId "team-abc123"
```

---

## Remove-TfcAdminUserToken

**Synopsis:** Deletes tokens of any users

**Description:** Deletes up to 100 API tokens of users of Terraform Enterprise. When one of them cannot be deleted, none is. Your own token is
refused. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TokenIds** (string[]): The IDs of the tokens (format: at-xxxxx)

**Examples:**

```powershell
Remove-TfcAdminUserToken -TokenIds "at-1", "at-2"
```

---

## Remove-TfcAdminWorkspace

**Synopsis:** Deletes a workspace of any organization

**Description:** Deletes a workspace with its state, also when you are not a member of its organization. It does not destroy the resources.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)

**Examples:**

```powershell
Remove-TfcAdminWorkspace -WorkspaceId "ws-abc123"
```

---

## Remove-TfcAgent

**Synopsis:** Deletes an agent

**Description:** Removes a specific agent by ID

**Parameters:**

- **AgentId** (string): The agent ID to delete

**Examples:**

```powershell
Remove-TfcAgent -AgentId "agent-abc123"
```

---

## Remove-TfcAgentPool

**Synopsis:** Removes an agent pool

**Description:** Deletes an agent pool from an organization

**Parameters:**

- **AgentPoolId** (string): The agent pool ID to delete

**Examples:**

```powershell
Remove-TfcAgentPool -AgentPoolId "apool-abc123"
```

---

## Remove-TfcAgentToken

**Synopsis:** Removes an agent token

**Description:** Deletes an agent authentication token

**Parameters:**

- **AgentTokenId** (string): The agent token ID to delete

**Examples:**

```powershell
Remove-TfcAgentToken -AgentTokenId "at-abc123"
```

---

## Remove-TfcBackingData

**Synopsis:** Deletes the files of a plan, apply, assessment, configuration version or state version

**Description:** Marks the files for deletion. Terraform Enterprise deletes them after some days, and until then Restore-TfcBackingData brings them
back. The current configuration version and the current state version cannot be deleted. Only in Terraform Enterprise.

**Parameters:**

- **Type** (string): What the ID belongs to: plan, apply, assessment, configuration-version or state-version
- **Id** (string): The ID of the plan, apply, assessment, configuration version or state version
- **Permanent** (switch): Delete files for good that are already marked for deletion. Nothing can bring them back

**Examples:**

```powershell
Remove-TfcBackingData -Type state-version -Id "sv-abc123"
```

```powershell
Remove-TfcBackingData -Type state-version -Id "sv-abc123" -Permanent
```

---

## Remove-TfcDataRetentionPolicy

**Synopsis:** Removes a data retention policy

**Description:** Removes the policy of a workspace, an organization, or all organizations. Then the policy of the organization or of all organizations
applies, and without one, Terraform Enterprise keeps all data. Only in Terraform Enterprise.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **Organization** (string): The name of the organization
- **SiteWide** (switch): The setting for all organizations. Only for site administrators

**Examples:**

```powershell
Remove-TfcDataRetentionPolicy -WorkspaceId "ws-abc123"
```

---

## Remove-TfcExplorerView

**Synopsis:** Deletes a saved view of the explorer

**Description:** Deletes the saved view. The data that it shows stays.

**Parameters:**

- **Organization** (string): The organization name
- **ViewId** (string): The ID of the saved view (format: sq-xxxxx)

**Examples:**

```powershell
Remove-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123"
```

---

## Remove-TfcGPGKey

**Synopsis:** Deletes a GPG key

**Description:** Removes a GPG key from the specified registry

**Parameters:**

- **RegistryName** (string): The registry name (e.g., "private")
- **Namespace** (string): The namespace (organization name)
- **KeyId** (string): The GPG key ID to delete

**Examples:**

```powershell
Remove-TfcGPGKey -RegistryName "private" -Namespace "my-org" -KeyId "12345"
```

---

## Remove-TfcHYOKConfiguration

**Synopsis:** Deletes a HYOK configuration

**Description:** Removes a Hold Your Own Key (HYOK) configuration

**Parameters:**

- **ConfigurationId** (string): The ID of the HYOK configuration to delete
- **Force** (switch): Skip confirmation prompt

**Examples:**

```powershell
Remove-TfcHYOKConfiguration -ConfigurationId "hyokc-abc123"
```

```powershell
Remove-TfcHYOKConfiguration -ConfigurationId "hyokc-abc123" -Force
```

---

## Remove-TfcHYOKKeyVersion

**Synopsis:** Deletes a HYOK key version

**Description:** Removes a key version of a Hold Your Own Key (HYOK) configuration. Only key versions that are not in use can be deleted.

**Parameters:**

- **KeyVersionId** (string): The ID of the key version

**Examples:**

```powershell
Remove-TfcHYOKKeyVersion -KeyVersionId "keyv-123"
```

---

## Remove-TfcIPAllowList

**Synopsis:** Deletes an IP allowlist

**Description:** Removes an IP allowlist and all of its CIDR range and agent pool associations

**Parameters:**

- **IPAllowListId** (string): The IP allowlist ID

**Examples:**

```powershell
Remove-TfcIPAllowList -IPAllowListId "ial-abc123"
```

---

## Remove-TfcIPAllowListAgentPool

**Synopsis:** Removes agent pool associations from an IP allowlist

**Description:** Detaches one or more agent pools from an IP allowlist

**Parameters:**

- **IPAllowListId** (string): The IP allowlist (CIDR range list) ID
- **AgentPoolId** (string[]): Array of agent pool IDs to detach

**Examples:**

```powershell
Remove-TfcIPAllowListAgentPool -IPAllowListId "ial-abc123" -AgentPoolId @("apool-xyz789")
```

---

## Remove-TfcIPAllowListRange

**Synopsis:** Deletes a CIDR range

**Description:** Removes a CIDR range from its IP allowlist

**Parameters:**

- **CidrRangeId** (string): The CIDR range ID

**Examples:**

```powershell
Remove-TfcIPAllowListRange -CidrRangeId "cidr-abc123"
```

---

## Remove-TfcMetricsToken

**Synopsis:** Deletes a metrics token

**Description:** Deletes a metrics token. A tool that still uses it can no longer read from the Metrics Service.

**Parameters:**

- **Organization** (string): The organization name
- **TokenId** (string): The ID of the token

**Examples:**

```powershell
Remove-TfcMetricsToken -Organization "my-org" -TokenId "abc123"
```

---

## Remove-TfcNoCodeModule

**Synopsis:** Remove a no-code module

**Description:** Deletes a no-code module from HCP Terraform

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module to delete (format: ncm-xxxxx)

**Examples:**

```powershell
Remove-TfcNoCodeModule -NoCodeModuleId ncm-abc123
```

---

## Remove-TfcNotificationConfiguration

**Synopsis:** Removes a notification configuration

**Description:** Deletes a notification configuration of a workspace, a project or a team

**Parameters:**

- **NotificationConfigurationId** (string): The notification configuration ID to delete

**Examples:**

```powershell
Remove-TfcNotificationConfiguration -NotificationConfigurationId "nc-abc123"
```

---

## Remove-TfcOAuthClient

**Synopsis:** Removes an OAuth client

**Description:** Deletes an OAuth client from HCP Terraform. This will disconnect VCS integration for workspaces using this client.

**Parameters:**

- **OAuthClientId** (string): The ID of the OAuth client to remove

**Examples:**

```powershell
Remove-TfcOAuthClient -OAuthClientId "oc-123"
```

---

## Remove-TfcOAuthClientProject

**Synopsis:** Takes an OAuth client away from projects

**Description:** Removes projects from an OAuth client. The client and the projects themselves stay.

**Parameters:**

- **OAuthClientId** (string): The ID of the OAuth client (format: oc-xxxxx)
- **ProjectIds** (string[]): The IDs of the projects (format: prj-xxxxx)

**Examples:**

```powershell
Remove-TfcOAuthClientProject -OAuthClientId "oc-123" -ProjectIds "prj-123"
```

---

## Remove-TfcOAuthToken

**Synopsis:** Remove an OAuth token

**Description:** Deletes an OAuth token from HCP Terraform

**Parameters:**

- **OAuthTokenId** (string): The ID of the OAuth token to delete (format: ot-xxxxx)

**Examples:**

```powershell
Remove-TfcOAuthToken -OAuthTokenId ot-abc123
```

---

## Remove-TfcOIDCConfiguration

**Synopsis:** Deletes an OIDC configuration

**Description:** Deletes an OIDC configuration. HYOK configurations that use it can no longer reach their key.

**Parameters:**

- **OidcConfigurationId** (string): The ID of the OIDC configuration

**Examples:**

```powershell
Remove-TfcOIDCConfiguration -OidcConfigurationId "awsoidc-123"
```

---

## Remove-TfcOrganization

**Synopsis:** Removes an organization

**Description:** Deletes an organization from HCP Terraform. This is a destructive operation that cannot be undone.

**Parameters:**

- **Organization** (string): The organization name to delete

**Examples:**

```powershell
Remove-TfcOrganization -Organization "my-org"
```

---

## Remove-TfcOrganizationMembership

**Synopsis:** Removes an organization membership

**Description:** Removes a member from an organization by deleting their membership

**Parameters:**

- **MembershipId** (string): The organization membership ID to remove

**Examples:**

```powershell
Remove-TfcOrganizationMembership -MembershipId "ou-abc123"
```

---

## Remove-TfcOrganizationTag

**Synopsis:** Removes a tag from an organization

**Description:** Deletes a specific tag from an organization

**Parameters:**

- **OrganizationName** (string): The organization name
- **TagId** (string): The tag ID to remove

**Examples:**

```powershell
Remove-TfcOrganizationTag -OrganizationName "my-org" -TagId "tag-abc123"
```

---

## Remove-TfcOrganizationTagRelationship

**Synopsis:** Removes workspace relationships from a tag

**Description:** Removes the association between one or more workspaces and a specific tag

**Parameters:**

- **TagId** (string): The tag ID
- **WorkspaceIds** (string[]): Array of workspace IDs to remove from the tag

**Examples:**

```powershell
Remove-TfcOrganizationTagRelationship -TagId "tag-abc123" -WorkspaceIds @("ws-123", "ws-456")
```

---

## Remove-TfcOrganizationTeamToken

**Synopsis:** Deletes several team tokens at once

**Description:** Deletes tokens of any teams of an organization. Get-TfcOrganizationTeamToken lists them with their IDs.

**Parameters:**

- **Organization** (string): The organization name
- **TokenIds** (string[]): The IDs of the tokens (format: at-xxxxx)

**Examples:**

```powershell
Remove-TfcOrganizationTeamToken -Organization "my-org" -TokenIds "at-1", "at-2"
```

```powershell
Remove-TfcOrganizationTeamToken -Organization "my-org" -TokenIds (Get-TfcOrganizationTeamToken -Organization "my-org" -Status expired -AllPages).data.id
```

---

## Remove-TfcOrganizationToken

**Synopsis:** Removes an organization token

**Description:** Deletes the API token of an organization, or its audit trails token

**Parameters:**

- **Organization** (string): The organization name
- **AuditTrails** (switch): Delete the audit trails token in place of the API token

**Examples:**

```powershell
Remove-TfcOrganizationToken -Organization "my-org"
```

```powershell
Remove-TfcOrganizationToken -Organization "my-org" -AuditTrails
```

---

## Remove-TfcPlanExport

**Synopsis:** Deletes a plan export

**Description:** Removes a specific plan export by ID

**Parameters:**

- **PlanExportId** (string): The plan export ID to delete

**Examples:**

```powershell
Remove-TfcPlanExport -PlanExportId "pe-abc123"
```

---

## Remove-TfcPolicy

**Synopsis:** Removes a policy

**Description:** Deletes a Sentinel or OPA policy from the organization

**Parameters:**

- **PolicyId** (string): The policy ID to remove

**Examples:**

```powershell
Remove-TfcPolicy -PolicyId "pol-123"
```

---

## Remove-TfcPolicySet

**Synopsis:** Removes a policy set

**Description:** Deletes a policy set from the organization

**Parameters:**

- **PolicySetId** (string): The policy set ID to remove

**Examples:**

```powershell
Remove-TfcPolicySet -PolicySetId "polset-123"
```

---

## Remove-TfcPolicySetParameter

**Synopsis:** Removes a policy set parameter

**Description:** Deletes a parameter from a policy set in HCP Terraform

**Parameters:**

- **PolicySetId** (string): The ID of the policy set that owns the parameter
- **ParameterId** (string): The ID of the parameter to remove

**Examples:**

```powershell
Remove-TfcPolicySetParameter -PolicySetId "polset-123" -ParameterId "var-456"
```

---

## Remove-TfcPolicySetPolicy

**Synopsis:** Removes a policy from a policy set

**Description:** Detaches/removes a policy from a policy set in HCP Terraform

**Parameters:**

- **PolicySetId** (string): The ID of the policy set to remove the policy from
- **PolicyId** (string): The ID of the policy to remove from the set

**Examples:**

```powershell
Remove-TfcPolicySetPolicy -PolicySetId "polset-123" -PolicyId "pol-456"
```

---

## Remove-TfcPolicySetProject

**Synopsis:** Removes projects from a policy set

**Description:** Detaches one or more projects from a policy set

**Parameters:**

- **PolicySetId** (string): The policy set ID
- **ProjectIds** (string[]): Array of project IDs to remove

**Examples:**

```powershell
Remove-TfcPolicySetProject -PolicySetId "polset-abc123" -ProjectIds @("prj-abc123")
```

---

## Remove-TfcPolicySetProjectExclusion

**Synopsis:** Stops excluding projects from a global policy set

**Description:** HCP Terraform then enforces the policy set in the workspaces of these projects again.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **ProjectIds** (string[]): The IDs of the projects

**Examples:**

```powershell
Remove-TfcPolicySetProjectExclusion -PolicySetId "polset-123" -ProjectIds "prj-123", "prj-456"
```

---

## Remove-TfcPolicySetStack

**Synopsis:** Detaches a policy set from Stacks

**Description:** HCP Terraform then does not enforce the policy set in these Stacks any more.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **StackIds** (string[]): The IDs of the Stacks

**Examples:**

```powershell
Remove-TfcPolicySetStack -PolicySetId "polset-123" -StackIds "st-123", "st-456"
```

---

## Remove-TfcPolicySetStackExclusion

**Synopsis:** Stops excluding Stacks from a policy set

**Description:** HCP Terraform then enforces the policy set in these Stacks again.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **StackIds** (string[]): The IDs of the Stacks

**Examples:**

```powershell
Remove-TfcPolicySetStackExclusion -PolicySetId "polset-123" -StackIds "st-123", "st-456"
```

---

## Remove-TfcPolicySetTagSelector

**Synopsis:** Removes tag selectors from a policy set

**Description:** Removes the tag selectors with the given keys and values.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **TagSelectors** (hashtable[]): The tags, each a hashtable with key and value. Without a value, a selector matches tags that have only the key
- **Exclude** (switch): Remove selectors that exclude workspaces, and not those that include them

**Examples:**

```powershell
Remove-TfcPolicySetTagSelector -PolicySetId "polset-123" -TagSelectors @{ key = "env"; value = "production" }
```

---

## Remove-TfcPolicySetWorkspace

**Synopsis:** Removes workspaces from a policy set

**Description:** Detaches one or more workspaces from a policy set

**Parameters:**

- **PolicySetId** (string): The policy set ID
- **WorkspaceIds** (string[]): Array of workspace IDs to remove

**Examples:**

```powershell
Remove-TfcPolicySetWorkspace -PolicySetId "polset-abc123" -WorkspaceIds @("ws-abc123", "ws-def456")
```

---

## Remove-TfcPolicySetWorkspaceExclusion

**Synopsis:** Stops excluding workspaces from a policy set

**Description:** HCP Terraform then enforces the policy set in these workspaces again.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **WorkspaceIds** (string[]): The IDs of the workspaces

**Examples:**

```powershell
Remove-TfcPolicySetWorkspaceExclusion -PolicySetId "polset-123" -WorkspaceIds "ws-123", "ws-456"
```

---

## Remove-TfcProject

**Synopsis:** Removes a project

**Description:** Deletes a project from HCP Terraform

**Parameters:**

- **ProjectId** (string): The project ID
- **Force** (switch): Skip confirmation prompt

**Examples:**

```powershell
Remove-TfcProject -ProjectId "prj-123"
```

---

## Remove-TfcProjectTeamAccess

**Synopsis:** Removes team access from a project

**Description:** Removes a team's access to a project by deleting the team-project relationship

**Parameters:**

- **TeamProjectId** (string): The team project relationship ID to remove

**Examples:**

```powershell
Remove-TfcProjectTeamAccess -TeamProjectId "tprj-abc123"
```

---

## Remove-TfcProviderSet

**Synopsis:** Deletes a provider set

**Description:** Deletes a provider set. The no-code workspaces that use it lose this provider configuration.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)

**Examples:**

```powershell
Remove-TfcProviderSet -ProviderSetId "provset-123"
```

---

## Remove-TfcProviderSetProject

**Synopsis:** Removes a provider set from projects

**Description:** Takes projects out of a provider set.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)
- **ProjectIds** (string[]): The IDs of the projects

**Examples:**

```powershell
Remove-TfcProviderSetProject -ProviderSetId "provset-123" -ProjectIds "prj-1"
```

---

## Remove-TfcProviderSetWorkspace

**Synopsis:** Removes a provider set from workspaces

**Description:** Takes workspaces out of a provider set.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)
- **WorkspaceIds** (string[]): The IDs of the workspaces

**Examples:**

```powershell
Remove-TfcProviderSetWorkspace -ProviderSetId "provset-123" -WorkspaceIds "ws-1"
```

---

## Remove-TfcRecoverableItem

**Synopsis:** Deletes a deleted workspace or Stack for good

**Description:** Removes a deleted workspace or Stack that could still be restored. After that, nothing can bring it back.

**Parameters:**

- **RecoverableItemId** (string): The ID of the recoverable item. Get-TfcRecoverableItem lists them

**Examples:**

```powershell
Remove-TfcRecoverableItem -RecoverableItemId (Get-TfcRecoverableItem -Organization "my-org" -Search "app").data[0].id
```

---

## Remove-TfcRegistryComponent

**Synopsis:** Deletes a Stack component configuration

**Description:** Deletes a component configuration with all its versions from the registry.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)

**Examples:**

```powershell
Remove-TfcRegistryComponent -ComponentId "comp-123"
```

---

## Remove-TfcRegistryComponentVersion

**Synopsis:** Deletes a version of a Stack component configuration

**Description:** Deletes one version of a component configuration. The others stay.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)
- **Version** (string): The version of the component configuration

**Examples:**

```powershell
Remove-TfcRegistryComponentVersion -ComponentId "comp-123" -Version "1.0.0"
```

---

## Remove-TfcRegistryModule

**Synopsis:** Removes a registry module

**Description:** Deletes a registry module from HCP Terraform

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The module name
- **Provider** (string): The provider name
- **Namespace** (string): The namespace of a public module that New-TfcRegistryModule added. It only disappears from the registry of the organization
- **Force** (switch): Skip confirmation prompt

**Examples:**

```powershell
Remove-TfcRegistryModule -Organization "my-org" -Name "vpc" -Provider "aws"
```

---

## Remove-TfcRegistryModuleTestVariable

**Synopsis:** Deletes a test variable for a registry module

**Description:** Removes a variable from a private registry module's test configuration

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **VariableId** (string): The variable ID to delete

**Examples:**

```powershell
Remove-TfcRegistryModuleTestVariable -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -VariableId "var-abc123"
```

---

## Remove-TfcRegistryModuleVersion

**Synopsis:** Delete a registry module version

**Description:** Removes a specific version of a registry module

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the module
- **Name** (string): The name of the module
- **Provider** (string): The provider name
- **Version** (string): The version string to delete

**Examples:**

```powershell
Remove-TfcRegistryModuleVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "vpc" -Provider "aws" -Version "1.0.0"
```

---

## Remove-TfcRegistryProvider

**Synopsis:** Removes a registry provider

**Description:** Deletes a registry provider from HCP Terraform

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The provider name
- **Namespace** (string): The namespace of a public provider that New-TfcRegistryProvider added. It only disappears from the registry of the organization
- **Force** (switch): Skip confirmation prompt

**Examples:**

```powershell
Remove-TfcRegistryProvider -Organization "my-org" -Name "custom-provider"
```

---

## Remove-TfcRegistryProviderPlatform

**Synopsis:** Delete a registry provider platform

**Description:** Removes a platform from a provider version

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Version** (string): The version string
- **Os** (string): Operating system
- **Arch** (string): Architecture

**Examples:**

```powershell
Remove-TfcRegistryProviderPlatform -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "custom" -Version "1.0.0" -Os "linux" -Arch "amd64"
```

---

## Remove-TfcRegistryProviderVersion

**Synopsis:** Delete a registry provider version

**Description:** Removes a specific version of a registry provider

**Parameters:**

- **OrganizationName** (string): The name of the organization
- **RegistryName** (string): The registry name
- **Namespace** (string): The namespace of the provider
- **Name** (string): The name of the provider
- **Version** (string): The version string to delete

**Examples:**

```powershell
Remove-TfcRegistryProviderVersion -OrganizationName "my-org" -RegistryName "private" -Namespace "my-namespace" -Name "custom" -Version "1.0.0"
```

---

## Remove-TfcRemoteStateConsumer

**Synopsis:** Stops other workspaces from reading the state of a workspace

**Description:** Removes remote state consumers from a workspace. The workspace must not share its state with the whole organization.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **ConsumerWorkspaceIds** (string[]): The IDs of the workspaces that may no longer read the state

**Examples:**

```powershell
Remove-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds "ws-456"
```

---

## Remove-TfcReservedTagKey

**Synopsis:** Deletes a reserved tag key

**Description:** Removes a specific reserved tag key

**Parameters:**

- **ReservedTagId** (string): The reserved tag ID to delete

**Examples:**

```powershell
Remove-TfcReservedTagKey -ReservedTagId "rtag-abc123"
```

---

## Remove-TfcRunTask

**Synopsis:** Removes a run task

**Description:** Deletes a run task from an organization

**Parameters:**

- **RunTaskId** (string): The run task ID to delete

**Examples:**

```powershell
Remove-TfcRunTask -RunTaskId "task-abc123"
```

---

## Remove-TfcRunTaskConfig

**Synopsis:** Detaches a run task from an organization or from projects

**Description:** Deletes a run task configuration. The run task itself stays.

**Parameters:**

- **TaskConfigId** (string): The ID of the run task configuration (format: taskcfg-xxxxx)

**Examples:**

```powershell
Remove-TfcRunTaskConfig -TaskConfigId "taskcfg-123"
```

---

## Remove-TfcRunTrigger

**Synopsis:** Removes a run trigger

**Description:** Deletes a run trigger between workspaces

**Parameters:**

- **RunTriggerId** (string): The run trigger ID to delete

**Examples:**

```powershell
Remove-TfcRunTrigger -RunTriggerId "rt-abc123"
```

---

## Remove-TfcSCIMConfiguration

**Synopsis:** Deletes the SCIM configuration of an organization

**Description:** Deletes the configuration, its tokens and the SCIM records of users and teams. The users and teams themselves stay.
SCIM must be turned off first, with Disable-TfcSCIMConfiguration. Only owners of the organization and the token of the owners team may do this.

**Parameters:**

- **Organization** (string): The organization name

**Examples:**

```powershell
Remove-TfcSCIMConfiguration -Organization "my-org"
```

---

## Remove-TfcSSHKey

**Synopsis:** Removes an SSH key

**Description:** Deletes an SSH key from an organization

**Parameters:**

- **SSHKeyId** (string): The SSH key ID to delete

**Examples:**

```powershell
Remove-TfcSSHKey -SSHKeyId "sshkey-abc123"
```

---

## Remove-TfcStack

**Synopsis:** Delete a stack

**Description:** Removes a stack from the organization

**Parameters:**

- **StackId** (string): The ID of the stack to delete
- **Force** (switch): Skip confirmation prompt

**Examples:**

```powershell
Remove-TfcStack -StackId "stack-123"
```

```powershell
Remove-TfcStack -StackId "stack-123" -Force
```

---

## Remove-TfcSystemSupportBundle

**Synopsis:** Deletes a support bundle of Terraform Enterprise

**Description:** Deletes a support bundle and its files from the server. This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Parameters:**

- **BundleId** (object): The ID of the support bundle, which is the time of the request (format: 2027-01-31T09:21:06Z)

**Examples:**

```powershell
Remove-TfcSystemSupportBundle -BundleId "2027-01-31T09:21:06Z"
```

---

## Remove-TfcTeam

**Synopsis:** Removes a team

**Description:** Deletes a team from HCP Terraform

**Parameters:**

- **TeamId** (string): The team ID to delete

**Examples:**

```powershell
Remove-TfcTeam -TeamId "team-abc123"
```

---

## Remove-TfcTeamMember

**Synopsis:** Removes members from a team

**Description:** Removes one or more organization members from a team, by their organization membership IDs or their user names

**Parameters:**

- **TeamId** (string): The team ID
- **OrganizationMembershipIds** (string[]): Array of organization membership IDs to remove from the team
- **Usernames** (string[]): The user names to remove from the team

**Examples:**

```powershell
Remove-TfcTeamMember -TeamId "team-abc123" -OrganizationMembershipIds @("ou-123", "ou-456")
```

```powershell
Remove-TfcTeamMember -TeamId "team-abc123" -Usernames "octocat", "octodog"
```

---

## Remove-TfcTeamToken

**Synopsis:** Removes a team token

**Description:** Deletes the API token for a team

**Parameters:**

- **TeamId** (string): The team ID

**Examples:**

```powershell
Remove-TfcTeamToken -TeamId "team-abc123"
```

---

## Remove-TfcToolVersion

**Synopsis:** Removes a tool version from Terraform Enterprise

**Description:** Removes a version of Terraform, OPA, Sentinel or the Terraform policy plugin. Terraform Enterprise refuses this for official versions
and for versions in use: disable those with Update-TfcToolVersion. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Tool** (string): The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
- **ToolVersionId** (string): The ID of the version (format: tool-xxxxx)

**Examples:**

```powershell
Remove-TfcToolVersion -Tool terraform -ToolVersionId "tool-123"
```

---

## Remove-TfcUser

**Synopsis:** Deletes a user account

**Description:** Deletes the account of a user on the whole server. To remove someone from one organization, use Remove-TfcOrganizationMembership.
The only owner of an organization cannot be deleted. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user to delete (format: user-xxxxx)

**Examples:**

```powershell
Remove-TfcUser -UserId "user-123"
```

---

## Remove-TfcUserToken

**Synopsis:** Removes a user token

**Description:** Deletes a user API token

**Parameters:**

- **TokenId** (string): The token ID to delete

**Examples:**

```powershell
Remove-TfcUserToken -TokenId "at-abc123"
```

---

## Remove-TfcVariableSet

**Synopsis:** Removes a variable set

**Description:** Deletes a variable set from HCP Terraform

**Parameters:**

- **VariableSetId** (string): The variable set ID to delete

**Examples:**

```powershell
Remove-TfcVariableSet -VariableSetId "varset-abc123"
```

---

## Remove-TfcVariableSetProject

**Synopsis:** Removes a variable set from project(s)

**Description:** Removes a variable set assignment from one or more projects

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **ProjectIds** (string[]): Array of project IDs to remove the variable set from

**Examples:**

```powershell
Remove-TfcVariableSetProject -VariableSetId "varset-abc123" -ProjectIds @("prj-123", "prj-456")
```

---

## Remove-TfcVariableSetStack

**Synopsis:** Removes a variable set from stack(s)

**Description:** Removes a variable set assignment from one or more stacks

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **StackIds** (string[]): Array of stack IDs to remove the variable set from

**Examples:**

```powershell
Remove-TfcVariableSetStack -VariableSetId "varset-abc123" -StackIds @("stack-123", "stack-456")
```

---

## Remove-TfcVariableSetVariable

**Synopsis:** Removes a variable from a variable set

**Description:** Deletes a specific variable from a variable set

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **VariableId** (string): The variable ID to remove

**Examples:**

```powershell
Remove-TfcVariableSetVariable -VariableSetId "varset-abc123" -VariableId "var-xyz789"
```

---

## Remove-TfcVariableSetWorkspace

**Synopsis:** Removes a variable set from workspace(s)

**Description:** Removes a variable set assignment from one or more workspaces

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **WorkspaceIds** (string[]): Array of workspace IDs to remove the variable set from

**Examples:**

```powershell
Remove-TfcVariableSetWorkspace -VariableSetId "varset-abc123" -WorkspaceIds @("ws-123", "ws-456")
```

---

## Remove-TfcWorkspace

**Synopsis:** Removes a workspace

**Description:** Deletes a workspace from HCP Terraform

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The workspace name
- **Force** (switch): Skip confirmation prompt

**Examples:**

```powershell
Remove-TfcWorkspace -Organization "my-org" -Name "old-workspace"
```

---

## Remove-TfcWorkspaceRunTask

**Synopsis:** Removes a run task from a workspace

**Description:** Detaches a run task from a workspace

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace that the task is attached to
- **WorkspaceTaskId** (string): The workspace task ID to remove

**Examples:**

```powershell
Remove-TfcWorkspaceRunTask -WorkspaceId "ws-123" -WorkspaceTaskId "wstask-abc123"
```

---

## Remove-TfcWorkspaceSafely

**Synopsis:** Safely removes a workspace after verifying it has no managed resources

**Description:** Deletes a workspace only after confirming it has no managed resources in state. HCP Terraform checks this
again when it deletes the workspace.
This prevents accidental deletion of workspaces managing active infrastructure.

**Parameters:**

- **Organization** (string): The name of the organization
- **WorkspaceName** (string): The name of the workspace to delete
- **Force** (switch): Skip resource count check and force deletion

**Examples:**

```powershell
Remove-TfcWorkspaceSafely -Organization "my-org" -WorkspaceName "test-workspace"
```

```powershell
Remove-TfcWorkspaceSafely -Organization "my-org" -WorkspaceName "test-workspace" -Force
```

---

## Remove-TfcWorkspaceTag

**Synopsis:** Removes tags from a workspace

**Description:** Removes tags that have a name only from a workspace. Remove tags that have a key and a value with
Set-TfcWorkspaceTagBinding -Replace. HCP Terraform deletes a tag that no workspace uses any more.

**Parameters:**

- **Organization** (string): The name of the organization
- **Workspace** (string): The name of the workspace
- **Tags** (string[]): The names of the tags to remove

**Examples:**

```powershell
Remove-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace" -Tags "old", "unused"
```

---

## Remove-TfcWorkspaceTeamAccess

**Synopsis:** Removes team access from a workspace

**Description:** Revokes a team's access to a workspace

**Parameters:**

- **TeamWorkspaceId** (string): The team workspace relationship ID to remove

**Examples:**

```powershell
Remove-TfcWorkspaceTeamAccess -TeamWorkspaceId "tws-abc123"
```

---

## Remove-TfcWorkspaceVariable

**Synopsis:** Removes a variable from a workspace

**Description:** Deletes a variable from an HCP Terraform workspace, which is found by its key or its ID

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **Key** (string): The key of the variable to remove, which is case-sensitive
- **VariableId** (string): The ID of the variable to remove

**Examples:**

```powershell
Remove-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "old_variable"
```

```powershell
Remove-TfcWorkspaceVariable -WorkspaceId "ws-123" -VariableId "var-123"
```

---

## Remove-TfcWorkspaceVCS

**Synopsis:** Removes VCS connection from a workspace

**Description:** Disconnects the VCS repository integration from a workspace

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace to remove VCS connection from

**Examples:**

```powershell
Remove-TfcWorkspaceVCS -WorkspaceId "ws-123"
```

---

## Reset-TfcAdminOIDCKey

**Synopsis:** Replaces the key that signs workload tokens

**Description:** Terraform Enterprise signs the tokens of dynamic provider credentials with this key. It changes the
key every 90 days itself, so this is only for a key that somebody else may have. Then use Clear-TfcAdminOldOIDCKey. Only for site administrators of Terraform Enterprise.

**Examples:**

```powershell
Reset-TfcAdminOIDCKey
```

---

## Restart-TfcStackDeploymentGroup

**Synopsis:** Reruns a stack deployment group

**Description:** Reruns all deployments in a stack deployment group

**Parameters:**

- **StackDeploymentGroupId** (string): The deployment group ID

**Examples:**

```powershell
Restart-TfcStackDeploymentGroup -StackDeploymentGroupId "sdg-abc123"
```

---

## Restore-TfcBackingData

**Synopsis:** Restores files that are marked for deletion

**Description:** Brings back the files of a plan, apply, assessment, configuration version or state version, as long as they are not deleted for good.
Only in Terraform Enterprise.

**Parameters:**

- **Type** (string): What the ID belongs to: plan, apply, assessment, configuration-version or state-version
- **Id** (string): The ID of the plan, apply, assessment, configuration version or state version

**Examples:**

```powershell
Restore-TfcBackingData -Type state-version -Id "sv-abc123"
```

---

## Restore-TfcRecoverableItem

**Synopsis:** Restores a deleted workspace or Stack

**Description:** Brings back a deleted workspace or Stack, as long as it is still kept.

**Parameters:**

- **RecoverableItemId** (string): The ID of the recoverable item. Get-TfcRecoverableItem lists them

**Examples:**

```powershell
Restore-TfcRecoverableItem -RecoverableItemId (Get-TfcRecoverableItem -Organization "my-org" -Search "app").data[0].id
```

---

## Resume-TfcUser

**Synopsis:** Reactivate a suspended user account

**Description:** Lets a suspended user sign in again. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user to reactivate (format: user-xxxxx)

**Examples:**

```powershell
Resume-TfcUser -UserId user-abc123
```

---

## Resume-TfcWorkspaceTransfer

**Synopsis:** Approves or continues the transfer of a workspace

**Description:** Continues a transfer that waits. When it waits for an approval, this approves it: the workspace in the old organization is deleted,
and the new one takes its ID. A canceled transfer cannot continue. Only in Terraform Enterprise.

**Parameters:**

- **TransferId** (string): The ID of the transfer (format: wt-xxxxx)

**Examples:**

```powershell
Resume-TfcWorkspaceTransfer -TransferId "wt-abc123"
```

---

## Revoke-TfcAdminPrivilege

**Synopsis:** Revoke admin privileges from a user

**Description:** Takes the rights of a site administrator away from a user. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)

**Examples:**

```powershell
Revoke-TfcAdminPrivilege -UserId user-abc123
```

---

## Revoke-TfcHYOKConfiguration

**Synopsis:** Revokes a HYOK configuration

**Description:** Makes HCP Terraform stop using the key of a Hold Your Own Key (HYOK) configuration and move its data to another key.

**Parameters:**

- **ConfigurationId** (string): The ID of the HYOK configuration (format: hyokc-xxxxx)

**Examples:**

```powershell
Revoke-TfcHYOKConfiguration -ConfigurationId "hyokc-123"
```

---

## Revoke-TfcHYOKKeyVersion

**Synopsis:** Revokes a HYOK key version

**Description:** Revokes a specific HYOK customer key version, preventing it from being used for encryption

**Parameters:**

- **KeyVersionId** (string): The HYOK customer key version ID to revoke

**Examples:**

```powershell
Revoke-TfcHYOKKeyVersion -KeyVersionId "hyokkv-abc123"
```

---

## Revoke-TfcSiteAuditor

**Synopsis:** Takes the site auditor role from a user

**Description:** Ends the access of a site auditor to all organizations of Terraform Enterprise. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user (format: user-xxxxx)

**Examples:**

```powershell
Revoke-TfcSiteAuditor -UserId "user-abc123"
```

---

## Save-TfcConfigurationVersion

**Synopsis:** Downloads a configuration version

**Description:** Downloads the configuration files for a configuration version and saves them to disk

**Parameters:**

- **ConfigurationVersionId** (string): The configuration version ID
- **RunId** (string): The ID of a run, in place of the one of the configuration version that it uses
- **OutputPath** (string): The path where the configuration tarball will be saved

**Examples:**

```powershell
Save-TfcConfigurationVersion -ConfigurationVersionId "cv-abc123" -OutputPath "./config.tar.gz"
```

```powershell
Save-TfcConfigurationVersion -RunId "run-abc123" -OutputPath "./config.tar.gz"
```

---

## Save-TfcPlanExport

**Synopsis:** Downloads a plan export

**Description:** Downloads the exported plan data for a specific plan export

**Parameters:**

- **PlanExportId** (string): The plan export ID
- **OutputPath** (string): The file path to save the downloaded export

**Examples:**

```powershell
Save-TfcPlanExport -PlanExportId "pe-abc123" -OutputPath "./plan-export.tar.gz"
```

---

## Save-TfcPrewrittenPolicy

**Synopsis:** Downloads the code of a pre-written policy

**Description:** Saves the code of a policy that HashiCorp maintains to a file.

**Parameters:**

- **PolicyId** (string): The ID of the pre-written policy (format: ootbpol-xxxxx)
- **OutputPath** (string): The path of the file to write
- **VersionId** (string): The ID of a version (format: ootbpolver-xxxxx), in place of the latest one

**Examples:**

```powershell
Save-TfcPrewrittenPolicy -PolicyId "ootbpol-123" -OutputPath "./policy.sentinel"
```

---

## Save-TfcRegistryModuleVersion

**Synopsis:** Downloads a module version

**Description:** Saves the files of a private module version as a .tar.gz archive

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the module
- **Provider** (string): The provider of the module, for example aws
- **Version** (string): The version, for example 1.2.0
- **OutputPath** (string): The file to write

**Examples:**

```powershell
Save-TfcRegistryModuleVersion -Organization "my-org" -Name "vpc" -Provider "aws" -Version "1.2.0" -OutputPath "./vpc.tar.gz"
```

---

## Save-TfcStackConfigurationSourceBundle

**Synopsis:** Downloads the source bundle for a stack configuration

**Description:** Retrieves the source bundle tarball for a stack configuration. If -OutputPath
is provided, writes the bundle to disk; otherwise returns the raw bytes.

**Parameters:**

- **StackConfigurationId** (string): The stack configuration ID
- **OutputPath** (string): Optional file path to write the source bundle to

**Examples:**

```powershell
Save-TfcStackConfigurationSourceBundle -StackConfigurationId "stackcfg-abc123" -OutputPath ./bundle.tar.gz
```

---

## Save-TfcSystemSupportBundle

**Synopsis:** Downloads a support bundle of Terraform Enterprise

**Description:** Saves a finished support bundle as a .tar.gz file. It can have confidential information, such as names and logs.
This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Parameters:**

- **BundleId** (object): The ID of the support bundle, which is the time of the request (format: 2027-01-31T09:21:06Z)
- **OutputPath** (string): The path of the new file
- **Node** (string[]): Only the files of these nodes

**Examples:**

```powershell
Save-TfcSystemSupportBundle -BundleId "2027-01-31T09:21:06Z" -OutputPath ./support.tar.gz
```

---

## Send-TfcAdminTwilioTest

**Synopsis:** Sends a test text message from Terraform Enterprise

**Description:** Checks the text message settings with a message to a phone number. The number is not saved. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **PhoneNumber** (string): The phone number that gets the message

**Examples:**

```powershell
Send-TfcAdminTwilioTest -PhoneNumber "555-555-0100"
```

---

## Set-TfcAdminRegistryConsumer

**Synopsis:** Sets which organizations can use the registry of another one

**Description:** Shares the private modules and providers of an organization with a list of other organizations. The lists replace the ones before,
and they turn off sharing with all organizations. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Organization** (string): The name of the organization
- **ModuleConsumers** (string[]): The names of the organizations that can use the modules. @() means none
- **ProviderConsumers** (string[]): The names of the organizations that can use the providers. @() means none

**Examples:**

```powershell
Set-TfcAdminRegistryConsumer -Organization "my-org" -ModuleConsumers "team-a", "team-b" -ProviderConsumers @()
```

---

## Set-TfcDataRetentionPolicy

**Synopsis:** Sets how long Terraform Enterprise keeps data

**Description:** Makes Terraform Enterprise delete old state versions, configuration versions and run data of a workspace, an organization, or all
organizations. It replaces the policy from before: kinds of data that are not given are kept. Only in Terraform Enterprise.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace (format: ws-xxxxx)
- **Organization** (string): The name of the organization
- **SiteWide** (switch): The setting for all organizations. Only for site administrators
- **StateVersionDays** (int): Delete state versions after this number of days
- **StateVersionsToKeep** (int): Always keep this number of the latest state versions of a workspace
- **ConfigurationVersionDays** (int): Delete configuration versions after this number of days
- **ConfigurationVersionsToKeep** (int): Always keep this number of the latest configuration versions of a workspace
- **RunDataDays** (int): Delete the data and logs of plans, applies and assessments after this number of days
- **RunsToKeep** (int): Always keep the data of this number of the latest runs of a workspace
- **KeepAll** (switch): Delete nothing, whatever the policy of the organization or of all organizations says. Not together with -SiteWide

**Examples:**

```powershell
Set-TfcDataRetentionPolicy -WorkspaceId "ws-abc123" -StateVersionDays 90 -StateVersionsToKeep 10
```

```powershell
Set-TfcDataRetentionPolicy -Organization "my-org" -RunDataDays 30 -ConfigurationVersionDays 30
```

```powershell
Set-TfcDataRetentionPolicy -WorkspaceId "ws-abc123" -KeepAll
```

---

## Set-TfcPolicyCheckOverride

**Synopsis:** Overrides a policy check

**Description:** Overrides a Sentinel policy check that failed, so that the run can go on. This is not possible when a hard-mandatory policy failed.

**Parameters:**

- **PolicyCheckId** (string): The policy check ID to override

**Examples:**

```powershell
Set-TfcPolicyCheckOverride -PolicyCheckId "polchk-123"
```

---

## Set-TfcPolicySetProject

**Synopsis:** Sets project targeting for a policy set

**Description:** Attaches a policy set to specific projects

**Parameters:**

- **PolicySetId** (string): The policy set ID
- **ProjectIds** (string[]): Array of project IDs to target

**Examples:**

```powershell
Set-TfcPolicySetProject -PolicySetId "polset-123" -ProjectIds @("prj-1", "prj-2")
```

---

## Set-TfcPolicySetStack

**Synopsis:** Attaches a policy set to Stacks

**Description:** Attaches the policy set to these Stacks and keeps the existing ones. Only a policy set of the kind tfpolicy can have Stacks.
Show-TfcPolicySet -Include stacks lists them.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set
- **StackIds** (string[]): The IDs of the Stacks

**Examples:**

```powershell
Set-TfcPolicySetStack -PolicySetId "polset-123" -StackIds "st-123", "st-456"
```

---

## Set-TfcPolicySetWorkspace

**Synopsis:** Sets workspace targeting for a policy set

**Description:** Attaches a policy set to specific workspaces

**Parameters:**

- **PolicySetId** (string): The policy set ID
- **WorkspaceIds** (string[]): Array of workspace IDs to target

**Examples:**

```powershell
Set-TfcPolicySetWorkspace -PolicySetId "polset-123" -WorkspaceIds @("ws-1", "ws-2")
```

---

## Set-TfcProjectTagBinding

**Synopsis:** Sets tag bindings for a project

**Description:** Creates or updates tag bindings for a project. Each tag binding is a key-value pair. Other tags stay, unless -Replace is
given.

**Parameters:**

- **ProjectId** (string): The project ID
- **TagBindings** (hashtable[]): Array of hashtables with 'key' and 'value' properties representing tag bindings. With -Replace it may be an empty list, which removes all tags
- **Replace** (switch): Remove the tags of the project that are not in TagBindings

**Examples:**

```powershell
Set-TfcProjectTagBinding -ProjectId "prj-abc123" -TagBindings @(@{key="env"; value="production"}, @{key="team"; value="platform"})
```

```powershell
Set-TfcProjectTagBinding -ProjectId "prj-abc123" -TagBindings @() -Replace
```

---

## Set-TfcProviderSetProject

**Synopsis:** Assigns a provider set to projects

**Description:** Adds projects to a provider set. The ones that it has already stay.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)
- **ProjectIds** (string[]): The IDs of the projects

**Examples:**

```powershell
Set-TfcProviderSetProject -ProviderSetId "provset-123" -ProjectIds "prj-1", "prj-2"
```

---

## Set-TfcProviderSetWorkspace

**Synopsis:** Assigns a provider set to workspaces

**Description:** Adds workspaces to a provider set. The ones that it has already stay.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)
- **WorkspaceIds** (string[]): The IDs of the workspaces

**Examples:**

```powershell
Set-TfcProviderSetWorkspace -ProviderSetId "provset-123" -WorkspaceIds "ws-1", "ws-2"
```

---

## Set-TfcRegistryComponentTagBinding

**Synopsis:** Replaces the tags of a Stack component configuration

**Description:** Replaces all tags of a Stack component configuration in the registry of an organization. Tags that are not in the list are removed.
Add-TfcRegistryTagBinding adds tags and keeps the others.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. An empty list removes all tags

**Examples:**

```powershell
Set-TfcRegistryComponentTagBinding -ComponentId "comp-123" -TagBindings @{ key = "environment"; value = "production" }
```

```powershell
# Removes all tags
Set-TfcRegistryComponentTagBinding -ComponentId "comp-123" -TagBindings @()
```

---

## Set-TfcRegistryComponentVersionTagBinding

**Synopsis:** Replaces the tags of a version of a Stack component configuration

**Description:** Replaces all tags of a version of a Stack component configuration in the registry of an organization. Tags that are not in the list are removed.
The keys must be reserved tag keys for the registry, and the plan of the organization must include tags for versions.

**Parameters:**

- **ComponentId** (string): The ID of the component configuration (format: comp-xxxxx)
- **Version** (string): The version of the component configuration
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. An empty list removes all tags

**Examples:**

```powershell
Set-TfcRegistryComponentVersionTagBinding -ComponentId "comp-123" -Version "1.0.0" -TagBindings @{ key = "environment"; value = "production" }
```

```powershell
# Removes all tags
Set-TfcRegistryComponentVersionTagBinding -ComponentId "comp-123" -Version "1.0.0" -TagBindings @()
```

---

## Set-TfcRegistryModuleTagBinding

**Synopsis:** Replaces the tags of a module

**Description:** Replaces all tags of a module in the registry of an organization. Tags that are not in the list are removed.
Add-TfcRegistryTagBinding adds tags and keeps the others.

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The name of the module
- **Provider** (string): The provider of the module, for example aws
- **RegistryName** (string): The registry: 'private', or 'public' for a public module that the organization has added
- **Namespace** (string): The namespace of a public module. A private module has the name of the organization, which is the default
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. An empty list removes all tags

**Examples:**

```powershell
Set-TfcRegistryModuleTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -TagBindings @{ key = "environment"; value = "production" }
```

```powershell
# Removes all tags
Set-TfcRegistryModuleTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -TagBindings @()
```

---

## Set-TfcRegistryModuleVersionTagBinding

**Synopsis:** Replaces the tags of a module version

**Description:** Replaces all tags of a module version in the registry of an organization. Tags that are not in the list are removed.
The keys must be reserved tag keys for the registry, and the plan of the organization must include tags for versions.

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The name of the module
- **Provider** (string): The provider of the module, for example aws
- **Version** (string): The version of the module
- **RegistryName** (string): The registry: 'private', or 'public' for a public module that the organization has added
- **Namespace** (string): The namespace of a public module. A private module has the name of the organization, which is the default
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. An empty list removes all tags

**Examples:**

```powershell
Set-TfcRegistryModuleVersionTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -TagBindings @{ key = "environment"; value = "production" }
```

```powershell
# Removes all tags
Set-TfcRegistryModuleVersionTagBinding -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -TagBindings @()
```

---

## Set-TfcRegistryProviderTagBinding

**Synopsis:** Replaces the tags of a provider

**Description:** Replaces all tags of a provider in the registry of an organization. Tags that are not in the list are removed.
Add-TfcRegistryTagBinding adds tags and keeps the others.

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The name of the provider
- **RegistryName** (string): The registry: 'private', or 'public' for a public provider that the organization has added
- **Namespace** (string): The namespace of a public provider. A private provider has the name of the organization, which is the default
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. An empty list removes all tags

**Examples:**

```powershell
Set-TfcRegistryProviderTagBinding -OrganizationName "my-org" -Name "internal" -TagBindings @{ key = "environment"; value = "production" }
```

```powershell
# Removes all tags
Set-TfcRegistryProviderTagBinding -OrganizationName "my-org" -Name "internal" -TagBindings @()
```

---

## Set-TfcRegistryProviderVersionTagBinding

**Synopsis:** Replaces the tags of a provider version

**Description:** Replaces all tags of a provider version in the registry of an organization. Tags that are not in the list are removed.
The keys must be reserved tag keys for the registry, and the plan of the organization must include tags for versions.

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The name of the provider
- **Version** (string): The version of the provider
- **RegistryName** (string): The registry: 'private', or 'public' for a public provider that the organization has added
- **Namespace** (string): The namespace of a public provider. A private provider has the name of the organization, which is the default
- **TagBindings** (hashtable[]): The tags, each a hashtable with a key and optionally a value. An empty list removes all tags

**Examples:**

```powershell
Set-TfcRegistryProviderVersionTagBinding -OrganizationName "my-org" -Name "internal" -Version "1.0.0" -TagBindings @{ key = "environment"; value = "production" }
```

```powershell
# Removes all tags
Set-TfcRegistryProviderVersionTagBinding -OrganizationName "my-org" -Name "internal" -Version "1.0.0" -TagBindings @()
```

---

## Set-TfcRemoteStateConsumer

**Synopsis:** Replaces the workspaces that may read the state of a workspace

**Description:** Sets the remote state consumers of a workspace to exactly the given workspaces. An empty list removes all of them. The
workspace must not share its state with the whole organization.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **ConsumerWorkspaceIds** (string[]): The IDs of the workspaces that may read the state, or an empty list

**Examples:**

```powershell
Set-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds "ws-456"
```

```powershell
Set-TfcRemoteStateConsumer -WorkspaceId "ws-123" -ConsumerWorkspaceIds @()
```

---

## Set-TfcRunTaskStageOverride

**Synopsis:** Overrides a failed task stage

**Description:** Lets a run go on whose task stage waits for an override, such as after a failed policy that may be overridden. The status of
the stage is then awaiting_override.

**Parameters:**

- **TaskStageId** (string): The ID of the task stage (format: ts-xxxxx)

**Examples:**

```powershell
Set-TfcRunTaskStageOverride -TaskStageId "ts-123"
```

---

## Set-TfcTerraformPolicyOverride

**Synopsis:** Overrides a failed Terraform policy evaluation

**Description:** Lets a run go on whose evaluation waits for an override. This is only possible when all failed policies have the enforcement
level mandatory_overridable.

**Parameters:**

- **EvaluationId** (string): The ID of the evaluation (format: tfpeval-xxxxx)
- **Comment** (string): The reason for the override

**Examples:**

```powershell
Set-TfcTerraformPolicyOverride -EvaluationId "tfpeval-123" -Comment "Approved exception for this run"
```

---

## Set-TfcTokenTtlPolicy

**Synopsis:** Sets how long tokens may last

**Description:** Sets the longest lifetime that an organization allows for one or more types of token. The rules of the other types stay as they are.
A rule can be changed, but the API cannot remove it again.

**Parameters:**

- **Organization** (string): The organization name
- **TokenType** (string[]): The types of token: organization, team, user, audit_trails or metrics
- **MaxTtl** (timespan): The longest lifetime, for example (New-TimeSpan -Days 90)

**Examples:**

```powershell
Set-TfcTokenTtlPolicy -Organization "my-org" -TokenType team, user -MaxTtl (New-TimeSpan -Days 90)
```

---

## Set-TfcVariableSetProject

**Synopsis:** Assigns a variable set to project(s)

**Description:** Adds a variable set to one or more projects

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **ProjectIds** (string[]): Array of project IDs to assign the variable set to

**Examples:**

```powershell
Set-TfcVariableSetProject -VariableSetId "varset-abc123" -ProjectIds @("prj-123", "prj-456")
```

---

## Set-TfcVariableSetStack

**Synopsis:** Assigns a variable set to stack(s)

**Description:** Adds a variable set to one or more stacks

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **StackIds** (string[]): Array of stack IDs to assign the variable set to

**Examples:**

```powershell
Set-TfcVariableSetStack -VariableSetId "varset-abc123" -StackIds @("stack-123", "stack-456")
```

---

## Set-TfcVariableSetWorkspace

**Synopsis:** Assigns a variable set to workspace(s)

**Description:** Adds a variable set to one or more workspaces

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **WorkspaceIds** (string[]): Array of workspace IDs to assign the variable set to

**Examples:**

```powershell
Set-TfcVariableSetWorkspace -VariableSetId "varset-abc123" -WorkspaceIds @("ws-123", "ws-456")
```

---

## Set-TfcWorkspaceSSHKey

**Synopsis:** Assigns an SSH key to a workspace

**Description:** Associates an SSH key with a workspace for VCS repository access

**Parameters:**

- **Organization** (string): The organization name
- **WorkspaceName** (string): The workspace name
- **SSHKeyId** (string): The SSH key ID to assign. Without it, the key of the workspace is unassigned.

**Examples:**

```powershell
Set-TfcWorkspaceSSHKey -Organization "my-org" -WorkspaceName "my-workspace" -SSHKeyId "sshkey-abc123"
```

---

## Set-TfcWorkspaceTag

**Synopsis:** Sets tags on a workspace

**Description:** Adds or replaces tags on a workspace. HCP Terraform creates a tag that the organization does not have yet.

**Parameters:**

- **Organization** (string): The organization name
- **Workspace** (string): The workspace name
- **Tags** (string[]): Array of tag names to apply
- **Replace** (switch): If specified, replaces all existing tags. Otherwise, adds to existing tags.

**Examples:**

```powershell
Set-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace" -Tags @("environment:prod", "team:platform")
```

```powershell
Set-TfcWorkspaceTag -Organization "my-org" -Workspace "my-workspace" -Tags @("new-tag") -Replace
```

---

## Set-TfcWorkspaceTagBinding

**Synopsis:** Sets key-value tags of a workspace

**Description:** Adds tags with a key and a value to a workspace, and changes the value of those that exist. Other tags stay, unless
-Replace is given. A workspace can have 10 tags of its own.

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace
- **TagBindings** (hashtable[]): The tags, each a hashtable with key and value. With -Replace it may be an empty list, which removes all tags
- **Replace** (switch): Remove the tags of the workspace that are not in TagBindings

**Examples:**

```powershell
Set-TfcWorkspaceTagBinding -WorkspaceId "ws-123" -TagBindings @{ key = "env"; value = "production" }
```

```powershell
Set-TfcWorkspaceTagBinding -WorkspaceId "ws-123" -TagBindings @() -Replace
```

---

## Set-TfcWorkspaceVariable

**Synopsis:** Sets a variable in a workspace

**Description:** Creates a variable in an HCP Terraform workspace, or updates the one with the same key and category. An update keeps the HCL and
sensitive settings and the description unless they are given

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **Key** (string): The variable name/key
- **Value** (string): The variable value
- **Category** (string): The variable category (terraform or env)
- **HCL** (switch): Whether the variable should be parsed as HCL
- **Sensitive** (switch): Whether the variable is sensitive
- **Description** (string): Optional description for the variable

**Examples:**

```powershell
Set-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "region" -Value "us-east-1" -Category "terraform"
```

```powershell
Set-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "API_KEY" -Value "secret" -Category "env" -Sensitive
```

---

## Show-TfcPolicySet

**Synopsis:** Shows a policy set with all relationships

**Description:** Retrieves a policy set with included relationships (policies, workspaces, projects, etc.)

**Parameters:**

- **PolicySetId** (string): The ID of the policy set to retrieve
- **Include** (string): Comma-separated list of relationships to include. Options: policies, workspaces, projects, workspace_exclusions, project_exclusions, stacks, stack_exclusions, current_version, newest_version

**Examples:**

```powershell
Show-TfcPolicySet -PolicySetId "polset-123"
```

```powershell
Show-TfcPolicySet -PolicySetId "polset-123" -Include "policies,workspaces,projects"
```

---

## Show-TfcRun

**Synopsis:** Shows detailed run information with relationships

**Description:** Retrieves detailed information about a run including optional relationships

**Parameters:**

- **RunId** (string): The ID of the run
- **Include** (string[]): Optional array of relationships to include (plan, apply, workspace, configuration-version, etc.)

**Examples:**

```powershell
Show-TfcRun -RunId "run-123"
```

```powershell
Show-TfcRun -RunId "run-123" -Include @('plan', 'apply', 'workspace')
```

---

## Show-TfcRunTrigger

**Synopsis:** Shows a specific run trigger

**Description:** Retrieves details of a specific run trigger by ID

**Parameters:**

- **RunTriggerId** (string): The run trigger ID

**Examples:**

```powershell
Show-TfcRunTrigger -RunTriggerId "rt-abc123"
```

---

## Show-TfcTeamToken

**Synopsis:** Shows team token with details

**Description:** Retrieves detailed information about a team token

**Parameters:**

- **TeamId** (string): The ID of the team

**Examples:**

```powershell
Show-TfcTeamToken -TeamId "team-123"
```

---

## Show-TfcWorkspace

**Synopsis:** Shows detailed workspace information with relationships

**Description:** Retrieves detailed information about a workspace including optional relationships

**Parameters:**

- **Organization** (string): The name of the organization
- **WorkspaceName** (string): The name of the workspace
- **WorkspaceId** (string): The ID of the workspace, in place of its organization and name
- **Include** (string[]): Optional array of relationships to include (current-run, outputs, readme, etc.)

**Examples:**

```powershell
Show-TfcWorkspace -Organization "my-org" -WorkspaceName "my-workspace"
```

```powershell
Show-TfcWorkspace -Organization "my-org" -WorkspaceName "my-workspace" -Include @('current-run', 'outputs')
```

```powershell
Show-TfcWorkspace -WorkspaceId "ws-abc123"
```

---

## Show-TfcWorkspaceTeamAccess

**Synopsis:** Shows team workspace access details

**Description:** Retrieves detailed information about a team's access to a workspace

**Parameters:**

- **TeamWorkspaceId** (string): The team workspace relationship ID

**Examples:**

```powershell
Show-TfcWorkspaceTeamAccess -TeamWorkspaceId "tws-abc123"
```

---

## Start-TfcStackDeploymentGroup

**Synopsis:** Starts a Stack deployment group

**Description:** Starts to plan all runs of a deployment group that does not plan on its own, because its eager plan is off.

**Parameters:**

- **StackDeploymentGroupId** (string): The ID of the deployment group (format: sdg-xxxxx)

**Examples:**

```powershell
Start-TfcStackDeploymentGroup -StackDeploymentGroupId "sdg-123"
```

---

## Stop-TfcAdminRun

**Synopsis:** Cancels a run of any organization at once

**Description:** Sets a run to canceled without waiting for Terraform to end, for example when it hangs. The state can then be incomplete. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **RunId** (string): The ID of the run (format: run-xxxxx)
- **Comment** (string): Why the run was canceled

**Examples:**

```powershell
Stop-TfcAdminRun -RunId "run-abc123" -Comment "The run hangs"
```

---

## Stop-TfcQuery

**Synopsis:** Cancels a running query

**Description:** Cancels an in-progress query run

**Parameters:**

- **QueryId** (string): The query run ID

**Examples:**

```powershell
Stop-TfcQuery -QueryId "qry-abc123"
```

---

## Stop-TfcRegistryModuleTestRun

**Synopsis:** Cancels a registry module test run

**Description:** Cancels a running test run for a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **TestRunId** (string): The test run ID to cancel

**Examples:**

```powershell
Stop-TfcRegistryModuleTestRun -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -TestRunId "modtestrun-abc123"
```

---

## Stop-TfcRegistryModuleTestRunForce

**Synopsis:** Force cancels a registry module test run

**Description:** Force cancels a running test run for a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **TestRunId** (string): The test run ID to force cancel

**Examples:**

```powershell
Stop-TfcRegistryModuleTestRunForce -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -TestRunId "modtestrun-abc123"
```

---

## Stop-TfcRun

**Synopsis:** Cancels a run

**Description:** Cancels a run that is in progress

**Parameters:**

- **RunId** (string): The run ID to cancel
- **Comment** (string): Optional comment for the cancel action

**Examples:**

```powershell
Stop-TfcRun -RunId "run-123" -Comment "Cancelling due to emergency"
```

---

## Stop-TfcRunForce

**Synopsis:** Force cancels a run

**Description:** Forcefully cancels a run that is stuck or not responding to normal cancel

**Parameters:**

- **RunId** (string): The run ID to force cancel
- **Comment** (string): Optional comment explaining the force cancel

**Examples:**

```powershell
Stop-TfcRunForce -RunId "run-abc123" -Comment "Stuck run requiring force cancel"
```

---

## Stop-TfcRunWithComment

**Synopsis:** Cancels a run with a comment

**Description:** Cancels a run and optionally provides a comment explaining why

**Parameters:**

- **RunId** (string): The ID of the run to cancel
- **Comment** (string): Optional comment explaining the cancellation reason

**Examples:**

```powershell
Stop-TfcRunWithComment -RunId "run-123" -Comment "Cancelling due to incorrect configuration"
```

```powershell
Stop-TfcRunWithComment -RunId "run-123"
```

---

## Stop-TfcStackDeploymentGroup

**Synopsis:** Cancels a Stack deployment group

**Description:** Cancels all runs of a deployment group that are not finished.

**Parameters:**

- **StackDeploymentGroupId** (string): The ID of the deployment group (format: sdg-xxxxx)

**Examples:**

```powershell
Stop-TfcStackDeploymentGroup -StackDeploymentGroupId "sdg-123"
```

---

## Stop-TfcStackDeploymentRun

**Synopsis:** Cancels a stack deployment run

**Description:** Cancels an in-progress stack deployment run

**Parameters:**

- **StackDeploymentRunId** (string): The deployment run ID

**Examples:**

```powershell
Stop-TfcStackDeploymentRun -StackDeploymentRunId "sdr-abc123"
```

---

## Stop-TfcUserImpersonation

**Synopsis:** Stops user impersonation

**Description:** Ends the current admin user impersonation session (Terraform Enterprise only)

**Examples:**

```powershell
Stop-TfcUserImpersonation
```

---

## Stop-TfcWorkspaceTransfer

**Synopsis:** Cancels the transfer of a workspace

**Description:** Cancels a transfer before it deletes the workspace in the old organization. That workspace stays locked, and the new one stays, too:
unlock the one and delete the other yourself. Only in Terraform Enterprise.

**Parameters:**

- **TransferId** (string): The ID of the transfer (format: wt-xxxxx)

**Examples:**

```powershell
Stop-TfcWorkspaceTransfer -TransferId "wt-abc123"
```

---

## Suspend-TfcUser

**Synopsis:** Suspend a user account

**Description:** Suspends a user account, which cannot sign in until Resume-TfcUser reactivates it. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **UserId** (string): The ID of the user to suspend (format: user-xxxxx)

**Examples:**

```powershell
Suspend-TfcUser -UserId user-abc123
```

---

## Test-TfcAdminSAMLCertificate

**Synopsis:** Checks a certificate before it is added

**Description:** Shows whether Terraform Enterprise can read a certificate and whether it has expired (data.attributes.is-valid). Nothing is saved.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Certificate** (string): The certificate as PEM text

**Examples:**

```powershell
(Test-TfcAdminSAMLCertificate -Certificate (Get-Content ./entra.pem -Raw)).data.attributes
```

---

## Test-TfcHYOKConfiguration

**Synopsis:** Tests an existing HYOK configuration

**Description:** Tests connectivity for an existing Hold Your Own Key (HYOK) configuration

**Parameters:**

- **ConfigurationId** (string): The ID of the HYOK configuration to test

**Examples:**

```powershell
Test-TfcHYOKConfiguration -ConfigurationId "hyokc-abc123"
```

---

## Test-TfcHYOKConfigurationNew

**Synopsis:** Tests an unpersisted HYOK configuration

**Description:** Tests connectivity for a Hold Your Own Key (HYOK) configuration before saving it.
This allows validating the configuration parameters without creating the resource.

**Parameters:**

- **Organization** (string): The name of the organization
- **Name** (string): The name of the HYOK configuration
- **KekId** (string): The name or identifier of the key encryption key in your key management service
- **AgentPoolId** (string): The ID of the agent pool that reaches the key management service
- **OidcConfigurationType** (string): The key management service of the OIDC configuration: 'aws', 'azure', 'gcp' or 'vault'
- **OidcConfiguration** (hashtable): The attributes of the OIDC configuration, for example address, role and namespace for Vault
- **KmsOptions** (hashtable): Additional options of some key management services, for example key_region for AWS

**Examples:**

```powershell
Test-TfcHYOKConfigurationNew -Organization "my-org" -Name "prod-key" -KekId "my-key" -AgentPoolId "apool-abc123" -OidcConfigurationType "vault" -OidcConfiguration @{ address = "https://vault.example.com:8200"; role = "hyok"; namespace = "admin" }
```

---

## Test-TfcNotificationConfiguration

**Synopsis:** Verifies a notification configuration

**Description:** Sends a test notification to verify the configuration

**Parameters:**

- **NotificationConfigurationId** (string): The notification configuration ID to verify

**Examples:**

```powershell
Test-TfcNotificationConfiguration -NotificationConfigurationId "nc-abc123"
```

---

## Test-TfcRegistryModuleName

**Synopsis:** Checks whether a module name is free

**Description:** Returns $true when an organization has no private module with this name and provider yet.

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The name of the module
- **Provider** (string): The provider of the module, for example aws

**Examples:**

```powershell
Test-TfcRegistryModuleName -Organization "my-org" -Name "vpc" -Provider "aws"
```

---

## Test-TfcSystemConnection

**Synopsis:** Checks the connection to the system API of Terraform Enterprise

**Description:** Returns $true if the system API answers and accepts the token. Otherwise the error says why.
This uses the system API of Terraform Enterprise, which needs TFE_SYSTEM_TOKEN.

**Examples:**

```powershell
Test-TfcSystemConnection
```

---

## Test-TfcWorkspaceId

**Synopsis:** Tests if a workspace ID is valid

**Description:** Validates the format of an HCP Terraform workspace ID

**Parameters:**

- **WorkspaceId** (string): The workspace ID to validate

**Examples:**

```powershell
Test-TfcWorkspaceId -WorkspaceId "ws-1234567890abcdef"
```

---

## Unlock-TfcWorkspace

**Synopsis:** Unlocks a workspace

**Description:** Unlocks a workspace to allow runs

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The workspace name

**Examples:**

```powershell
Unlock-TfcWorkspace -Organization "my-org" -Name "my-workspace"
```

---

## Update-TfcAccount

**Synopsis:** Updates the current user account

**Description:** Updates account details for the currently authenticated user

**Parameters:**

- **Username** (string): New username
- **Email** (string): New email address

**Examples:**

```powershell
Update-TfcAccount -Username "newusername" -Email "new@example.com"
```

---

## Update-TfcAccountPassword

**Synopsis:** Updates the current user's password

**Description:** Changes the password for the currently authenticated user

**Parameters:**

- **CurrentPassword** (securestring): The current password
- **NewPassword** (securestring): The new password
- **NewPasswordConfirmation** (securestring): Confirmation of the new password

**Examples:**

```powershell
Update-TfcAccountPassword -CurrentPassword (ConvertTo-SecureString "old" -AsPlainText -Force) -NewPassword (ConvertTo-SecureString "new" -AsPlainText -Force) -NewPasswordConfirmation (ConvertTo-SecureString "new" -AsPlainText -Force)
```

---

## Update-TfcAdminBanner

**Synopsis:** Changes an announcement of Terraform Enterprise

**Description:** Changes a banner. Settings that are not given stay as they are. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **BannerId** (string): The ID of the banner (format: ab-xxxxx)
- **Title** (string): The new heading, up to 100 characters
- **Body** (string): The new text, up to 500 characters. It can have HTML
- **Style** (string): How the banner looks: info, warning or critical
- **SignedInOnly** (bool): $true hides the banner on the sign-in page, $false shows it there, too
- **PublishAt** (datetime): Show the banner from this time on. It needs -ExpireAt, too
- **ExpireAt** (datetime): Show the banner until this time. It needs -PublishAt, too
- **RemoveSchedule** (switch): Show the banner from now on until it is deleted

**Examples:**

```powershell
Update-TfcAdminBanner -BannerId "ab-abc123" -Style critical -Body "The maintenance takes longer."
```

---

## Update-TfcAdminCostEstimationSettings

**Synopsis:** Changes the cost estimation settings of Terraform Enterprise

**Description:** Turns cost estimation on or off for the whole server, and sets with which accounts it reads the prices of the clouds. Settings that are not given stay as they are.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Enabled** (bool): Whether organizations can use cost estimation
- **AwsAccessKeyId** (string): The ID of an AWS access key
- **AwsSecretKey** (securestring): The secret of the AWS access key
- **GcpCredentials** (securestring): The JSON key of a service account of Google Cloud
- **AzureClientId** (string): The client ID of an Azure application
- **AzureClientSecret** (securestring): The client secret of the Azure application
- **AzureSubscriptionId** (string): The ID of the Azure subscription
- **AzureTenantId** (string): The ID of the Azure tenant

**Examples:**

```powershell
Update-TfcAdminCostEstimationSettings -Enabled $true -AwsAccessKeyId "AKIAEXAMPLE" -AwsSecretKey (Read-Host -AsSecureString)
```

---

## Update-TfcAdminCustomizationSettings

**Synopsis:** Changes texts and links of Terraform Enterprise

**Description:** Changes what users see on the pages of Terraform Enterprise. The texts can have HTML. Settings that are not given stay as they are.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **SupportEmailAddress** (string): The address for support in emails of Terraform Enterprise
- **LoginHelp** (string): The text on the sign-in page
- **Footer** (string): The text at the bottom of each page
- **ErrorText** (string): The text on an error page
- **NewUserText** (string): The text for users who are not in an organization yet
- **InternalSupportUrl** (string): The address of the support link in the help menu
- **InternalDocumentationUrl** (string): The address of the documentation link in the help menu
- **InternalTutorialsUrl** (string): The address of the tutorials link in the help menu
- **AvatarSources** (hashtable[]): Where pictures of users come from, such as @{ source = 'gravatar'; enabled = $false }

**Examples:**

```powershell
Update-TfcAdminCustomizationSettings -LoginHelp "Sign in with your company account."
```

---

## Update-TfcAdminGeneralSettings

**Synopsis:** Changes the general settings of Terraform Enterprise

**Description:** Changes limits and defaults of the whole server. Settings that are not given stay as they are.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **RequireTwoFactorForAdmins** (bool): Whether site administrators need two-factor authentication
- **LimitUserOrganizationCreation** (bool): Whether only site administrators can create organizations
- **EnablePublicRegistration** (bool): Whether anybody can create an account on the sign-up page
- **ApiRateLimitingEnabled** (bool): Whether the number of API requests is limited
- **ApiRateLimit** (int): The number of API requests per second that a client can send, at least 30
- **PlanTimeout** (string): The longest time for a plan, such as "2h". An organization can have its own
- **ApplyTimeout** (string): The longest time for an apply, such as "24h". An organization can have its own
- **DefaultRemoteStateAccess** (bool): Whether the other workspaces of an organization can read the state of a new workspace
- **SendPassingStatusesForUntriggeredSpeculativePlans** (bool): Whether pull requests that do not change the files of a workspace get a passing status
- **AllowSpeculativePlansOnPullRequestsFromForks** (bool): Whether pull requests from forks start plans. Code from a fork can then read what a plan can read
- **LimitOrganizationsPerUser** (bool): Whether the number of organizations of a user is limited
- **DefaultOrganizationsPerUserCeiling** (int): The largest number of organizations of a user
- **LimitWorkspacesPerOrganization** (bool): Whether the number of workspaces of an organization is limited
- **DefaultWorkspacesPerOrganizationCeiling** (int): The largest number of workspaces of an organization
- **AgentsEnabled** (bool): Whether agents can be used
- **AgentPollingRetryAfter** (int): The seconds that an agent waits before it asks for work again
- **AutomaticAssessmentInterval** (int): The hours between two automatic health assessments of a workspace
- **MaximumConcurrentAssessments** (int): The largest number of health assessments at the same time
- **StacksEnabled** (bool): Whether Stacks can be used

**Examples:**

```powershell
Update-TfcAdminGeneralSettings -ApiRateLimit 50 -PlanTimeout "1h"
```

---

## Update-TfcAdminOrganization

**Synopsis:** Changes the limits and the sharing of an organization

**Description:** Changes what only a site administrator can change for an organization of Terraform Enterprise. Settings that are not given stay as they
are. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Organization** (string): The name of the organization
- **AccessBetaTools** (bool): Whether the workspaces of the organization can use beta versions of Terraform
- **GlobalModuleSharing** (bool): Whether all organizations can use the modules of this one. It replaces a list of Set-TfcAdminRegistryConsumer
- **GlobalProviderSharing** (bool): Whether all organizations can use the providers of this one. It replaces a list of Set-TfcAdminRegistryConsumer
- **Disabled** (bool): $true takes all access to the organization away from its users
- **PlanTimeout** (string): The longest time for a plan, such as "2h". With an empty text, the setting for all organizations applies
- **ApplyTimeout** (string): The longest time for an apply, such as "24h". With an empty text, the setting for all organizations applies
- **WorkspaceLimit** (int): The largest number of workspaces. 0 means no limit

**Examples:**

```powershell
Update-TfcAdminOrganization -Organization "my-org" -WorkspaceLimit 50 -PlanTimeout "1h"
```

---

## Update-TfcAdminSAMLCertificate

**Synopsis:** Changes a certificate of the identity provider

**Description:** Renames a certificate of the identity provider, or replaces it. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **CertificateId** (string): The ID of the certificate (format: idpc-xxxxx)
- **Name** (string): The new name
- **Certificate** (string): The new certificate as PEM text

**Examples:**

```powershell
Update-TfcAdminSAMLCertificate -CertificateId "idpc-abc123" -Name "Entra ID, old"
```

---

## Update-TfcAdminSAMLSettings

**Synopsis:** Changes the SAML settings of Terraform Enterprise

**Description:** Sets how users sign in to the whole server with an identity provider. Wrong settings can lock users out. New-TfcAdminSAMLCertificate
adds the certificate of the identity provider. Settings that are not given stay as they are.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Enabled** (bool): Whether users sign in with the identity provider
- **ShowDebugDialog** (bool): Whether a site administrator sees the answer of the identity provider when signing in
- **ProviderType** (string): The kind of identity provider: entra, okta or saml
- **SsoEndpointUrl** (string): The address of the identity provider for signing in
- **SloEndpointUrl** (string): The address of the identity provider for signing out
- **AttrUsername** (string): The name of the SAML attribute with the user name
- **AttrGroups** (string): The name of the SAML attribute with the teams
- **TeamManagementEnabled** (bool): Whether the identity provider decides who is in which team
- **AttrSiteAdmin** (string): The name of the SAML attribute that makes a user a site administrator
- **SiteAdminRole** (string): The team name that makes a user a site administrator
- **AttrSiteAuditor** (string): The name of the SAML attribute that makes a user a site auditor
- **SiteAuditorRole** (string): The team name that makes a user a site auditor
- **SsoApiTokenSessionTimeout** (int): The seconds after which a user has to sign in again to use API tokens
- **AuthnRequestsSigned** (bool): Whether Terraform Enterprise signs its requests
- **WantAssertionsSigned** (bool): Whether the identity provider has to sign its answers
- **Certificate** (string): The certificate for signing requests, as PEM text
- **PrivateKey** (securestring): The private key of the certificate, as PEM text
- **SignatureSigningMethod** (string): How requests are signed: SHA1 or SHA256
- **SignatureDigestMethod** (string): The digest of the signature: SHA1 or SHA256
- **MaxMessageSizeInBytes** (int): The largest size of a SAML message

**Examples:**

```powershell
Update-TfcAdminSAMLSettings -AttrGroups "MemberOf" -SsoApiTokenSessionTimeout 1209600
```

---

## Update-TfcAdminSCIMSettings

**Synopsis:** Changes the SCIM settings of Terraform Enterprise

**Description:** Pauses SCIM, or sets which groups of the identity provider make users site administrators and site auditors. Settings that are not
given stay as they are. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Paused** (bool): $true stops changes by the identity provider for a while, $false continues
- **SiteAdminGroupId** (string): The ID of the group whose members are site administrators. With an empty text, no group is
- **SiteAuditorGroupId** (string): The ID of the group whose members are site auditors. With an empty text, no group is

**Examples:**

```powershell
Update-TfcAdminSCIMSettings -Paused $true
```

```powershell
Update-TfcAdminSCIMSettings -SiteAuditorGroupId (Get-TfcAdminSCIMGroup -Search "auditors").data[0].id
```

---

## Update-TfcAdminSMTPSettings

**Synopsis:** Changes the email settings of Terraform Enterprise

**Description:** Sets with which server Terraform Enterprise sends emails. Settings that are not given stay as they are.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Enabled** (bool): Whether Terraform Enterprise sends emails
- **Server** (string): The address of the mail server
- **Port** (int): The port of the mail server
- **Sender** (string): The email address of the sender
- **Auth** (string): How to sign in to the mail server: none, plain or login
- **Username** (string): The user name for the mail server
- **Password** (securestring): The password for the mail server
- **TestEmailAddress** (string): Send a test message to this address. The address is not saved

**Examples:**

```powershell
Update-TfcAdminSMTPSettings -Enabled $true -Server "mail.example.com" -Port 587 -Sender "terraform@example.com" -Auth login -Username "terraform" -Password (Read-Host -AsSecureString)
```

---

## Update-TfcAdminTeamSCIMGroup

**Synopsis:** Pauses or continues the updates of a team by its group

**Description:** Stops or continues changes to a team by the SCIM group that it is connected to. When it continues, the team gets the current members
of the group. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **TeamId** (string): The ID of the team (format: team-xxxxx)
- **Paused** (bool): $true stops the changes for a while, $false continues

**Examples:**

```powershell
Update-TfcAdminTeamSCIMGroup -TeamId "team-abc123" -Paused $true
```

---

## Update-TfcAdminTwilioSettings

**Synopsis:** Changes the text message settings of Terraform Enterprise

**Description:** Sets with which Twilio account Terraform Enterprise sends text messages for two-factor authentication. Settings that are not given stay as they are.
Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Enabled** (bool): Whether Terraform Enterprise sends text messages
- **AccountSid** (string): The ID of the Twilio account
- **AuthToken** (securestring): The token of the Twilio account
- **FromNumber** (string): The phone number that sends the messages

**Examples:**

```powershell
Update-TfcAdminTwilioSettings -Enabled $true -AccountSid "AC123" -AuthToken (Read-Host -AsSecureString) -FromNumber "555-555-0100"
```

---

## Update-TfcAgentPool

**Synopsis:** Updates an agent pool

**Description:** Updates an existing agent pool. Supports updating allowed-projects and
excluded-workspaces relationships.

**Parameters:**

- **AgentPoolId** (string): The agent pool ID
- **Name** (string): New name for the pool
- **OrganizationScoped** (bool): Whether the pool is available to all workspaces
- **AllowedProjects** (string[]): Array of project IDs allowed to use this pool (replaces the existing list)
- **ExcludedWorkspaces** (string[]): Array of workspace IDs that should NOT use this pool (replaces the existing list)
- **AllowedWorkspaces** (string[]): The IDs of the workspaces that can use this pool (only when -OrganizationScoped:$false)
- **AllowedStacks** (string[]): The IDs of the Stacks that can use this pool (only when -OrganizationScoped:$false)
- **AllowedModules** (string[]): The IDs of the registry modules whose tests can use this pool (only when -OrganizationScoped:$false)
- **ExcludedStacks** (string[]): The IDs of the Stacks that cannot use this pool
- **ExcludedModules** (string[]): The IDs of the registry modules whose tests cannot use this pool

**Examples:**

```powershell
Update-TfcAgentPool -AgentPoolId "apool-abc123" -Name "new-name"
```

```powershell
Update-TfcAgentPool -AgentPoolId "apool-abc123" -AllowedProjects @("prj-xyz789")
```

---

## Update-TfcExplorerView

**Synopsis:** Changes a saved view of the explorer

**Description:** Changes the name or the query of a saved view. What you leave out stays as it is.

**Parameters:**

- **Organization** (string): The organization name
- **ViewId** (string): The ID of the saved view (format: sq-xxxxx)
- **Name** (string): The new name of the view
- **Filter** (hashtable[]): Optional filters, each a hashtable with the keys Field, Operator and Value. A row must match all of them. They replace the existing ones; an empty list removes them
- **Sort** (string[]): Optional fields to sort by; a leading hyphen reverses the order
- **Field** (string[]): Optional fields to return. An empty list returns all

**Examples:**

```powershell
Update-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123" -Name "Workspaces with drift"
```

```powershell
Update-TfcExplorerView -Organization "my-org" -ViewId "sq-abc123" -Filter @{ Field = "project_name"; Operator = "is"; Value = "web" }
```

---

## Update-TfcGPGKey

**Synopsis:** Updates a GPG key

**Description:** Updates the namespace of an existing GPG key

**Parameters:**

- **RegistryName** (string): The registry name (e.g., "private")
- **Namespace** (string): The current namespace (organization name)
- **KeyId** (string): The GPG key ID
- **NewNamespace** (string): The new namespace to assign to the key

**Examples:**

```powershell
Update-TfcGPGKey -RegistryName "private" -Namespace "my-org" -KeyId "12345" -NewNamespace "new-org"
```

---

## Update-TfcHYOKConfiguration

**Synopsis:** Changes a HYOK configuration

**Description:** Changes the settings of a Hold Your Own Key (HYOK) configuration. Settings that are not given stay as they are.

**Parameters:**

- **ConfigurationId** (string): The ID of the HYOK configuration (format: hyokc-xxxxx)
- **Name** (string): The new name
- **KekId** (string): The name or ID of the key encryption key in the key management service
- **KmsOptions** (hashtable): Additional options of some key management services, for example key-region for AWS
- **Primary** (bool): Whether new data is encrypted with this configuration
- **AgentPoolId** (string): The ID of the agent pool that reaches the key management service

**Examples:**

```powershell
Update-TfcHYOKConfiguration -ConfigurationId "hyokc-123" -Name "prod-key" -Primary $true
```

---

## Update-TfcIPAllowList

**Synopsis:** Updates an IP allowlist

**Description:** Updates an existing IP allowlist's name, description or scope

**Parameters:**

- **IPAllowListId** (string): The IP allowlist ID
- **Name** (string): New name
- **Description** (string): New description
- **EnforcementScope** (string): Updated enforcement scope: 'organization', 'all_agent_pools' or 'selected_agent_pools'

**Examples:**

```powershell
Update-TfcIPAllowList -IPAllowListId "crl-abc123" -Name "branch-offices"
```

---

## Update-TfcIPAllowListRange

**Synopsis:** Updates a CIDR range of an IP allowlist

**Description:** Changes the range, the description or the enforcement of a CIDR range

**Parameters:**

- **CidrRangeId** (string): The ID of the CIDR range
- **CidrRange** (string): The new IPv4 CIDR range
- **Description** (string): The new description
- **Enabled** (bool): Whether the range is enforced

**Examples:**

```powershell
Update-TfcIPAllowListRange -CidrRangeId "cidr-abc123" -CidrRange "10.0.0.0/16"
```

```powershell
Update-TfcIPAllowListRange -CidrRangeId "cidr-abc123" -Enabled $false
```

---

## Update-TfcModule

**Synopsis:** Installs the newest version of this module

**Description:** Updates the TerraformCloud module from the repository that it was installed from, which is usually the PowerShell Gallery.
The version in use stays installed, and PowerShell uses the new one in the next session. With -WhatIf, it only shows which
version is the newest. It asks before it installs a new major version, which can break scripts.

**Parameters:**

- **Force** (switch): Installs a new major version without asking

**Examples:**

```powershell
Update-TfcModule -WhatIf
```

```powershell
Update-TfcModule
```

---

## Update-TfcNoCodeModule

**Synopsis:** Update a no-code module

**Description:** Updates a no-code module's configuration

**Parameters:**

- **NoCodeModuleId** (string): The ID of the no-code module (format: ncm-xxxxx)
- **Enabled** (bool): Whether the module is enabled for use
- **VersionPin** (string): Pin to a specific module version

**Examples:**

```powershell
Update-TfcNoCodeModule -NoCodeModuleId ncm-abc123 -Enabled $false
```

---

## Update-TfcNotificationConfiguration

**Synopsis:** Updates a notification configuration

**Description:** Updates an existing notification configuration

**Parameters:**

- **NotificationConfigurationId** (string): The notification configuration ID
- **Name** (string): New name
- **Url** (string): New URL
- **Enabled** (bool): Whether enabled
- **Triggers** (string[]): New triggers array
- **Token** (string): A new secret that HCP Terraform signs each message with. An empty text removes it
- **EmailUserIds** (string[]): The IDs of the users who get the emails, in place of the ones so far

**Examples:**

```powershell
Update-TfcNotificationConfiguration -NotificationConfigurationId "nc-abc123" -Enabled $false
```

---

## Update-TfcOAuthClient

**Synopsis:** Updates an OAuth client

**Description:** Updates an existing OAuth client configuration in HCP Terraform

**Parameters:**

- **OAuthClientId** (string): The ID of the OAuth client to update
- **Name** (string): New display name for the OAuth client
- **Key** (string): New OAuth application key/client ID
- **Secret** (string): New OAuth application secret
- **OAuthTokenString** (string): New access token of the Git provider. HCP Terraform uses it from the next run on
- **RsaPublicKey** (string): The SSH public key of the application link in Bitbucket Data Center. The private key goes into Secret
- **AdoOrganizationName** (string): The name of the Azure DevOps organization, for a token that is limited to one organization
- **OrganizationScoped** (bool): $true makes the client available to the whole organization, $false only to the projects of Add-TfcOAuthClientProject

**Examples:**

```powershell
Update-TfcOAuthClient -OAuthClientId "oc-123" -Name "Updated GitHub Connection"
```

```powershell
Update-TfcOAuthClient -OAuthClientId "oc-123" -Key "new-key" -Secret "new-secret"
```

```powershell
Update-TfcOAuthClient -OAuthClientId "oc-123" -OAuthTokenString $newToken
```

---

## Update-TfcOAuthToken

**Synopsis:** Update an OAuth token

**Description:** Updates an OAuth token's SSH key

**Parameters:**

- **OAuthTokenId** (string): The ID of the OAuth token (format: ot-xxxxx)
- **SSHKey** (string): The private SSH key that HCP Terraform uses to clone Git submodules

**Examples:**

```powershell
Update-TfcOAuthToken -OAuthTokenId ot-abc123 -SSHKey (Get-Content ./id_ed25519 -Raw)
```

---

## Update-TfcOIDCConfiguration

**Synopsis:** Changes an OIDC configuration for your own encryption keys

**Description:** Changes how HCP Terraform signs in to the key management service of AWS, Azure, Google Cloud or Vault. Settings that are not given
stay as they are. The cloud of a configuration cannot change.

**Parameters:**

- **ConfigurationId** (string): The ID of the OIDC configuration
- **RoleArn** (string): The AWS role to assume
- **ClientId** (string): The client ID of the Entra ID application
- **SubscriptionId** (string): The ID of the Azure subscription
- **TenantId** (string): The tenant ID of the Entra ID application
- **ServiceAccountEmail** (string): The Google Cloud service account
- **WorkloadProviderName** (string): The full path of the workload identity provider: projects/<number>/locations/global/workloadIdentityPools/<pool>/providers/<provider>
- **ProjectNumber** (string): The number of the Google Cloud project
- **VaultAddress** (string): The address of Vault
- **VaultRole** (string): The role in the JWT auth method of Vault
- **VaultNamespace** (string): The namespace of the JWT auth method
- **VaultAuthPath** (string): The path of the JWT auth method.
- **VaultCACertificate** (string): The certificate of Vault in Base64, when a public authority did not sign it

**Examples:**

```powershell
Update-TfcOIDCConfiguration -ConfigurationId "awsoidc-123" -RoleArn "arn:aws:iam::123456789012:role/hyok"
```

```powershell
Update-TfcOIDCConfiguration -ConfigurationId "voidc-123" -VaultRole "hyok"
```

---

## Update-TfcOrganization

**Synopsis:** Updates an existing organization

**Description:** Updates properties of an existing organization

**Parameters:**

- **Organization** (string): The organization name
- **Email** (string): New admin email address (optional)
- **SessionTimeout** (int): New session timeout in minutes (optional)
- **SessionRemember** (int): New session remember duration in minutes (optional)
- **CollaboratorAuthPolicy** (string): New authentication policy (optional)
- **NewName** (string): A new name for the organization. Its address changes with it
- **DefaultExecutionMode** (string): Where runs of the workspaces take place by default: remote, local or agent
- **DefaultAgentPoolId** (string): The ID of the agent pool for the default execution mode agent
- **AssessmentsEnforced** (bool): Whether all workspaces have health assessments, whatever their own setting says
- **CostEstimationEnabled** (bool): Whether the plans show estimated costs
- **AllowForceDeleteWorkspaces** (bool): Whether administrators of a workspace can delete it while it still manages resources
- **AggregatedCommitStatusEnabled** (bool): Whether a commit gets one status for all its workspaces
- **SendPassingStatuses** (bool): Whether a commit gets a status from the workspaces whose files it does not change too. Only without -AggregatedCommitStatusEnabled
- **SpeculativePlanManagementEnabled** (bool): Whether a new commit cancels the plans of the commits before it in the same pull request
- **OwnersTeamSamlRoleId** (string): The name of the team in your SAML provider whose members are owners
- **EnforceHyok** (bool): Whether new workspaces encrypt their data with your own key
- **UserTokensEnabled** (bool): Whether user tokens have access to the organization. Without it, only team and organization tokens work
- **StacksDefaultExecutionMode** (string): Where runs of the Stacks take place by default: remote or agent
- **StacksDefaultAgentPoolId** (string): The ID of the agent pool for the default execution mode agent of the Stacks
- **RecoverableItemsEnabled** (bool): Whether deleted workspaces and Stacks are kept for a while, so that they can be restored (beta)

**Examples:**

```powershell
Update-TfcOrganization -Organization "my-org" -Email "newemail@example.com"
```

```powershell
Update-TfcOrganization -Organization "my-org" -DefaultExecutionMode "agent" -DefaultAgentPoolId "apool-abc123"
```

---

## Update-TfcPolicy

**Synopsis:** Updates an existing policy

**Description:** Updates a Sentinel or OPA policy's metadata or enforcement level

**Parameters:**

- **PolicyId** (string): The policy ID
- **Name** (string): Optional new policy name
- **Description** (string): Optional new description
- **EnforcementLevel** (string): Enforcement level. For sentinel: advisory, soft-mandatory or hard-mandatory. For opa: advisory or mandatory. For tfpolicy: advisory, mandatory or mandatory_overridable
- **Query** (string): The query that returns the violations, such as data.terraform.deny. Only for the kind opa

**Examples:**

```powershell
Update-TfcPolicy -PolicyId "pol-123" -EnforcementLevel "hard-mandatory"
```

---

## Update-TfcPolicySet

**Synopsis:** Updates an existing policy set

**Description:** Updates a policy set's metadata or targeting

**Parameters:**

- **PolicySetId** (string): The policy set ID
- **Name** (string): Optional new name
- **Description** (string): Optional new description
- **Global** (bool): Optional global setting
- **Overridable** (bool): Optional overridable setting
- **AgentEnabled** (bool): Whether the policies run in the agent, which Sentinel policies need to be overridable. Only for the kind sentinel
- **PolicyToolVersion** (string): The version of Sentinel or OPA that evaluates the policies, such as 0.40.0
- **VcsRepo** (hashtable): The repository with the policies, as a hashtable with identifier, branch, oauth-token-id and so on
- **PoliciesPath** (string): The folder in the repository that has the policies
- **TagMatchingLogic** (string): Whether any or all tag selectors must match a workspace. Add selectors with Add-TfcPolicySetTagSelector
- **WorkspaceIds** (string[]): The IDs of the workspaces that the policy set applies to. This and the other lists of IDs take the place of the ones so far
- **ProjectIds** (string[]): The IDs of the projects that the policy set applies to
- **StackIds** (string[]): The IDs of the Stacks that the policy set applies to (only for the kind tfpolicy)
- **ExcludedWorkspaceIds** (string[]): The IDs of the workspaces that the policy set leaves out
- **ExcludedProjectIds** (string[]): The IDs of the projects that a global policy set leaves out
- **ExcludedStackIds** (string[]): The IDs of the Stacks that the policy set leaves out (only for the kind tfpolicy)
- **ScopingType** (string): What decides where the policy set applies: explicit for the lists of IDs, tag for -TagSelectors. A change removes what was set before
- **TagSelectors** (hashtable[]): The tags of the workspaces that the policy set applies to (needs -TagMatchingLogic), each a hashtable with key and value, such as @{ key = "env"; value = "prod" }. A global policy set leaves workspaces out with exclude = $true. A workspace or project must have the tag already
- **PolicyUpdatePatterns** (string[]): Patterns for the files of the repository whose changes update the policy set, such as "policies/**/*"

**Examples:**

```powershell
Update-TfcPolicySet -PolicySetId "polset-123" -Global
```

```powershell
Update-TfcPolicySet -PolicySetId "polset-abc123" -ProjectIds "prj-abc123" -ExcludedWorkspaceIds "ws-abc123"
```

---

## Update-TfcPolicySetParameter

**Synopsis:** Updates a policy set parameter

**Description:** Updates an existing parameter for a policy set in HCP Terraform

**Parameters:**

- **PolicySetId** (string): The ID of the policy set that owns the parameter
- **ParameterId** (string): The ID of the parameter to update
- **Key** (string): The new parameter key/name
- **Value** (string): The new parameter value
- **Sensitive** (switch): Whether the parameter value is sensitive

**Examples:**

```powershell
Update-TfcPolicySetParameter -PolicySetId "polset-123" -ParameterId "var-456" -Value "new-value"
```

```powershell
Update-TfcPolicySetParameter -PolicySetId "polset-123" -ParameterId "var-456" -Key "new-key" -Value "new-value" -Sensitive
```

---

## Update-TfcPolicySetPrewrittenPolicy

**Synopsis:** Updates pre-written policies in a policy set

**Description:** Moves pre-written policies of a policy set to the current version. Policies that are also in other policy sets change there, too.
When one of the policies cannot be updated, none of them changes.

**Parameters:**

- **PolicySetId** (string): The ID of the policy set (format: polset-xxxxx)
- **PolicyIds** (string[]): The IDs of the policies (format: pol-xxxxx)

**Examples:**

```powershell
Update-TfcPolicySetPrewrittenPolicy -PolicySetId "polset-123" -PolicyIds "pol-1", "pol-2"
```

---

## Update-TfcProject

**Synopsis:** Updates a project

**Description:** Updates an existing project in HCP Terraform, including project-level
defaults that inherit to workspaces.

**Parameters:**

- **ProjectId** (string): The project ID
- **Name** (string): New name for the project
- **Description** (string): New description for the project
- **DefaultExecutionMode** (string): Updated default execution mode: 'remote', 'local', or 'agent'
- **DefaultAgentPoolId** (string): Updated default agent pool ID (pass empty string to clear)
- **AutoDestroyActivityDuration** (string): Updated auto-destroy inactivity duration (e.g., "14d")
- **TagBindings** (hashtable[]): The tags of the project, each a hashtable with key and value. They replace all tags that it has, and an empty list removes them all. Set-TfcProjectTagBinding adds tags and keeps the others
- **StacksDefaultExecutionMode** (string): Where runs of the Stacks in the project take place by default: remote, agent, or inherit to use the default of the organization again
- **StacksDefaultAgentPoolId** (string): The ID of the agent pool for the default execution mode agent of the Stacks

**Examples:**

```powershell
Update-TfcProject -ProjectId "prj-123" -Name "new-name"
```

```powershell
Update-TfcProject -ProjectId "prj-123" -TagBindings @{ key = "env"; value = "test" }, @{ key = "team"; value = "web" }

Gives the project these two tags and removes its other tags
```

```powershell
Update-TfcProject -ProjectId "prj-123" -DefaultExecutionMode "agent" -DefaultAgentPoolId "apool-abc123"
```

```powershell
Update-TfcProject -ProjectId "prj-abc123" -DefaultExecutionMode "inherit"
```

---

## Update-TfcProjectTeamAccess

**Synopsis:** Updates team access for a project

**Description:** Updates the access level and custom permissions for a team's access to a project

**Parameters:**

- **TeamProjectId** (string): The team project relationship ID
- **Access** (string): Access level ('read', 'write', 'maintain', 'admin', or 'custom')
- **RunsAccess** (string): Custom permission for runs ('read', 'plan', or 'apply'); this and the following ones need the access level 'custom'
- **VariablesAccess** (string): Custom permission for variables ('none', 'read', or 'write')
- **StateVersionsAccess** (string): Custom permission for state versions ('none', 'read-outputs', 'read', or 'write')
- **SentinelMocksAccess** (string): Custom permission for sentinel mocks ('none' or 'read')
- **WorkspaceLockingAccess** (bool): Whether the team may lock and unlock workspaces
- **SettingsAccess** (string): Custom permission for the settings of the project ('read', 'update', or 'delete')
- **TeamsAccess** (string): Custom permission for the teams of the project ('none', 'read', or 'manage')
- **WorkspaceCreateAccess** (bool): Whether the team may create workspaces in the project
- **WorkspaceDeleteAccess** (bool): Whether the team may delete workspaces of the project
- **WorkspaceMoveAccess** (bool): Whether the team may move workspaces into and out of the project
- **RunTasksAccess** (bool): Whether the team may manage the run tasks of the workspaces

**Examples:**

```powershell
Update-TfcProjectTeamAccess -TeamProjectId "tprj-abc123" -Access "write"
```

---

## Update-TfcProviderSet

**Synopsis:** Updates a provider set

**Description:** Changes only what is given. -ProjectIds and -WorkspaceIds replace the whole list.
Provider sets are a beta feature of HCP Terraform.

**Parameters:**

- **ProviderSetId** (string): The ID of the provider set (format: provset-xxxxx)
- **Name** (string): The new name of the provider set
- **ProviderSource** (string): The full address of the provider, such as registry.terraform.io/hashicorp/aws
- **Configuration** (string): The provider block in HCL
- **Description** (string): A description of the provider set
- **Global** (bool): Whether every no-code workspace of the organization uses the provider set
- **Priority** (bool): Whether this configuration is used in place of one that is set for a project or workspace
- **ProjectIds** (string[]): The IDs of all projects that use the provider set. An empty list removes all
- **WorkspaceIds** (string[]): The IDs of all workspaces that use the provider set. An empty list removes all

**Examples:**

```powershell
Update-TfcProviderSet -ProviderSetId "provset-123" -Priority $true
```

```powershell
Update-TfcProviderSet -ProviderSetId "provset-123" -ProjectIds "prj-123", "prj-456"
```

---

## Update-TfcRegistryModule

**Synopsis:** Updates a private registry module

**Description:** Updates settings for a private registry module, including VCS repository and test configuration

**Parameters:**

- **Organization** (string): The organization name
- **Namespace** (string): The namespace of the module
- **Name** (string): The name of the module
- **Provider** (string): The provider name
- **VcsRepo** (hashtable): Optional hashtable for VCS repository settings (e.g., @{identifier="org/repo"; branch="main"})
- **TestConfig** (hashtable): Optional hashtable for test configuration (e.g., @{tests-enabled=$true})

**Examples:**

```powershell
Update-TfcRegistryModule -Organization "my-org" -Namespace "my-org" -Name "vpc" -Provider "aws" -VcsRepo @{identifier="my-org/terraform-aws-vpc"; branch="main"}
```

```powershell
Update-TfcRegistryModule -Organization "my-org" -Namespace "my-org" -Name "vpc" -Provider "aws" -TestConfig @{"tests-enabled"=$true}
```

---

## Update-TfcRegistryModuleTestVariable

**Synopsis:** Updates a test variable for a registry module

**Description:** Updates an existing variable for testing a private registry module

**Parameters:**

- **Organization** (string): The organization name
- **ModuleName** (string): The module name
- **ProviderName** (string): The provider name
- **VariableId** (string): The variable ID to update
- **Key** (string): The variable key name
- **Value** (string): The variable value
- **HCL** (Nullable[bool]): Whether the value is HCL
- **Sensitive** (Nullable[bool]): Whether the variable is sensitive
- **Description** (string): What the variable is for

**Examples:**

```powershell
Update-TfcRegistryModuleTestVariable -Organization "my-org" -ModuleName "vpc" -ProviderName "aws" -VariableId "var-abc123" -Value "us-west-2"
```

---

## Update-TfcRegistryModuleVersion

**Synopsis:** Deprecates or revokes a version of a private module

**Description:** Changes the state of a module version:
- Deprecated: everybody who uses the version gets a warning.
- Undeprecated: takes the deprecation back.
- Revoked: nobody new can use the version. It must be deprecated first.
- Unrevoked: takes the revocation back, the version is deprecated again.
The plan of the organization must include these states.

**Parameters:**

- **OrganizationName** (string): The organization name
- **Name** (string): The name of the module
- **Provider** (string): The provider of the module, for example aws
- **Version** (string): The version of the module
- **Status** (string): The new state: Deprecated, Undeprecated, Revoked or Unrevoked
- **Reason** (string): The text that the users of the version see
- **Link** (string): A page with more information

**Examples:**

```powershell
Update-TfcRegistryModuleVersion -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -Status "Deprecated" -Reason "Use version 2" -Link "https://example.com/upgrade"
```

```powershell
Update-TfcRegistryModuleVersion -OrganizationName "my-org" -Name "vpc" -Provider "aws" -Version "1.0.0" -Status "Undeprecated"
```

---

## Update-TfcReservedTagKey

**Synopsis:** Updates a reserved tag key

**Description:** Updates a specific reserved tag key

**Parameters:**

- **ReservedTagId** (string): The reserved tag ID
- **Key** (string): The new key name
- **DisableOverrides** (bool): Whether workspaces have to use the value that their project has for the key

**Examples:**

```powershell
Update-TfcReservedTagKey -ReservedTagId "rtag-abc123" -Key "new-key-name"
```

---

## Update-TfcRunTask

**Synopsis:** Updates a run task

**Description:** Updates an existing run task, including its optional agent-pool relationship.

**Parameters:**

- **RunTaskId** (string): The run task ID
- **Name** (string): New name for the task
- **Url** (string): New URL for the task
- **HmacKey** (string): New HMAC key
- **Enabled** (bool): Whether the task is enabled
- **Description** (string): New description
- **AgentPoolId** (string): Agent pool ID for routing requests (pass empty string to clear)

**Examples:**

```powershell
Update-TfcRunTask -RunTaskId "task-abc123" -Enabled $false
```

```powershell
Update-TfcRunTask -RunTaskId "task-abc123" -AgentPoolId "apool-xyz789"
```

---

## Update-TfcRunTaskConfig

**Synopsis:** Changes a run task configuration

**Description:** Changes when a run task starts, what happens when it fails, or where it applies. What is not given stays as it is.

**Parameters:**

- **TaskConfigId** (string): The ID of the run task configuration (format: taskcfg-xxxxx)
- **EnforcementLevel** (string): What happens when the run task fails: advisory shows a warning, mandatory stops the run
- **Stages** (string[]): The stages in which the run task starts, in place of the existing ones
- **Global** (switch): Apply the run task to every workspace of the organization
- **ProjectIds** (string[]): Apply the run task to the workspaces of the projects with these IDs, in place of the existing ones

**Examples:**

```powershell
Update-TfcRunTaskConfig -TaskConfigId "taskcfg-123" -EnforcementLevel mandatory
```

```powershell
Update-TfcRunTaskConfig -TaskConfigId "taskcfg-123" -ProjectIds "prj-123", "prj-456"
```

---

## Update-TfcSSHKey

**Synopsis:** Updates an SSH key

**Description:** Updates the name of an existing SSH key

**Parameters:**

- **SSHKeyId** (string): The SSH key ID
- **Name** (string): New name for the key

**Examples:**

```powershell
Update-TfcSSHKey -SSHKeyId "sshkey-abc123" -Name "Updated Key Name"
```

---

## Update-TfcStack

**Synopsis:** Update an existing stack

**Description:** Updates the settings of an existing stack. What is not given stays as it is

**Parameters:**

- **StackId** (string): The ID of the stack
- **Name** (string): New name for the stack
- **Description** (string): New description for the stack. An empty text removes it
- **ProjectId** (string): The project to move the stack to
- **VcsRepo** (hashtable): The connection to a repository, a hashtable with identifier, oauth-token-id or github-app-installation-id, branch, tags-regex and trigger-disabled. HCP Terraform sets trigger-disabled to $false whenever it is not given. $null disconnects the repository. Connecting one fetches nothing: call Invoke-TfcStackFetchLatestVCS for that
- **WorkingDirectory** (string): The folder of the repository that has the Stack configuration. An empty text means the root of the repository
- **TriggerPatterns** (string[]): The files whose changes start a new configuration, as glob patterns such as "envs/**/*"
- **SpeculativeEnabled** (bool): Whether pull requests start a plan
- **ExecutionMode** (string): Where Terraform runs: 'remote' or 'agent'. With 'inherit' the Stack uses the mode and the agent pool of its project
- **AgentPoolId** (string): The ID of the agent pool, for the execution mode 'agent'
- **DebuggingMode** (bool): Whether plans and applies write debug logs

**Examples:**

```powershell
Update-TfcStack -StackId "stack-123" -Description "Updated production stack"
```

```powershell
Update-TfcStack -StackId "stack-123" -ExecutionMode inherit -WorkingDirectory "stacks/network"
```

```powershell
Update-TfcStack -StackId "stack-123" -VcsRepo @{ identifier = "my-org/network"; "oauth-token-id" = "ot-123"; branch = "main" }
Invoke-TfcStackFetchLatestVCS -StackId "stack-123"

Connects a repository and fetches the configuration from it
```

---

## Update-TfcTeam

**Synopsis:** Updates an existing team

**Description:** Updates properties of an existing team

**Parameters:**

- **TeamId** (string): The team ID
- **Name** (string): New name for the team (optional)
- **Visibility** (string): New visibility setting (optional): 'secret', 'organization'
- **OrganizationAccess** (hashtable): Updated organization-level permissions (optional)
- **SsoTeamId** (string): The ID of the group in your identity provider that belongs to the team. With single sign-on, HCP Terraform adds the people of this group to the team. An empty text removes the ID
- **AllowMemberTokenManagement** (bool): Whether the members of the team can manage its tokens
- **AllowTeamTokenManagement** (bool): Whether the team can have team tokens

**Examples:**

```powershell
Update-TfcTeam -TeamId "team-abc123" -Name "new-name"
```

```powershell
Update-TfcTeam -TeamId "team-abc123" -AllowMemberTokenManagement $false
```

```powershell
Update-TfcTeam -TeamId "team-abc123" -OrganizationAccess @{ "manage-policies" = $true }
```

---

## Update-TfcToolVersion

**Synopsis:** Updates a tool version of Terraform Enterprise

**Description:** Changes a version of Terraform, OPA, Sentinel or the Terraform policy plugin, for example to disable it. What is not given stays
as it is. Only for site administrators of Terraform Enterprise.

**Parameters:**

- **Tool** (string): The tool: terraform, opa, sentinel, or tfpolicy for the Terraform policy plugin
- **ToolVersionId** (string): The ID of the version (format: tool-xxxxx)
- **Version** (string): The new version number
- **Archs** (hashtable[]): A hashtable for each build, with url (the download address), sha (the SHA-256 checksum), os and arch. Without os and arch it is linux and amd64. These take the place of all builds so far, so name the ones to keep too
- **Official** (bool): Whether this is an official release. An official version cannot be removed
- **Enabled** (bool): Whether workspaces and policy sets may use the version
- **Beta** (bool): Whether this is a beta version
- **Deprecated** (bool): Whether the version is deprecated
- **DeprecatedReason** (string): Why the version is deprecated

**Examples:**

```powershell
Update-TfcToolVersion -Tool terraform -ToolVersionId "tool-123" -Enabled $false
```

```powershell
Update-TfcToolVersion -Tool opa -ToolVersionId "tool-123" -Deprecated $true -DeprecatedReason "Use 1.0.0 or newer"
```

---

## Update-TfcVariableSet

**Synopsis:** Updates an existing variable set

**Description:** Updates properties of an existing variable set

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **Name** (string): New name for the variable set (optional)
- **Description** (string): New description for the variable set (optional)
- **Global** (bool): Whether this variable set should be applied to all workspaces (optional)
- **Priority** (bool): Whether variable set variables override workspace variables (optional)

**Examples:**

```powershell
Update-TfcVariableSet -VariableSetId "varset-abc123" -Name "new-name"
```

```powershell
Update-TfcVariableSet -VariableSetId "varset-abc123" -Global:$false
```

---

## Update-TfcVariableSetVariable

**Synopsis:** Updates a variable in a variable set

**Description:** Updates an existing variable within a variable set

**Parameters:**

- **VariableSetId** (string): The variable set ID
- **VariableId** (string): The variable ID to update
- **Key** (string): The new variable name/key
- **Value** (string): The new variable value
- **Description** (string): The new description
- **Category** (string): The variable category ('terraform' or 'env')
- **Sensitive** (bool): Whether the variable is sensitive
- **HCL** (bool): Whether the variable should be parsed as HCL

**Examples:**

```powershell
Update-TfcVariableSetVariable -VariableSetId "varset-abc123" -VariableId "var-xyz789" -Value "new-value"
```

---

## Update-TfcWorkspace

**Synopsis:** Updates a workspace

**Description:** Updates an existing workspace in HCP Terraform

**Parameters:**

- **Organization** (string): The organization name
- **Name** (string): The workspace name
- **NewName** (string): New name for the workspace (optional)
- **TerraformVersion** (string): The Terraform version to use
- **WorkingDirectory** (string): The working directory for Terraform operations
- **Description** (string): Description for the workspace
- **AutoApply** (bool): Whether to automatically apply successful plans
- **VcsRepo** (hashtable): VCS repository configuration (hashtable with identifier, branch, etc.). What it leaves out stays as it is. Use Remove-TfcWorkspaceVCS to disconnect the repository
- **ProjectId** (string): The ID of the project to move the workspace to
- **ExecutionMode** (string): Where Terraform runs: 'remote', 'local' or 'agent'. With 'inherit' the workspace uses the mode and the agent pool of its project again
- **AgentPoolId** (string): The ID of the agent pool, for the execution mode 'agent'
- **AutoApplyRunTrigger** (bool): Whether to automatically apply the runs that a run trigger starts
- **QueueAllRuns** (bool): Whether a change in the repository starts a run before the first run was started by hand
- **SpeculativeEnabled** (bool): Whether pull requests start a plan
- **FileTriggersEnabled** (bool): Whether only changes of certain files start a run. With $false every push starts one
- **TriggerPatterns** (string[]): The files whose changes start a run, as glob patterns such as "modules/**/*.tf". An empty list removes all patterns
- **GlobalRemoteState** (bool): Whether all workspaces of the organization can read the state of this one
- **AllowDestroyPlan** (bool): Whether destroy plans are allowed
- **AssessmentsEnabled** (bool): Whether health assessments, such as drift detection, run. HCP Terraform ignores this without an error when the plan of the organization does not have them
- **AutoDestroyAt** (Nullable[datetime]): When to destroy the resources of the workspace. With $null the workspace uses the setting of its project again. HCP Terraform ignores this without an error when the plan of the organization does not have it
- **AutoDestroyActivityDuration** (string): Destroy the resources after this time without activity, in days or hours, such as "14d" or "24h". With an empty text the workspace uses the setting of its project again. HCP Terraform ignores this without an error when the plan of the organization does not have it
- **TriggerPrefixes** (string[]): Folders of the repository, next to the working directory, whose changes start a run. Use -TriggerPatterns or this
- **ProjectRemoteState** (bool): Whether all workspaces of the project can read the state (Terraform Enterprise only). Do not use it together with -GlobalRemoteState

**Examples:**

```powershell
Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -TerraformVersion "1.5.0"
```

```powershell
Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -ProjectId "prj-123" -ExecutionMode inherit

Moves the workspace to another project and uses the execution mode of that project
```

```powershell
Update-TfcWorkspace -Organization "my-org" -Name "my-workspace" -VcsRepo @{ branch = "main" } -TriggerPatterns "modules/**/*.tf"
```

---

## Update-TfcWorkspaceRunTask

**Synopsis:** Updates a workspace run task

**Description:** Updates the enforcement level or stage of a workspace run task

**Parameters:**

- **WorkspaceId** (string): The ID of the workspace that the task is attached to
- **WorkspaceTaskId** (string): The workspace task ID
- **EnforcementLevel** (string): New enforcement level: 'advisory' or 'mandatory'
- **Stage** (string): New stage: 'pre_plan', 'post_plan', 'pre_apply', or 'post_apply'
- **Stages** (string[]): When to run the task, in place of -Stage, if it runs more than once

**Examples:**

```powershell
Update-TfcWorkspaceRunTask -WorkspaceId "ws-123" -WorkspaceTaskId "wstask-abc123" -EnforcementLevel "advisory"
```

---

## Update-TfcWorkspaceTeamAccess

**Synopsis:** Updates team access to a workspace

**Description:** Updates permissions for a team's access to a workspace

**Parameters:**

- **TeamWorkspaceId** (string): The team workspace relationship ID
- **Access** (string): New access level
- **Runs** (string): Custom permission for runs
- **Variables** (string): Custom permission for variables
- **StateVersions** (string): Custom permission for state
- **SentinelMocks** (string): Custom permission for sentinel mocks
- **WorkspaceLocking** (bool): Custom permission for locking
- **RunTasks** (bool): Custom permission for run tasks

**Examples:**

```powershell
Update-TfcWorkspaceTeamAccess -TeamWorkspaceId "tws-abc123" -Access "plan"
```

---

## Update-TfcWorkspaceVariable

**Synopsis:** Updates a variable in a workspace

**Description:** Updates an existing variable in an HCP Terraform workspace, which is found by its key or its ID. What is not given stays as it is

**Parameters:**

- **WorkspaceId** (string): The workspace ID
- **VariableId** (string): The ID of the variable to update
- **Key** (string): The key of the variable to update, which is case-sensitive. With VariableId the new key
- **Value** (string): The new variable value
- **Category** (string): The variable category (terraform or env). If the workspace has a Terraform and an environment variable with this key, it chooses the one to update, otherwise it is the new category
- **HCL** (switch): Whether the variable should be parsed as HCL. -HCL:$false turns it off
- **Sensitive** (switch): Whether the variable is sensitive. HCP Terraform does not let you change this back
- **Description** (string): The new description. An empty text removes it

**Examples:**

```powershell
Update-TfcWorkspaceVariable -WorkspaceId "ws-123" -Key "region" -Value "us-west-2"
```

```powershell
Update-TfcWorkspaceVariable -WorkspaceId "ws-123" -VariableId "var-123" -Key "aws_region"

Renames a variable
```

---
