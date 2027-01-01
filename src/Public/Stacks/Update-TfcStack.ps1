<#
.SYNOPSIS
    Update an existing stack
.DESCRIPTION
    Updates the settings of an existing stack. What is not given stays as it is
.PARAMETER StackId
    The ID of the stack
.PARAMETER Name
    New name for the stack
.PARAMETER Description
    New description for the stack. An empty text removes it
.PARAMETER ProjectId
    The project to move the stack to
.PARAMETER VcsRepo
    The connection to a repository, a hashtable with identifier, oauth-token-id or github-app-installation-id, branch, tags-regex and
    trigger-disabled. HCP Terraform sets trigger-disabled to $false whenever it is not given. $null disconnects the repository.
    Connecting one fetches nothing: call Invoke-TfcStackFetchLatestVCS for that
.PARAMETER WorkingDirectory
    The folder of the repository that has the Stack configuration. An empty text means the root of the repository
.PARAMETER TriggerPatterns
    The files whose changes start a new configuration, as glob patterns such as "envs/**/*"
.PARAMETER SpeculativeEnabled
    Whether pull requests start a plan
.PARAMETER ExecutionMode
    Where Terraform runs: 'remote' or 'agent'. With 'inherit' the Stack uses the mode and the agent pool of its project
.PARAMETER AgentPoolId
    The ID of the agent pool, for the execution mode 'agent'
.PARAMETER DebuggingMode
    Whether plans and applies write debug logs
.EXAMPLE
    Update-TfcStack -StackId "stack-123" -Description "Updated production stack"
.EXAMPLE
    Update-TfcStack -StackId "stack-123" -ExecutionMode inherit -WorkingDirectory "stacks/network"
.EXAMPLE
    Update-TfcStack -StackId "stack-123" -VcsRepo @{ identifier = "my-org/network"; "oauth-token-id" = "ot-123"; branch = "main" }
    Invoke-TfcStackFetchLatestVCS -StackId "stack-123"

    Connects a repository and fetches the configuration from it
.OUTPUTS
    PSCustomObject representing the updated stack
#>
function Update-TfcStack {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [hashtable]$VcsRepo,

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
        [ValidateNotNullOrEmpty()]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [bool]$DebuggingMode
    )

    try {
        Initialize-TfcConnection

        $data = ConvertTo-StackData -Parameters $PSBoundParameters

        if ($data.attributes.Count -eq 0 -and -not $data['relationships']) {
            throw "At least one attribute must be specified for update"
        }

        $body = @{ data = $data } | ConvertTo-Json -Depth 10

        if ($PSCmdlet.ShouldProcess("Stack: $StackId", "Update stack")) {
            Write-Verbose "Updating stack: $StackId"
            return Invoke-TfcApi -Uri "/stacks/$StackId" -Method PATCH -Body $body
        }
    }
    catch {
        throw "Failed to update stack: $($_.Exception.Message)"
    }
}
