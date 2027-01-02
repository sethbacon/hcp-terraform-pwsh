<#
.SYNOPSIS
    Changes a HYOK configuration
.DESCRIPTION
    Changes the settings of a Hold Your Own Key (HYOK) configuration. Settings that are not given stay as they are.
.PARAMETER ConfigurationId
    The ID of the HYOK configuration (format: hyokc-xxxxx)
.PARAMETER Name
    The new name
.PARAMETER KekId
    The name or ID of the key encryption key in the key management service
.PARAMETER KmsOptions
    Additional options of some key management services, for example key-region for AWS
.PARAMETER Primary
    Whether new data is encrypted with this configuration
.PARAMETER AgentPoolId
    The ID of the agent pool that reaches the key management service
.EXAMPLE
    Update-TfcHYOKConfiguration -ConfigurationId "hyokc-123" -Name "prod-key" -Primary $true
#>
function Update-TfcHYOKConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ConfigurationId,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$KekId,

        [Parameter(Mandatory = $false)]
        [hashtable]$KmsOptions,

        [Parameter(Mandatory = $false)]
        [bool]$Primary,

        [Parameter(Mandatory = $false)]
        [string]$AgentPoolId
    )

    $attributes = @{}
    if ($PSBoundParameters.ContainsKey('Name')) { $attributes['name'] = $Name }
    if ($PSBoundParameters.ContainsKey('KekId')) { $attributes['kek-id'] = $KekId }
    if ($KmsOptions) { $attributes['kms-options'] = $KmsOptions }
    if ($PSBoundParameters.ContainsKey('Primary')) { $attributes['primary'] = $Primary }
    $data = @{ type = 'hyok-configurations'; attributes = $attributes }
    if ($PSBoundParameters.ContainsKey('AgentPoolId')) { $data['relationships'] = @{ 'agent-pool' = @{ data = @{ type = 'agent-pools'; id = $AgentPoolId } } } }
    if ($attributes.Count -eq 0 -and -not $data['relationships']) { throw 'At least one setting must be specified for the update' }
    $body = @{ data = $data } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("HYOK configuration: $ConfigurationId", "Update")) {
        return Invoke-TfcApi -Uri "/hyok-configurations/$ConfigurationId" -Method PATCH -Body $body
    }
}
