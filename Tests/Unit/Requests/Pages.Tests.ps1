# Lists with more than one page, from the first request to the joined answer.

BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $savedToken = $env:TFE_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'
}

AfterAll {
    $env:TFE_TOKEN = $savedToken
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'All pages' {
    It 'joins the data and what -Include adds, each object once' {
        Mock Invoke-RestMethod -ModuleName TerraformCloud {
            if ("$Uri" -like '*second') { '{"data":[{"id":"task-2"}],"included":[{"type":"workspace-tasks","id":"b"},{"type":"workspace-tasks","id":"a"}],"links":{"next":null},"meta":{"page":2}}' | ConvertFrom-Json }
            else { '{"data":[{"id":"task-1"}],"included":[{"type":"workspace-tasks","id":"a"},{"type":"stages","id":"a"}],"links":{"next":"https://app.terraform.io/second"},"meta":{"page":1}}' | ConvertFrom-Json }
        }
        $answer = Get-TfcRunTask -Organization 'my-org' -Include workspace_tasks -AllPages

        $answer.data.id | Should -Be 'task-1', 'task-2'
        $answer.meta.page | Should -Be 2
        $answer.included | ForEach-Object { "$($_.type) $($_.id)" } | Should -Be 'stages a', 'workspace-tasks a', 'workspace-tasks b'
    }

    It 'has no included when the answers have none' {
        Mock Invoke-RestMethod -ModuleName TerraformCloud { '{"data":[{"id":"sshkey-1"}],"links":{}}' | ConvertFrom-Json }

        (Get-TfcSSHKey -Organization 'my-org' -AllPages).Keys | Sort-Object | Should -Be 'data', 'meta'
    }

    # PowerShell returns an answer with an empty name as text.
    It 'reads an answer that is left as text' {
        Mock Invoke-RestMethod -ModuleName TerraformCloud {
            if ("$Uri" -like '*second') { '{"data":[{"id":"polchk-2","attributes":{"result":{"":{"passed":1}}}}],"links":{"next":null}}' }
            else { '{"data":[{"id":"polchk-1","attributes":{"result":{"":{"passed":1}}}}],"links":{"next":"https://app.terraform.io/second"}}' }
        }

        (Get-TfcPolicyCheck -RunId 'run-1' -AllPages).data.id | Should -Be 'polchk-1', 'polchk-2'
    }

    # The repositories of a GitHub App have no links. On the last page, next-page is the number of that page.
    It 'reads the next page by its number when the answer has no link: <address>' -ForEach @(
        @{ address = '/a'; expected = '/a', '/a?page%5Bnumber%5D=2', '/a?page%5Bnumber%5D=3' }
        @{ address = '/a?q=x'; expected = '/a?q=x', '/a?q=x&page%5Bnumber%5D=2', '/a?q=x&page%5Bnumber%5D=3' }
        @{ address = '/a?page%5Bnumber%5D=2&page%5Bsize%5D=5'; expected = '/a?page%5Bnumber%5D=2&page%5Bsize%5D=5', '/a?page%5Bsize%5D=5&page%5Bnumber%5D=3' }
        @{ address = '/a?page[size]=5&page[number]=3'; expected = @('/a?page[size]=5&page[number]=3') }
        @{ address = '/a?q=x&page[number]=2'; expected = '/a?q=x&page[number]=2', '/a?q=x&page%5Bnumber%5D=3' }
        @{ address = '/a?page[number]=2'; expected = '/a?page[number]=2', '/a?page%5Bnumber%5D=3' }
    ) {
        foreach ($meta in '{{"current-page":{0},"next-page":{1},"total-pages":3}}', '{{"pagination":{{"current-page":{0},"next-page":{1},"total-pages":3}}}}') {
            $read = InModuleScope TerraformCloud -Parameters @{ address = $address; meta = $meta } {
                $script:read = @()
                Mock Invoke-RestMethod {
                    $script:read += "$Uri"
                    $page = if ("$Uri" -match 'number(\]|%5D)=(\d+)') { [int]$Matches[2] } else { 1 }
                    "{`"data`":[{`"id`":`"$page`"}],`"meta`":$($meta -f $page, [Math]::Min($page + 1, 3))}" | ConvertFrom-Json
                }
                $null = Get-AllPages -Uri $address -Token ([securestring]::new())
                $script:read
            }
            $read | Should -BeExactly $expected
        }
    }

    It 'follows the link when the answer also has the number of pages' {
        Mock Invoke-RestMethod -ModuleName TerraformCloud {
            if ("$Uri" -like '*second') { '{"data":[{"id":"2"}],"links":{"next":null},"meta":{"pagination":{"current-page":2,"total-pages":2}}}' | ConvertFrom-Json }
            else { '{"data":[{"id":"1"}],"links":{"next":"https://app.terraform.io/second"},"meta":{"pagination":{"current-page":1,"total-pages":2}}}' | ConvertFrom-Json }
        }

        (Get-TfcSSHKey -Organization 'my-org' -AllPages).data.id | Should -Be '1', '2'
        Should -Invoke Invoke-RestMethod -ModuleName TerraformCloud -ParameterFilter { "$Uri" -eq 'https://app.terraform.io/second' } -Times 1 -Exactly
    }

    It 'stops when the service does not know page numbers' {
        Mock Invoke-RestMethod -ModuleName TerraformCloud { '{"data":[{"id":"1"}],"meta":{"current-page":1,"total-pages":3}}' | ConvertFrom-Json }

        $null = Get-TfcSSHKey -Organization 'my-org' -AllPages

        Should -Invoke Invoke-RestMethod -ModuleName TerraformCloud -Times 2 -Exactly
    }
}
