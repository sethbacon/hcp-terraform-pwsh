<#
.SYNOPSIS
    Updates an existing organization
.DESCRIPTION
    Updates properties of an existing organization
.PARAMETER Organization
    The organization name
.PARAMETER Email
    New admin email address (optional)
.PARAMETER SessionTimeout
    New session timeout in minutes (optional)
.PARAMETER SessionRemember
    New session remember duration in minutes (optional)
.PARAMETER CollaboratorAuthPolicy
    New authentication policy (optional)
.PARAMETER NewName
    A new name for the organization. Its address changes with it
.PARAMETER DefaultExecutionMode
    Where runs of the workspaces take place by default: remote, local or agent
.PARAMETER DefaultAgentPoolId
    The ID of the agent pool for the default execution mode agent
.PARAMETER AssessmentsEnforced
    Whether all workspaces have health assessments, whatever their own setting says
.PARAMETER CostEstimationEnabled
    Whether the plans show estimated costs
.PARAMETER AllowForceDeleteWorkspaces
    Whether administrators of a workspace can delete it while it still manages resources
.PARAMETER AggregatedCommitStatusEnabled
    Whether a commit gets one status for all its workspaces
.PARAMETER SendPassingStatuses
    Whether a commit gets a status from the workspaces whose files it does not change too. Only without -AggregatedCommitStatusEnabled
.PARAMETER SpeculativePlanManagementEnabled
    Whether a new commit cancels the plans of the commits before it in the same pull request
.PARAMETER OwnersTeamSamlRoleId
    The name of the team in your SAML provider whose members are owners
.PARAMETER EnforceHyok
    Whether new workspaces encrypt their data with your own key
.PARAMETER UserTokensEnabled
    Whether user tokens have access to the organization. Without it, only team and organization tokens work
.PARAMETER StacksDefaultExecutionMode
    Where runs of the Stacks take place by default: remote or agent
.PARAMETER StacksDefaultAgentPoolId
    The ID of the agent pool for the default execution mode agent of the Stacks
.PARAMETER RecoverableItemsEnabled
    Whether deleted workspaces and Stacks are kept for a while, so that they can be restored (beta)
.EXAMPLE
    Update-TfcOrganization -Organization "my-org" -Email "newemail@example.com"
.EXAMPLE
    Update-TfcOrganization -Organization "my-org" -DefaultExecutionMode "agent" -DefaultAgentPoolId "apool-abc123"
.OUTPUTS
    PSCustomObject representing the updated organization
#>
function Update-TfcOrganization {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Organization,

        [Parameter()]
        [string]$Email,

        [Parameter()]
        [int]$SessionTimeout,

        [Parameter()]
        [int]$SessionRemember,

        [Parameter()]
        [ValidateSet('password', 'two_factor_mandatory')]
        [string]$CollaboratorAuthPolicy,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$NewName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'local', 'agent')]
        [string]$DefaultExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$DefaultAgentPoolId,

        [Parameter(Mandatory = $false)]
        [bool]$AssessmentsEnforced,

        [Parameter(Mandatory = $false)]
        [bool]$CostEstimationEnabled,

        [Parameter(Mandatory = $false)]
        [bool]$AllowForceDeleteWorkspaces,

        [Parameter(Mandatory = $false)]
        [bool]$AggregatedCommitStatusEnabled,

        [Parameter(Mandatory = $false)]
        [bool]$SendPassingStatuses,

        [Parameter(Mandatory = $false)]
        [bool]$SpeculativePlanManagementEnabled,

        [Parameter(Mandatory = $false)]
        [string]$OwnersTeamSamlRoleId,

        [Parameter(Mandatory = $false)]
        [bool]$EnforceHyok,

        [Parameter(Mandatory = $false)]
        [bool]$UserTokensEnabled,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'agent')]
        [string]$StacksDefaultExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$StacksDefaultAgentPoolId,

        [Parameter(Mandatory = $false)]
        [bool]$RecoverableItemsEnabled
    )

    $attributes = ConvertTo-OrganizationAttribute -Parameters $PSBoundParameters

    if ($attributes.Count -eq 0) {
        Write-Error "At least one attribute must be specified for update"
        return
    }

    $body = @{
        data = @{
            type = "organizations"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Organization", "Update organization settings")) {
        Write-Verbose "Updating organization: $Organization"
        return Invoke-TfcApi -Uri "/organizations/$Organization" -Method PATCH -Body $body
    }
}
