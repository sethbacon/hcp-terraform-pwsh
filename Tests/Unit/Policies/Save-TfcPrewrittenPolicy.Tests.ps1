BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $savedToken = $env:TFE_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'
}

AfterAll {
    $env:TFE_TOKEN = $savedToken
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Save-TfcPrewrittenPolicy' {
    It 'saves <address>' -ForEach @(
        @{ arguments = @{}; address = '/ootb-policies/ootbpol-1/download' }
        @{ arguments = @{ VersionId = 'ootbpolver-1' }; address = '/ootb-policies/ootbpol-1/download?version=ootbpolver-1' }
    ) {
        Mock Invoke-WebRequest -ModuleName TerraformCloud { Set-Content -Path $OutFile -Value 'main = rule { true }' }
        $file = Join-Path $TestDrive 'policy.sentinel'

        (Save-TfcPrewrittenPolicy -PolicyId 'ootbpol-1' -OutputPath $file @arguments).FullName | Should -Be $file

        Get-Content $file | Should -Be 'main = rule { true }'
        Should -Invoke Invoke-WebRequest -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter { $Uri -eq "https://app.terraform.io/api/v2$address" }
    }
}
