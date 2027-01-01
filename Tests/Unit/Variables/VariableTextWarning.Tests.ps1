BeforeDiscovery {
    $workspace = @{ WorkspaceId = 'ws-abc1234567890123' }

    # Every function that sets a Terraform variable from a text. Variables of module tests can only be environment variables
    $functions = @(
        @{ name = 'Set-TfcWorkspaceVariable'; arguments = $workspace + @{ Key = 'k'; Category = 'terraform' }; label = 'k' }
        @{ name = 'Update-TfcWorkspaceVariable'; arguments = $workspace + @{ Key = 'k'; Category = 'terraform' }; label = 'k' }
        @{ name = 'New-TfcVariableSetVariable'; arguments = @{ VariableSetId = 'varset-1'; Key = 'k' }; label = 'k' }
        @{ name = 'Update-TfcVariableSetVariable'; arguments = @{ VariableSetId = 'varset-1'; VariableId = 'var-1' }; label = 'var-1' }
    )
}

BeforeAll {
    $modulePath = Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1'
    Import-Module $modulePath -Force

    $env:TFE_TOKEN = "test-token-12345"

    function Get-SentWarning {
        param([string]$Name, [hashtable]$Arguments)

        $null = & $Name @Arguments -WarningVariable sent -WarningAction SilentlyContinue -Confirm:$false
        $sent | ForEach-Object { "$_" }
    }
}

AfterAll {
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
    Remove-Item Env:\TFE_TOKEN -ErrorAction SilentlyContinue
}

Describe 'Warning about a text that HCP Terraform evaluates' {
    BeforeEach {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            @{ data = @([pscustomobject]@{ id = 'var-1'; attributes = [pscustomobject]@{ key = 'k'; category = 'terraform' } }) }
        }
    }

    It '<name> warns, names the variable and keeps the value out of it' -ForEach $functions {
        $warning = Get-SentWarning $name ($arguments + @{ Value = 'secret ${b}' })

        @($warning).Count | Should -Be 1
        $warning | Should -BeLike "The value for '$label' contains*"
        $warning | Should -BeLike '*write $${ or %%{ instead.'
        $warning | Should -Not -BeLike '*secret*'
    }

    It '<name> still sends the value as it is' -ForEach $functions {
        $null = Get-SentWarning $name ($arguments + @{ Value = 'x ${b} %{c' })

        Should -Invoke Invoke-TfcApi -ModuleName TerraformCloud -Times 1 -Exactly -ParameterFilter {
            $Method -in 'POST', 'PATCH' -and ($Body | ConvertFrom-Json).data.attributes.value -ceq 'x ${b} %{c'
        }
    }

    It '<name> warns about %{ too' -ForEach $functions {
        @(Get-SentWarning $name ($arguments + @{ Value = 'a %{ b' })).Count | Should -Be 1
    }

    It '<name> does not warn about HCL' -ForEach $functions {
        Get-SentWarning $name ($arguments + @{ Value = '"${1 + 1}"'; HCL = $true }) | Should -BeNullOrEmpty
    }

    It '<name> does not warn about an environment variable' -ForEach $functions {
        $changed = $arguments.Clone()
        $changed['Category'] = 'env'
        Get-SentWarning $name ($changed + @{ Value = '${HOME} %{x' }) | Should -BeNullOrEmpty
    }

    It 'Update-TfcWorkspaceVariable takes what it is not told from the variable: <category>, HCL <hcl>' -ForEach @(
        @{ category = 'terraform'; hcl = $false; warnings = 1 }
        @{ category = 'terraform'; hcl = $true; warnings = 0 }
        @{ category = 'env'; hcl = $false; warnings = 0 }
    ) {
        Mock Invoke-TfcApi -ModuleName TerraformCloud -MockWith {
            @{ data = @([pscustomobject]@{ id = 'var-1'; attributes = [pscustomobject]@{ key = 'k'; category = $category; hcl = $hcl } }) }
        }

        @(Get-SentWarning 'Update-TfcWorkspaceVariable' @{ WorkspaceId = 'ws-abc1234567890123'; Key = 'k'; Value = 'a ${b}' }).Count | Should -Be $warnings
    }

    It '<name> does not warn about other texts' -ForEach $functions {
        foreach ($value in 'plain', '$${b} and %%{c}', '$5 50% {d} $x') {
            Get-SentWarning $name ($arguments + @{ Value = $value }) | Should -BeNullOrEmpty -Because $value
        }
    }
}
