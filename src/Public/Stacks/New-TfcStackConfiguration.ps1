<#
.SYNOPSIS
    Creates a Stack configuration
.DESCRIPTION
    Creates a configuration of a Stack. Where its files come from depends on Source:
    - manual: you upload them with Invoke-TfcStackConfigurationUpload. This is the default.
    - fetch: HCP Terraform reads them from the repository of the Stack.
    - reuse: HCP Terraform takes those of the latest configuration, for example to correct drift or to destroy everything.
.PARAMETER StackId
    The ID of the Stack (format: st-xxxxx)
.PARAMETER Source
    Where the files come from: manual, fetch or reuse
.PARAMETER Speculative
    Only plan the configuration, so that nobody can apply it
.PARAMETER DestroyAll
    Destroy the infrastructure of all deployments of the Stack
.EXAMPLE
    $configuration = New-TfcStackConfiguration -StackId "st-123"
    $url = (Get-TfcStackConfigurationUploadUrl -StackConfigurationId $configuration.data.id).data.'source-upload-url'
    Invoke-TfcStackConfigurationUpload -UploadUrl $url -TarballPath "./stack.tar.gz"
.EXAMPLE
    New-TfcStackConfiguration -StackId "st-123" -Source "reuse" -DestroyAll
#>
function New-TfcStackConfiguration {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$StackId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('manual', 'fetch', 'reuse')]
        [string]$Source = 'manual',

        [Parameter(Mandatory = $false)]
        [switch]$Speculative,

        [Parameter(Mandatory = $false)]
        [switch]$DestroyAll
    )

    $body = @{
        data = @{
            type = 'stack-configurations'
            attributes = @{ speculative = [bool]$Speculative; 'destroy-all' = [bool]$DestroyAll }
        }
    } | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Stack: $StackId", "Create Stack configuration ($Source$(if ($DestroyAll) { ', destroys all deployments' }))")) {
        return Invoke-TfcApi -Uri "/stacks/$StackId/stack-configurations?source=$Source" -Method POST -Body $body
    }
}
