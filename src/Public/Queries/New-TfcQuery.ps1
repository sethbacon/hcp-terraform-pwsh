<#
.SYNOPSIS
    Creates a new query run
.DESCRIPTION
    Creates an asynchronous query run against a workspace to retrieve information about
    workspace resources and configurations. Queries do not change infrastructure.
.PARAMETER WorkspaceId
    The workspace ID
.PARAMETER ConfigurationVersionId
    Optional configuration version to query against (defaults to the latest)
.PARAMETER Variables
    Values for input variables, such as @{ region = "us-east-1"; size = 3 }
.PARAMETER GenerateConfigOut
    Whether the query also writes configuration for the resources that it finds (default: true)
.PARAMETER PolicyEvaluationOptIn
    Whether the policies of the workspace check the query (default: true)
.PARAMETER PolicyPaths
    Folders of the configuration with policies that check the query too
.EXAMPLE
    New-TfcQuery -WorkspaceId "ws-abc123"
.EXAMPLE
    New-TfcQuery -WorkspaceId "ws-abc123" -Variables @{ region = "us-east-1" } -GenerateConfigOut $false
.OUTPUTS
    PSCustomObject representing the created query run
#>
function New-TfcQuery {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$WorkspaceId,

        [Parameter(Mandatory = $false)]
        [string]$ConfigurationVersionId,

        [Parameter(Mandatory = $false)]
        [hashtable]$Variables,

        [Parameter(Mandatory = $false)]
        [bool]$GenerateConfigOut,

        [Parameter(Mandatory = $false)]
        [bool]$PolicyEvaluationOptIn,

        [Parameter(Mandatory = $false)]
        [string[]]$PolicyPaths
    )

    if (-not (Test-WorkspaceIdFormat -WorkspaceId $WorkspaceId)) {
        throw "Invalid workspace ID format. Expected format: ws-xxxxxxxxxx"
    }

    $relationships = @{
        workspace = @{
            data = @{ type = 'workspaces'; id = $WorkspaceId }
        }
    }
    if ($ConfigurationVersionId) {
        $relationships['configuration-version'] = @{
            data = @{ type = 'configuration-versions'; id = $ConfigurationVersionId }
        }
    }

    $attributes = @{ source = 'tfe-api' }
    if ($PSBoundParameters.ContainsKey('GenerateConfigOut')) { $attributes['generate-config-out'] = $GenerateConfigOut }
    if ($PSBoundParameters.ContainsKey('PolicyEvaluationOptIn')) { $attributes['policy-evaluation-opt-in'] = $PolicyEvaluationOptIn }
    if ($PolicyPaths) { $attributes['policy-paths'] = $PolicyPaths }
    if ($Variables) {
        $attributes['variables'] = @(
            foreach ($name in $Variables.Keys | Sort-Object) { @{ key = $name; value = ConvertTo-HclValue $Variables[$name] } }
        )
    }

    $body = @{
        data = @{
            type = 'queries'
            attributes = $attributes
            relationships = $relationships
        }
    } | ConvertTo-Json -Depth 10

    Write-Verbose "Creating query for workspace: $WorkspaceId"
    if ($PSCmdlet.ShouldProcess("Workspace: $WorkspaceId", "Create query")) {
        return Invoke-TfcApi -Uri "/queries" -Method POST -Body $body
    }
}
