# What -Verbose and -Debug show. PowerShell's own web commands write the address and the headers of a request, so the real
# commands run here. Nothing listens at the address, and the text appears before the connection fails.

BeforeDiscovery {
    $calls = @(
        @{ name = 'Invoke-TfcConfigurationUpload'; arguments = @{ UploadUrl = 'signed'; TarballPath = 'file' } }
        @{ name = 'Invoke-TfcPolicySetVersionUpload'; arguments = @{ UploadUrl = 'signed'; TarballPath = 'file' } }
        @{ name = 'Invoke-TfcRegistryComponentVersionUpload'; arguments = @{ UploadUrl = 'signed'; TarballPath = 'file' } }
        @{ name = 'Invoke-TfcRegistryModuleTestConfigUpload'; arguments = @{ UploadUrl = 'signed'; TarballPath = 'file' } }
        @{ name = 'Invoke-TfcRegistryModuleVersionUpload'; arguments = @{ UploadUrl = 'signed'; TarballPath = 'file' } }
        @{ name = 'Invoke-TfcRegistryProviderPlatformUpload'; arguments = @{ UploadUrl = 'signed'; FilePath = 'file' } }
        @{ name = 'Invoke-TfcRegistryProviderVersionUpload'; arguments = @{ UploadUrl = 'signed'; FilePath = 'file' } }
        @{ name = 'Invoke-TfcStackConfigurationUpload'; arguments = @{ UploadUrl = 'signed'; TarballPath = 'file' } }
        @{ name = 'Get-TfcPlanLog'; arguments = @{ PlanId = 'plan-1' } }
        @{ name = 'Get-TfcApplyLog'; arguments = @{ ApplyId = 'apply-1' } }
        @{ name = 'Get-TfcStateFile'; arguments = @{ StateVersionId = 'sv-1' } }
        @{ name = 'Get-TfcStateFile'; arguments = @{ StateVersionId = 'sv-1'; OutputPath = 'file' } }
        @{ name = 'Get-TfcCurrentStateVersion'; arguments = @{ WorkspaceId = 'ws-1'; OutputPath = 'file' } }
    )
}

BeforeAll {
    $saved = @{}
    foreach ($name in 'TFE_TOKEN', 'TFE_ADDRESS', 'TFE_HOSTNAME', 'TFE_SYSTEM_ADDRESS', 'TFE_SYSTEM_TOKEN', 'TFE_SCIM_TOKEN') { $saved[$name] = [Environment]::GetEnvironmentVariable($name) }
    $env:TFE_TOKEN = 'secret-token'
    $env:TFE_ADDRESS = 'http://127.0.0.1:1'
    $env:TFE_HOSTNAME = $null
    $env:TFE_SYSTEM_ADDRESS = 'http://127.0.0.1:1'
    $env:TFE_SYSTEM_TOKEN = 'secret-token'
    $env:TFE_SCIM_TOKEN = 'secret-token'
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force

    $signed = 'http://127.0.0.1:1/signed-address'
    $file = Join-Path $TestDrive 'file'
    Set-Content $file 'x'

    # Everything that a call writes, in all streams, and its errors.
    function Get-Text([string]$Name, [hashtable]$Arguments) {
        $text = & { try { & $Name @Arguments -Verbose -Debug } catch { "$_" } } *>&1 | Out-String -Width 4096
        $text | Should -Match 'refused|127\.0\.0\.1:1' -Because 'the request has to be sent'
        $text
    }
}

AfterAll {
    foreach ($name in $saved.Keys) { [Environment]::SetEnvironmentVariable($name, $saved[$name]) }
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Secrets' {
    It '<name> with <arguments.Count> value(s) does not show the signed address or the token' -ForEach $calls {
        Mock -ModuleName TerraformCloud Invoke-TfcApi { @{ data = @{ attributes = @{ 'log-read-url' = $signed; 'hosted-state-download-url' = $signed } } } }
        $values = @{}
        foreach ($key in $arguments.Keys) { $values[$key] = switch ($arguments[$key]) { 'signed' { $signed } 'file' { $file } default { $_ } } }
        if ($name -like 'Invoke-*') { $values.Confirm = $false }

        $text = Get-Text $name $values

        $text | Should -Not -Match 'signed-address|secret-token'
    }

    It '<name> does not show the token' -ForEach @(
        @{ name = 'Get-TfcAccount'; arguments = @{} }
        @{ name = 'Get-TfcTeam'; arguments = @{ Organization = 'my-org'; AllPages = $true } }
        @{ name = 'Get-TfcCurrentUser'; arguments = @{ UserToken = 'secret-token' } }
        @{ name = 'Save-TfcPlanExport'; arguments = @{ PlanExportId = 'pe-1'; OutputPath = 'x' } }
        @{ name = 'Get-TfcSystemNode'; arguments = @{} }
        @{ name = 'Get-TfcSCIMUser'; arguments = @{} }
        @{ name = 'Get-TfcSCIMGroup'; arguments = @{ AllPages = $true } }
        @{ name = 'Update-TfcAdminSMTPSettings'; arguments = @{ Password = [System.Net.NetworkCredential]::new('', 'secret-token').SecurePassword; Confirm = $false } }
    ) {
        Get-Text $name $arguments | Should -Not -Match 'secret-token'
    }
}
