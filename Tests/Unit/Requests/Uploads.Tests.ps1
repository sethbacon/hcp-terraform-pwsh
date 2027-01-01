# The functions that send a file to the address that an earlier answer contained. They do not use Invoke-TfcApi, because the
# address is valid without the token.

BeforeDiscovery {
    $uploads = @(
        @{ name = 'Invoke-TfcConfigurationUpload'; parameter = 'TarballPath' }
        @{ name = 'Invoke-TfcPolicySetVersionUpload'; parameter = 'TarballPath' }
        @{ name = 'Invoke-TfcRegistryComponentVersionUpload'; parameter = 'TarballPath' }
        @{ name = 'Invoke-TfcRegistryModuleTestConfigUpload'; parameter = 'TarballPath' }
        @{ name = 'Invoke-TfcRegistryModuleVersionUpload'; parameter = 'TarballPath' }
        @{ name = 'Invoke-TfcRegistryProviderPlatformUpload'; parameter = 'FilePath' }
        @{ name = 'Invoke-TfcRegistryProviderVersionUpload'; parameter = 'FilePath' }
        @{ name = 'Invoke-TfcStackConfigurationUpload'; parameter = 'TarballPath' }
    )
}

BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $file = Join-Path $TestDrive 'files.tar.gz'
    [System.IO.File]::WriteAllBytes($file, [byte[]](0x1f, 0x8b, 0x00, 0xff))
    $address = 'https://archivist.example/v1/object/signed'
}

AfterAll {
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe '<name>' -ForEach $uploads {
    BeforeEach {
        Mock Invoke-RestMethod -ModuleName TerraformCloud
        $arguments = @{ UploadUrl = $address; $parameter = $file }
    }

    It 'sends the bytes of the file to the address, without the token' {
        & $name @arguments -Confirm:$false | Should -BeTrue

        Should -Invoke Invoke-RestMethod -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
            $Uri -eq $address -and $Method -eq 'PUT' -and ($Body -join ',') -eq '31,139,0,255' -and -not $Token -and -not $Headers
        }
    }

    It 'sends nothing and returns nothing with -WhatIf' {
        & $name @arguments -WhatIf | Should -BeNullOrEmpty

        Should -Invoke Invoke-RestMethod -ModuleName TerraformCloud -Times 0 -Exactly
    }
}
