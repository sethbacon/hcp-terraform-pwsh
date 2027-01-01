<#
.SYNOPSIS
    Creates a new run
.DESCRIPTION
    Creates a new run in a Terraform Cloud workspace
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER Message
    Optional message for the run
.PARAMETER IsDestroy
    Whether this is a destroy run
.PARAMETER AutoApply
    Whether to auto-apply this run. Without it the run waits for a confirmation, also in a workspace that applies runs by itself
.PARAMETER ConfigurationVersionId
    Optional configuration version ID
.PARAMETER TargetAddrs
    Optional resource addresses to limit the run to
.PARAMETER ReplaceAddrs
    Optional resource addresses to replace, even when they have no changes
.PARAMETER Variables
    Values of Terraform variables for this run only, as a hashtable with the names of the variables. Texts, numbers, booleans,
    lists and hashtables are converted to HCL
.PARAMETER PlanOnly
    Only plan: the run cannot be applied
.PARAMETER TerraformVersion
    The Terraform version for this run, such as 1.14.0. Only together with -PlanOnly
.PARAMETER RefreshOnly
    Only update the state, without changing any resource. Not together with -IsDestroy
.PARAMETER NoRefresh
    Do not refresh the state before the plan
.PARAMETER SavePlan
    Save the plan: the run only becomes the current run of the workspace when it is confirmed
.PARAMETER AllowEmptyApply
    Allow applying a plan without changes, for example to upgrade the state to a new Terraform version
.PARAMETER AllowConfigGeneration
    Let Terraform write the configuration of resources that import blocks name and that have none
.PARAMETER DebuggingMode
    Write detailed logs, as TF_LOG=TRACE does
.PARAMETER ActionAddress
    The address of a Terraform action to run on its own, such as action.aws_lambda_invoke.example. Get-TfcTerraformAction lists the
    addresses. Not together with -TargetAddrs or -IsDestroy
.EXAMPLE
    New-TfcRun -WorkspaceId "ws-123" -Message "Deploy new infrastructure"
.EXAMPLE
    New-TfcRun -WorkspaceId "ws-123" -IsDestroy -Message "Destroy test environment"
.EXAMPLE
    New-TfcRun -WorkspaceId "ws-123" -PlanOnly -TerraformVersion "1.14.0" -Message "Try the new Terraform version"
.EXAMPLE
    New-TfcRun -WorkspaceId "ws-123" -Variables @{ region = "us-east-2"; replicas = 3; zones = "a", "b" }
.EXAMPLE
    New-TfcRun -WorkspaceId "ws-123" -ActionAddress "action.aws_lambda_invoke.example"
.OUTPUTS
    PSCustomObject representing the created run
#>
function New-TfcRun {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [string]$Message,

        [Parameter(Mandatory = $false)]
        [switch]$IsDestroy,

        [Parameter(Mandatory = $false)]
        [switch]$AutoApply,

        [Parameter(Mandatory = $false)]
        [string]$ConfigurationVersionId,

        [Parameter(Mandatory = $false)]
        [string[]]$TargetAddrs,

        [Parameter(Mandatory = $false)]
        [string[]]$ReplaceAddrs,

        [Parameter(Mandatory = $false)]
        [hashtable]$Variables,

        [Parameter(Mandatory = $false)]
        [switch]$PlanOnly,

        [Parameter(Mandatory = $false)]
        [string]$TerraformVersion,

        [Parameter(Mandatory = $false)]
        [switch]$RefreshOnly,

        [Parameter(Mandatory = $false)]
        [switch]$NoRefresh,

        [Parameter(Mandatory = $false)]
        [switch]$SavePlan,

        [Parameter(Mandatory = $false)]
        [switch]$AllowEmptyApply,

        [Parameter(Mandatory = $false)]
        [switch]$AllowConfigGeneration,

        [Parameter(Mandatory = $false)]
        [switch]$DebuggingMode,

        [Parameter(Mandatory = $false)]
        [string]$ActionAddress
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    $attributes = @{
        'is-destroy' = $IsDestroy.IsPresent
        'auto-apply' = $AutoApply.IsPresent
    }

    if ($Message) {
        $attributes['message'] = $Message
    }

    if ($TargetAddrs) {
        $attributes['target-addrs'] = $TargetAddrs
    }

    if ($ReplaceAddrs) { $attributes['replace-addrs'] = $ReplaceAddrs }
    if ($PlanOnly) { $attributes['plan-only'] = $true }
    if ($TerraformVersion) { $attributes['terraform-version'] = $TerraformVersion }
    if ($RefreshOnly) { $attributes['refresh-only'] = $true }
    if ($NoRefresh) { $attributes['refresh'] = $false }
    if ($SavePlan) { $attributes['save-plan'] = $true }
    if ($AllowEmptyApply) { $attributes['allow-empty-apply'] = $true }
    if ($AllowConfigGeneration) { $attributes['allow-config-generation'] = $true }
    if ($DebuggingMode) { $attributes['debugging-mode'] = $true }
    if ($ActionAddress) { $attributes['invoke-action-addrs'] = @($ActionAddress) }

    if ($Variables) {
        # The values must be HCL. JSON is valid HCL, except that HCL would evaluate ${...} and %{...} in a text.
        $attributes['variables'] = @(
            foreach ($name in $Variables.Keys | Sort-Object) {
                $value = ConvertTo-Json -InputObject $Variables[$name] -Depth 10 -Compress
                @{ key = $name; value = $value -replace '([$%])(?=\{)', '$1$1' }
            }
        )
    }

    $relationships = @{
        workspace = @{
            data = @{
                type = "workspaces"
                id = $WorkspaceId
            }
        }
    }

    if ($ConfigurationVersionId) {
        $relationships['configuration-version'] = @{
            data = @{
                type = "configuration-versions"
                id = $ConfigurationVersionId
            }
        }
    }

    $body = @{
        data = @{
            type = "runs"
            attributes = $attributes
            relationships = $relationships
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating run for workspace: $WorkspaceId"
    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Create run")) {
        return Invoke-TfcApi -Uri "/runs" -Method POST -Body $body
    }
}
