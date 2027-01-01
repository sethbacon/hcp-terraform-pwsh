# Runs the functions of Requests.psd1 and compares what they send with the request that is written there.
# Tests/Unit/ApiContract shows that the API has such a request, this shows that the arguments end up in it.

BeforeDiscovery {
    $functions = Import-PowerShellDataFile (Join-Path $PSScriptRoot 'Requests.psd1')
    $cases = foreach ($name in $functions.Keys) {
        foreach ($case in $functions[$name]) {
            @{ name = $name; arguments = $case.arguments; request = @($case.request); body = $case.body; current = $case.current; result = $case.result }
        }
    }
}

BeforeAll {
    Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
    $savedToken = $env:TFE_TOKEN
    $env:TFE_TOKEN = 'test-token-12345'

    # Hashtables have no fixed order, so both sides are compared with sorted keys.
    function ConvertTo-Sorted($Value) {
        if ($Value -is [System.Collections.IDictionary]) {
            $sorted = [ordered]@{}
            foreach ($key in $Value.Keys | Sort-Object) { $sorted[$key] = ConvertTo-Sorted $Value[$key] }
            return $sorted
        }
        if ($Value -is [System.Collections.IList]) { return , @($Value | ForEach-Object { ConvertTo-Sorted $_ }) }
        return $Value
    }
    function Format-Json([string]$Json) {
        if ($Json) { ConvertTo-Json (ConvertTo-Sorted ($Json | ConvertFrom-Json -AsHashtable -NoEnumerate)) -Depth 20 -Compress }
    }
}

AfterAll {
    $env:TFE_TOKEN = $savedToken
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Requests' {
    BeforeEach {
        $sent = [System.Collections.Generic.List[object]]::new()
        Mock Invoke-TfcApi -ModuleName TerraformCloud {
            # $Body without this would be the variable of the function under test when the request has no body.
            $given = $PesterBoundParameters
            $sent.Add([pscustomobject]@{
                    request = "$($given.Method ?? 'GET') $($given.Uri)$(if ($given.AllPages) { ' (all pages)' })"
                    body    = $given.Body
                })
            if ($current -and -not $given.Method) { @{ data = $current } | ConvertTo-Json -Depth 10 | ConvertFrom-Json } else { @{ data = @{ id = 'x-answer' } } }
        }
    }

    It '<name> sends <request>' -ForEach $cases {
        $confirm = if ((Get-Command $name).Parameters.ContainsKey('Confirm')) { @{ Confirm = $false } } else { @{} }
        $answer = & $name @arguments @confirm

        $sent.request | Should -BeExactly $request
        Format-Json (-join $sent.body) | Should -BeExactly (Format-Json $body)
        if ($result) { $answer | Should -BeTrue } else { $answer.data.id | Should -Be 'x-answer' }
    }

    It '<name> changes nothing with -WhatIf' -ForEach ($cases | Where-Object { $_.request[-1] -notlike 'GET *' -or $_.request.Count -gt 1 } | Sort-Object { $_.name } -Unique) {
        $null = & $name @arguments -WhatIf

        $sent | Where-Object request -notlike 'GET *' | Should -BeNullOrEmpty
    }

    It '<name> needs something to change' -ForEach @(
        @{ name = 'Update-TfcWorkspaceVariable'; arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; VariableId = 'var-1' } }
        @{ name = 'Update-TfcProject'; arguments = @{ ProjectId = 'prj-1' } }
        @{ name = 'Update-TfcTeam'; arguments = @{ TeamId = 'team-1' } }
        @{ name = 'Update-TfcStack'; arguments = @{ StackId = 'st-1' } }
        @{ name = 'Update-TfcToolVersion'; arguments = @{ Tool = 'opa'; ToolVersionId = 'tool-1' } }
    ) {
        { & $name @arguments -Confirm:$false -ErrorAction Stop } | Should -Throw '*At least one*'

        $sent | Should -BeNullOrEmpty
    }

    # A function with parameter sets has no positions of its own, so scripts that leave out the names would stop working.
    It '<_.Name> takes values without names: <_.Value>' -ForEach @(
        @{
            'Add-TfcTeamMember'             = 'TeamId OrganizationMembershipIds'
            'Get-TfcCostEstimate'           = 'RunId'
            'Get-TfcGitHubAppInstallation'  = 'OrganizationName'
            'Get-TfcProject'                = 'Organization Name PageSize PageNumber'
            'Get-TfcSubscription'           = 'OrganizationName'
            'Get-TfcToolVersion'            = 'Tool ToolVersionId'
            'New-TfcRegistryModule'         = 'Organization VcsRepoIdentifier OAuthTokenId'
            'Remove-TfcTeamMember'          = 'TeamId OrganizationMembershipIds'
            'Remove-TfcWorkspaceVariable'   = 'WorkspaceId Key'
            'Update-TfcWorkspaceVariable'   = 'WorkspaceId Key Value Category Description'
        }.GetEnumerator()
    ) {
        $orders = (Get-Command $_.Name).ParameterSets | ForEach-Object { ($_.Parameters | Where-Object Position -GE 0 | Sort-Object Position).Name -join ' ' }
        $orders | Should -Contain $_.Value
    }

    It '<_> changes nothing when the key does not say which variable is meant' -ForEach 'Update-TfcWorkspaceVariable', 'Remove-TfcWorkspaceVariable' {
        $value = if ($_ -like 'Update*') { @{ Value = '1' } } else { @{} }
        $current = @(@{ id = 'var-1'; attributes = @{ key = 'size'; category = 'terraform' } }, @{ id = 'var-2'; attributes = @{ key = 'size'; category = 'env' } })

        { & $_ -WorkspaceId 'ws-abcdefghijklmnop' -Key 'size' @value -Confirm:$false } | Should -Throw '*var-1 (terraform), var-2 (env)*-VariableId*'
        { & $_ -WorkspaceId 'ws-abcdefghijklmnop' -Key 'Size' @value -Confirm:$false } | Should -Throw "Variable 'Size' not found*"

        $sent | Where-Object request -notlike 'GET *' | Should -BeNullOrEmpty
    }

    It '<_> does not take an empty list for a request to remove all tags' -ForEach 'Set-TfcWorkspaceTagBinding', 'Set-TfcProjectTagBinding' {
        $id = if ($_ -like '*Workspace*') { @{ WorkspaceId = 'ws-1' } } else { @{ ProjectId = 'prj-1' } }
        { & $_ @id -TagBindings @() -Confirm:$false } | Should -Throw '*-Replace*'

        $sent | Should -BeNullOrEmpty
    }
}
