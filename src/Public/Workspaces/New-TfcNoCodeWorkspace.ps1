<#
.SYNOPSIS
    Creates a workspace from a no-code module
.DESCRIPTION
    Creates a new workspace using a no-code module for self-service provisioning.
    Optionally allows setting variable values for the workspace.
.PARAMETER NoCodeModuleId
    The ID of the no-code module (format: nocode-xxxxx)
.PARAMETER Name
    The name for the new workspace
.PARAMETER Variables
    Values for the Terraform variables of the module, as a hashtable with the names of the variables. Numbers, booleans, lists
    and hashtables are converted to HCL
.PARAMETER SensitiveVariables
    The same for values that nobody can read in HCP Terraform afterwards, such as passwords
.PARAMETER ProjectId
    The ID of the project for the workspace. Without it, the workspace is created in the default project of the organization
.PARAMETER Description
    Optional description for the workspace
.PARAMETER AutoApply
    Whether to automatically apply successful plans
.PARAMETER ExecutionMode
    Where Terraform runs: 'remote' or 'agent'
.PARAMETER AgentPoolId
    The ID of the agent pool, for the execution mode 'agent'
.PARAMETER TerraformVersion
    The Terraform version to use. Without it, the workspace uses the latest version
.PARAMETER Message
    The message of the first run
.PARAMETER SourceName
    The name of the program that creates the workspace, which HCP Terraform shows with it
.PARAMETER SourceUrl
    The address of the program that creates the workspace
.EXAMPLE
    New-TfcNoCodeWorkspace -NoCodeModuleId "nocode-abc123" -Name "my-s3-bucket"
.EXAMPLE
    New-TfcNoCodeWorkspace -NoCodeModuleId "nocode-abc123" -Name "my-s3-bucket" -Variables @{bucket_name="my-bucket"; region="us-east-1"}
.EXAMPLE
    New-TfcNoCodeWorkspace -NoCodeModuleId "nocode-abc123" -Name "my-database" -ProjectId "prj-123" -Variables @{ zones = "a", "b" } -SensitiveVariables @{ password = $password }
.OUTPUTS
    PSCustomObject representing the created workspace
#>
function New-TfcNoCodeWorkspace {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$NoCodeModuleId,

        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [hashtable]$Variables,

        [Parameter(Mandatory = $false)]
        [hashtable]$SensitiveVariables,

        [Parameter(Mandatory = $false)]
        [string]$ProjectId,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [switch]$AutoApply,

        [Parameter(Mandatory = $false)]
        [ValidateSet('remote', 'agent')]
        [string]$ExecutionMode,

        [Parameter(Mandatory = $false)]
        [string]$AgentPoolId,

        [Parameter(Mandatory = $false)]
        [string]$TerraformVersion,

        [Parameter(Mandatory = $false)]
        [string]$Message,

        [Parameter(Mandatory = $false)]
        [string]$SourceName,

        [Parameter(Mandatory = $false)]
        [string]$SourceUrl
    )

    $attributes = ConvertTo-WorkspaceAttribute -Parameters $PSBoundParameters
    $attributes['name'] = $Name
    if ($Description) { $attributes['description'] = $Description }
    if ($AutoApply) { $attributes['auto_apply'] = $true }
    if ($TerraformVersion) { $attributes['terraform-version'] = $TerraformVersion }
    if ($Message) { $attributes['message'] = $Message }

    $vars = foreach ($group in @{ values = $Variables; sensitive = $false }, @{ values = $SensitiveVariables; sensitive = $true }) {
        if (-not $group['values']) { continue }
        foreach ($key in $group['values'].Keys | Sort-Object) {
            $value = $group['values'][$key]
            # HCP Terraform would evaluate ${...} and %{...} in a text. The run then fails with the value in its log.
            $isHcl = $value -isnot [string] -or $value -match '[$%]\{'
            @{
                type = 'vars'
                attributes = @{
                    key       = $key
                    value     = if ($isHcl) { ConvertTo-HclValue $value } else { $value }
                    category  = 'terraform'
                    hcl       = $isHcl
                    sensitive = $group['sensitive']
                }
            }
        }
    }

    $data = @{
        type = 'workspaces'
        attributes = $attributes
    }

    if ($ProjectId -or $vars) {
        $data['relationships'] = @{}
        if ($ProjectId) { $data.relationships['project'] = @{ data = @{ type = 'projects'; id = $ProjectId } } }
        if ($vars) { $data.relationships['vars'] = @{ data = @($vars) } }
    }

    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("No-Code Module: $NoCodeModuleId", "Create workspace: $Name")) {
        Write-Verbose "Creating no-code workspace '$Name' from module: $NoCodeModuleId"
        return Invoke-TfcApi -Uri "/no-code-modules/$NoCodeModuleId/workspaces" -Method POST -Body $body
    }
}
