<#
.SYNOPSIS
    Create a new stack
.DESCRIPTION
    Creates a Terraform Stack, which can deploy the same configuration several times, for example for each region
.PARAMETER OrganizationName
    The name of the organization
.PARAMETER Name
    The name of the stack
.PARAMETER Description
    Optional description of the stack
.PARAMETER VcsRepoIdentifier
    VCS repository identifier (e.g., "org/repo"). Invoke-TfcStackFetchLatestVCS fetches the first configuration from it
.PARAMETER OAuthTokenId
    OAuth token ID for VCS integration
.PARAMETER ProjectId
    The project to create the stack in (default: the default project of the organization)
.PARAMETER WorkingDirectory
    The folder of the repository that has the Stack configuration
.PARAMETER TriggerPatterns
    The files whose changes start a new configuration, as glob patterns such as "envs/**/*"
.PARAMETER SpeculativeEnabled
    Whether pull requests start a plan (default: $false)
.PARAMETER ExecutionMode
    Where Terraform runs: 'remote' or 'agent'. With 'inherit' the Stack uses the mode and the agent pool of its project
.PARAMETER AgentPoolId
    The ID of the agent pool, for the execution mode 'agent'
.PARAMETER DebuggingMode
    Whether plans and applies write debug logs
.PARAMETER VcsRepo
    Version control repository as a hashtable with the keys of the API, for example for a GitHub App:
    @{ identifier = "my-org/my-repo"; "github-app-installation-id" = "ghain-123" }
.EXAMPLE
    New-TfcStack -OrganizationName "my-org" -Name "production-stack" -Description "Production infrastructure"
.EXAMPLE
    New-TfcStack -OrganizationName "my-org" -Name "network" -ExecutionMode agent -AgentPoolId "apool-123"

    Runs Terraform on your own agents
.OUTPUTS
    PSCustomObject representing the created stack
#>
function New-TfcStack {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [string]$VcsRepoIdentifier,

        [Parameter(Mandatory = $false)]
        [string]$OAuthTokenId,

        [Parameter(Mandatory = $false)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [string]$WorkingDirectory,

        [Parameter(Mandatory = $false)]
        [string[]]$TriggerPatterns,

        [Parameter(Mandatory = $false)]
        [bool]$SpeculativeEnabled,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'agent', 'inherit')]
        [string]$ExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [bool]$DebuggingMode,

        [Parameter(Mandatory = $false)]
        [hashtable]$VcsRepo
    )

    try {
        Initialize-TfcConnection

        $data = ConvertTo-StackData -Parameters $PSBoundParameters

        if ([bool]$VcsRepoIdentifier -ne [bool]$OAuthTokenId) {
            throw "VcsRepoIdentifier and OAuthTokenId belong together. For a GitHub App, use VcsRepo"
        }
        if ($VcsRepoIdentifier -and $OAuthTokenId) {
            $data.attributes['vcs-repo'] = @{
                identifier = $VcsRepoIdentifier
                'oauth-token-id' = $OAuthTokenId
            }
        }

        if (-not $ProjectId) {
            $organization = Invoke-TfcApi -Uri "/organizations/$OrganizationName"
            if (-not $data['relationships']) { $data['relationships'] = @{} }
            $data.relationships['project'] = @{ data = @{ type = 'projects'; id = $organization.data.relationships.'default-project'.data.id } }
        }

        $body = @{ data = $data } | ConvertTo-Json -Depth 10

        if ($PSCmdlet.ShouldProcess("Organization: $OrganizationName", "Create stack: $Name")) {
            Write-Verbose "Creating stack: $Name in organization: $OrganizationName"
            return Invoke-TfcApi -Uri "/stacks" -Method POST -Body $body
        }
    }
    catch {
        throw "Failed to create stack: $($_.Exception.Message)"
    }
}
