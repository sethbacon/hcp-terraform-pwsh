BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $savedToken = $env:TFE_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'
}

AfterAll {
    $env:TFE_TOKEN = $savedToken
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Invoke-TfcRegistryComponentVersionUpload' {
    BeforeEach {
        $file = Join-Path $TestDrive 'component.tar.gz'
        [System.IO.File]::WriteAllBytes($file, [byte[]](0x1f, 0x8b, 0x00, 0xff))
        Mock Invoke-RestMethod -ModuleName TerraformCloud
    }

    It 'sends the bytes of the file to the address, without the token' {
        Invoke-TfcRegistryComponentVersionUpload -UploadUrl 'https://archivist.example/x' -TarballPath $file -Confirm:$false | Should -BeTrue

        Should -Invoke Invoke-RestMethod -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
            $Uri -eq 'https://archivist.example/x' -and $Method -eq 'PUT' -and ($Body -join ',') -eq '31,139,0,255' -and -not $Token -and -not $Headers
        }
    }

    It 'sends nothing with -WhatIf or without a file' {
        Invoke-TfcRegistryComponentVersionUpload -UploadUrl 'https://archivist.example/x' -TarballPath $file -WhatIf
        { Invoke-TfcRegistryComponentVersionUpload -UploadUrl 'https://archivist.example/x' -TarballPath (Join-Path $TestDrive 'none.tar.gz') -Confirm:$false } | Should -Throw

        Should -Invoke Invoke-RestMethod -ModuleName TerraformCloud -Times 0 -Exactly
    }
}
