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
}
