<#
.SYNOPSIS
    Changes the general settings of Terraform Enterprise
.DESCRIPTION
    Changes limits and defaults of the whole server. Settings that are not given stay as they are.
    Only for site administrators of Terraform Enterprise.
.PARAMETER RequireTwoFactorForAdmins
    Whether site administrators need two-factor authentication
.PARAMETER LimitUserOrganizationCreation
    Whether only site administrators can create organizations
.PARAMETER EnablePublicRegistration
    Whether anybody can create an account on the sign-up page
.PARAMETER ApiRateLimitingEnabled
    Whether the number of API requests is limited
.PARAMETER ApiRateLimit
    The number of API requests per second that a client can send, at least 30
.PARAMETER PlanTimeout
    The longest time for a plan, such as "2h". An organization can have its own
.PARAMETER ApplyTimeout
    The longest time for an apply, such as "24h". An organization can have its own
.PARAMETER DefaultRemoteStateAccess
    Whether the other workspaces of an organization can read the state of a new workspace
.PARAMETER SendPassingStatusesForUntriggeredSpeculativePlans
    Whether pull requests that do not change the files of a workspace get a passing status
.PARAMETER AllowSpeculativePlansOnPullRequestsFromForks
    Whether pull requests from forks start plans. Code from a fork can then read what a plan can read
.PARAMETER LimitOrganizationsPerUser
    Whether the number of organizations of a user is limited
.PARAMETER DefaultOrganizationsPerUserCeiling
    The largest number of organizations of a user
.PARAMETER LimitWorkspacesPerOrganization
    Whether the number of workspaces of an organization is limited
.PARAMETER DefaultWorkspacesPerOrganizationCeiling
    The largest number of workspaces of an organization
.PARAMETER AgentsEnabled
    Whether agents can be used
.PARAMETER AgentPollingRetryAfter
    The seconds that an agent waits before it asks for work again
.PARAMETER AutomaticAssessmentInterval
    The hours between two automatic health assessments of a workspace
.PARAMETER MaximumConcurrentAssessments
    The largest number of health assessments at the same time
.PARAMETER StacksEnabled
    Whether Stacks can be used
.EXAMPLE
    Update-TfcAdminGeneralSettings -ApiRateLimit 50 -PlanTimeout "1h"
#>
function Update-TfcAdminGeneralSettings {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $false)]
        [bool]$RequireTwoFactorForAdmins,

        [Parameter(Mandatory = $false)]
        [bool]$LimitUserOrganizationCreation,

        [Parameter(Mandatory = $false)]
        [bool]$EnablePublicRegistration,

        [Parameter(Mandatory = $false)]
        [bool]$ApiRateLimitingEnabled,

        [Parameter(Mandatory = $false)]
        [int]$ApiRateLimit,

        [Parameter(Mandatory = $false)]
        [string]$PlanTimeout,

        [Parameter(Mandatory = $false)]
        [string]$ApplyTimeout,

        [Parameter(Mandatory = $false)]
        [bool]$DefaultRemoteStateAccess,

        [Parameter(Mandatory = $false)]
        [bool]$SendPassingStatusesForUntriggeredSpeculativePlans,

        [Parameter(Mandatory = $false)]
        [bool]$AllowSpeculativePlansOnPullRequestsFromForks,

        [Parameter(Mandatory = $false)]
        [bool]$LimitOrganizationsPerUser,

        [Parameter(Mandatory = $false)]
        [int]$DefaultOrganizationsPerUserCeiling,

        [Parameter(Mandatory = $false)]
        [bool]$LimitWorkspacesPerOrganization,

        [Parameter(Mandatory = $false)]
        [int]$DefaultWorkspacesPerOrganizationCeiling,

        [Parameter(Mandatory = $false)]
        [bool]$AgentsEnabled,

        [Parameter(Mandatory = $false)]
        [int]$AgentPollingRetryAfter,

        [Parameter(Mandatory = $false)]
        [int]$AutomaticAssessmentInterval,

        [Parameter(Mandatory = $false)]
        [int]$MaximumConcurrentAssessments,

        [Parameter(Mandatory = $false)]
        [bool]$StacksEnabled
    )

    $body = ConvertTo-AdminSettingBody -Parameters $PSBoundParameters -Type 'general-settings'

    if ($PSCmdlet.ShouldProcess('Terraform Enterprise', 'Change the general settings')) {
        return Invoke-TfcApi -Uri '/admin/general-settings' -Method PATCH -Body $body
    }
}
