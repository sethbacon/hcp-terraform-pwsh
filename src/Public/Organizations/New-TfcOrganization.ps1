<#
.SYNOPSIS
    Creates a new organization
.DESCRIPTION
    Creates a new organization in Terraform Cloud
.PARAMETER Name
    The organization name
.PARAMETER Email
    Admin email address for the organization
.PARAMETER SessionTimeout
    Session timeout in minutes (optional)
.PARAMETER SessionRemember
    Session remember duration in minutes (optional)
.PARAMETER CollaboratorAuthPolicy
    Authentication policy: 'password', 'two_factor_mandatory' (optional)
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
.EXAMPLE
    New-TfcOrganization -Name "my-new-org" -Email "admin@example.com"
.OUTPUTS
    PSCustomObject representing the created organization
#>
function New-TfcOrganization {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Email,

        [Parameter()]
        [int]$SessionTimeout,

        [Parameter()]
        [int]$SessionRemember,

        [Parameter()]
        [ValidateSet('password', 'two_factor_mandatory')]
        [string]$CollaboratorAuthPolicy,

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
        [bool]$UserTokensEnabled
    )

    $attributes = ConvertTo-OrganizationAttribute -Parameters $PSBoundParameters
    $attributes['name'] = $Name

    $body = @{
        data = @{
            type = "organizations"
            attributes = $attributes
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Organization: $Name", "Create new organization")) {
        Write-Verbose "Creating organization: $Name"
        return Invoke-TfcApi -Uri "/organizations" -Method POST -Body $body
    }
}
