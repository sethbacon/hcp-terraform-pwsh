BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $savedToken = $env:TFE_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'
}

AfterAll {
    $env:TFE_TOKEN = $savedToken
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Export-TfcExplorerQuery' {
    It 'saves all rows of the query' {
        Mock Invoke-WebRequest -ModuleName TerraformCloud { Set-Content -Path $OutFile -Value 'workspace_name' }
        $file = Join-Path $TestDrive 'rows.csv'

        (Export-TfcExplorerQuery -Organization 'my-org' -Type 'workspaces' -OutputPath $file -Sort '-drifted' -Field 'workspace_name' -Filter @{ Field = 'workspace_name'; Operator = 'contains'; Value = 'a&b' }).FullName | Should -Be $file

        Get-Content $file | Should -Be 'workspace_name'
        Should -Invoke Invoke-WebRequest -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
            $Uri -eq ('https://app.terraform.io/api/v2/organizations/my-org/explorer/export/csv?type=workspaces&sort=-drifted&fields=workspace_name' +
                '&filter%5B0%5D%5Bworkspace_name%5D%5Bcontains%5D%5B0%5D=a%26b')
        }
    }
}
