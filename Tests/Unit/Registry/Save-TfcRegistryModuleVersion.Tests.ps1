BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $savedToken = $env:TFE_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'
}

AfterAll {
    $env:TFE_TOKEN = $savedToken
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Save-TfcRegistryModuleVersion' {
    It 'downloads the archive that the header names, without the token: <header>' -ForEach @(
        @{ header = 'https://archive.example.com/object/1?archive=tar.gz'; expected = 'https://archive.example.com/object/1?archive=tar.gz' }
        @{ header = '/object/1'; expected = 'https://app.terraform.io/object/1' }
    ) {
        $sent = [System.Collections.Generic.List[object]]::new()
        Mock Invoke-WebRequest -ModuleName TerraformCloud {
            $sent.Add(@{ uri = "$Uri"; token = $null -ne $Token })
            if ($OutFile) { Set-Content -Path $OutFile -Value 'archive' } else { [pscustomobject]@{ StatusCode = 204; Headers = @{ 'X-Terraform-Get' = @($header) } } }
        }

        $file = Save-TfcRegistryModuleVersion -Organization 'my-org' -Name 'vpc' -Provider 'aws' -Version '1.2.0' -OutputPath 'TestDrive:/vpc.tar.gz'

        $file | Get-Content | Should -Be 'archive'
        $sent.uri | Should -Be 'https://app.terraform.io/api/registry/v1/modules/my-org/vpc/aws/1.2.0/download', $expected
        $sent.token | Should -Be $true, $false
    }
}
