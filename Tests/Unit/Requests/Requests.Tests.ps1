# Runs the functions of Requests.psd1 and compares what they send with the request that is written there.
# Tests/Unit/ApiContract shows that the API has such a request, this shows that the arguments end up in it.

BeforeDiscovery {
    $functions = Import-PowerShellDataFile (Join-Path $PSScriptRoot 'Requests.psd1') -SkipLimitCheck
    $cases = foreach ($name in $functions.Keys) {
        foreach ($case in $functions[$name]) {
            @{ name = $name; arguments = $case.arguments; request = @($case.request); body = $case.body; current = $case.current; result = $case.result }
        }
    }
    $updates = (Get-ChildItem (Join-Path $PSScriptRoot '..' '..' '..' 'src' 'Public' '*' 'Update-Tfc*.ps1')).BaseName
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
    # Requests.psd1 is data and cannot make a secure string, so a secret is a plain text there.
    function Get-Value([string]$Name, [hashtable]$Arguments) {
        $values = $Arguments.Clone()
        foreach ($key in $Arguments.Keys | Where-Object { (Get-Command $Name).Parameters[$_].ParameterType -eq [securestring] }) {
            $values[$key] = [System.Net.NetworkCredential]::new('', $Arguments[$key]).SecurePassword
        }
        return $values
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
        Mock Invoke-TfcSCIMApi -ModuleName TerraformCloud {
            $given = $PesterBoundParameters
            $sent.Add([pscustomobject]@{
                    request = "GET scim $(if ($given.SCIMConfigurationId) { "$($given.SCIMConfigurationId) " })$($given.Uri)$(if ($given.AllPages) { ' (all pages)' })"
                    body    = $null
                })
            @{ data = @{ id = 'x-answer' } }
        }
        Mock Invoke-TfcSystemApi -ModuleName TerraformCloud {
            $given = $PesterBoundParameters
            $sent.Add([pscustomobject]@{
                    request = "$($given.Method ?? 'GET') system $($given.Uri)$(if ($given.WithoutToken) { ' (without token)' })$(if ($given.OutputPath) { " to $($given.OutputPath)" })"
                    body    = $given.Body
                })
            @{ data = @{ id = 'x-answer' } }
        }
    }

    It '<name> sends <request>' -ForEach $cases {
        $confirm = if ((Get-Command $name).Parameters.ContainsKey('Confirm')) { @{ Confirm = $false } } else { @{} }
        $values = Get-Value $name $arguments
        $answer = & $name @values @confirm

        $sent.request | Should -BeExactly $request
        Format-Json (-join $sent.body) | Should -BeExactly (Format-Json $body)
        if ($result) { $answer | Should -BeTrue } else { $answer.data.id | Should -Be 'x-answer' }
    }

    # Test-TfcAdminSAMLCertificate sends a certificate only to have it checked.
    It '<name> changes nothing with -WhatIf' -ForEach ($cases | Where-Object { $_.name -ne 'Test-TfcAdminSAMLCertificate' -and ($_.request[-1] -notlike 'GET *' -or $_.request.Count -gt 1) } | Sort-Object { $_.name } -Unique) {
        $values = Get-Value $name $arguments
        $null = & $name @values -WhatIf

        $sent | Where-Object request -notlike 'GET *' | Should -BeNullOrEmpty
    }

    It '<name> needs something to change' -ForEach @(
        @{ name = 'Update-TfcWorkspaceVariable'; arguments = @{ WorkspaceId = 'ws-abcdefghijklmnop'; VariableId = 'var-1' } }
        @{ name = 'Update-TfcProject'; arguments = @{ ProjectId = 'prj-1' } }
        @{ name = 'Update-TfcTeam'; arguments = @{ TeamId = 'team-1' } }
        @{ name = 'Update-TfcStack'; arguments = @{ StackId = 'st-1' } }
        @{ name = 'Update-TfcAdminOrganization'; arguments = @{ Organization = 'my-org' } }
        @{ name = 'Update-TfcAdminSCIMSettings'; arguments = @{} }
        @{ name = 'Update-TfcAdminGeneralSettings'; arguments = @{} }
        @{ name = 'Update-TfcAdminSAMLCertificate'; arguments = @{ CertificateId = 'idpc-1' } }
        @{ name = 'Update-TfcAdminBanner'; arguments = @{ BannerId = 'ab-1' } }
        @{ name = 'Update-TfcToolVersion'; arguments = @{ Tool = 'opa'; ToolVersionId = 'tool-1' } }
        @{ name = 'Update-TfcHYOKConfiguration'; arguments = @{ ConfigurationId = 'hyokc-1' } }
    ) {
        { & $name @arguments -Confirm:$false -ErrorAction Stop } | Should -Throw '*At least one*'

        $sent | Should -BeNullOrEmpty
    }

    It 'New-TfcStack does not ignore <_> on its own' -ForEach 'VcsRepoIdentifier', 'OAuthTokenId' {
        $one = @{ $_ = 'x' }
        { New-TfcStack -OrganizationName 'my-org' -Name 's' -ProjectId 'prj-1' @one -Confirm:$false } | Should -Throw '*belong together*'

        $sent | Should -BeNullOrEmpty
    }

    # An empty text clears a value. 'if ($Description)' would leave it as it was and say nothing.
    It '<_> does not ignore an empty text' -ForEach $updates {
        $command = Get-Command $_
        $ignored = foreach ($parameter in $command.Parameters.Values | Where-Object { $_.ParameterType -eq [string] -and $_.Name -notin [System.Management.Automation.Cmdlet]::CommonParameters -and -not ($_.Attributes | Where-Object { $_ -is [ValidateSet] }) }) {
            $set = $command.ParameterSets | Where-Object { $_.Parameters.Name -contains $parameter.Name } | Select-Object -First 1
            if (($set.Parameters | Where-Object Name -EQ $parameter.Name).IsMandatory) { continue }
            $values = @{ Confirm = $false }
            foreach ($other in $set.Parameters | Where-Object IsMandatory) {
                $choice = $other.Attributes | Where-Object { $_ -is [ValidateSet] }
                $values[$other.Name] = if ($choice) { $choice.ValidValues[0] } elseif ($other.ParameterType -eq [hashtable]) { @{ a = 'b' } } elseif ($other.ParameterType -eq [bool]) { $true } else { 'ws-abcdefghijklmnop' }
            }
            $without, $with = foreach ($given in @{}, @{ $parameter.Name = '' }) {
                $sent.Clear()
                try { $null = & $command @values @given -ErrorAction Stop; Format-Json (-join $sent.body) } catch { "$_" }
            }
            if ($with -ceq $without) { $parameter.Name }
        }

        $ignored | Should -BeNullOrEmpty
    }

    # A function with parameter sets has no positions of its own, so scripts that leave out the names would stop working.
    It '<_.Name> takes values without names: <_.Value>' -ForEach @(
        @{
            'Add-TfcTeamMember'             = 'TeamId OrganizationMembershipIds'
            'Get-TfcCostEstimate'           = 'RunId'
            'Get-TfcGitHubAppInstallation'  = 'OrganizationName'
            'Get-TfcOAuthToken'             = 'OAuthClientId'
            'Get-TfcPlanJson'               = 'PlanId'
            'Get-TfcPlanJsonSchema'         = 'PlanId'
            'Get-TfcProject'                = 'Organization Name PageSize PageNumber'
            'Get-TfcProviderSetDetails'     = 'ProviderSetId'
            'Get-TfcRunTaskConfig'          = 'Organization ProjectId'
            'Get-TfcSubscription'           = 'OrganizationName'
            'Get-TfcToolVersion'            = 'Tool ToolVersionId'
            'Get-TfcWorkspaceVariable'      = 'WorkspaceId'
            'New-TfcTeamToken'              = 'TeamId ExpiredAt Description'
            'New-TfcRegistryModule'         = 'Organization VcsRepoIdentifier OAuthTokenId'
            'Remove-TfcTeamMember'          = 'TeamId OrganizationMembershipIds'
            'Remove-TfcWorkspaceVariable'   = 'WorkspaceId Key'
            'Update-TfcWorkspaceVariable'   = 'WorkspaceId Key Value Category Description'
        }.GetEnumerator()
    ) {
        $orders = (Get-Command $_.Name).ParameterSets | ForEach-Object { ($_.Parameters | Where-Object Position -GE 0 | Sort-Object Position).Name -join ' ' }
        $orders | Should -Contain $_.Value
    }

    It '<name> lists all pages' -ForEach @(
        @{ name = 'Get-TfcRunTaskStage'; arguments = @{ RunId = 'run-1' }; last = '/runs/run-1/task-stages' }
        @{ name = 'Get-TfcOrganizationModuleProducer'; arguments = @{ Organization = 'my-org' }; last = '/organizations/my-org/relationships/module-producers' }
        @{ name = 'Get-TfcUserToken'; arguments = @{}; last = '/users/x-answer/authentication-tokens' }
    ) {
        $null = & $name @arguments -AllPages
        $sent[-1].request | Should -Be "GET $last (all pages)"

        $null = & $name @arguments
        $sent[-1].request | Should -Be "GET $last"
    }

    It 'Find-TfcWorkspace -ListOrganizations reads all pages' {
        $null = Find-TfcWorkspace -ListOrganizations

        $sent.request | Should -Be 'GET /organizations (all pages)'
    }

    It 'Test-TfcRegistryModuleName returns <_>' -ForEach $true, $false {
        $valid = $_
        Mock Invoke-TfcApi -ModuleName TerraformCloud { $sent.Add("$Method $Uri"); [pscustomobject]@{ data = [pscustomobject]@{ attributes = [pscustomobject]@{ valid = $valid } } } }

        Test-TfcRegistryModuleName -Organization 'my-org' -Name 'my vpc' -Provider 'aws' | Should -BeExactly $valid
        $sent | Should -Be ' /organizations/my-org/registry-modules/validation?name=my%20vpc&provider=aws'
    }

    It 'Set-TfcDataRetentionPolicy refuses <why>' -ForEach @(
        @{ why = 'a policy that says nothing'; arguments = @{ WorkspaceId = 'ws-1' }; message = '*Say what to delete*' }
        @{ why = 'to keep and delete data at once'; arguments = @{ WorkspaceId = 'ws-1'; KeepAll = $true; RunsToKeep = 5 }; message = '*-KeepAll alone*' }
        @{ why = 'to keep all data of all organizations'; arguments = @{ SiteWide = $true; KeepAll = $true }; message = '*Remove-TfcDataRetentionPolicy -SiteWide*' }
        @{ why = 'zero days'; arguments = @{ WorkspaceId = 'ws-1'; StateVersionDays = 0 }; message = '*StateVersionDays*' }
    ) {
        { Set-TfcDataRetentionPolicy @arguments -Confirm:$false } | Should -Throw $message

        $sent | Should -BeNullOrEmpty
    }

    It '<_> does not take -SiteWide:$false for all organizations' -ForEach 'Get-TfcDataRetentionPolicy', 'Remove-TfcDataRetentionPolicy' {
        { & $_ -SiteWide:$false } | Should -Throw '*Give -WorkspaceId*'

        $sent | Should -BeNullOrEmpty
    }

    It 'a banner needs both times of its schedule: <_>' -ForEach 'PublishAt', 'ExpireAt' {
        $one = @{ $_ = '2027-02-06T08:00:00Z' }
        { New-TfcAdminBanner -Title 'a' -Body 'b' @one } | Should -Throw '*together*'
        { Update-TfcAdminBanner -BannerId 'ab-1' @one } | Should -Throw '*together*'

        $sent | Should -BeNullOrEmpty
    }

    It 'Update-TfcAdminBanner refuses to set and remove a schedule at once' {
        { Update-TfcAdminBanner -BannerId 'ab-1' -PublishAt '2027-02-06' -ExpireAt '2027-02-07' -RemoveSchedule } | Should -Throw '*RemoveSchedule*'

        $sent | Should -BeNullOrEmpty
    }

    It 'takes the ID of a support bundle from an answer, where it is a time: <id>' -ForEach @(
        @{ id = '2027-01-31T09:21:06Z' }
        @{ id = '2027-01-31T09:21:06.25Z' }
    ) {
        $bundle = "{`"id`":`"$id`"}" | ConvertFrom-Json
        $bundle.id | Should -BeOfType [datetime]

        $null = Get-TfcSystemSupportBundle -BundleId $bundle.id
        $null = Save-TfcSystemSupportBundle -BundleId $bundle.id -OutputPath 'x'
        $null = Remove-TfcSystemSupportBundle -BundleId $bundle.id -Confirm:$false

        $sent.request | Should -Be @("GET system /support/bundle-requests/$id", "GET system /support/bundle-requests/$id/download to x", "DELETE system /support/bundle-requests/$id")
    }

    It 'Get-TfcSystemDrainStatus refuses -Local with -Node' {
        { Get-TfcSystemDrainStatus -Local -Node 'a' } | Should -Throw '*without -Node*'

        $sent | Should -BeNullOrEmpty
    }

    # PowerShell reads a number as a time span of that many ten-millionths of a second.
    It 'Set-TfcTokenTtlPolicy refuses a number of days as a plain number' {
        { Set-TfcTokenTtlPolicy -Organization 'my-org' -TokenType team -MaxTtl 90 } | Should -Throw '*New-TimeSpan -Days 90*'

        $sent | Should -BeNullOrEmpty
    }

    It 'Get-TfcAdminUser takes an email address or a user name' {
        { Get-TfcAdminUser -Email 'a@example.com' -Username 'mona' } | Should -Throw '*not both*'

        $sent | Should -BeNullOrEmpty
    }

    It 'lists the state versions of a workspace with one status' {
        $current = @{ attributes = @{ name = 'app' }; relationships = @{ organization = @{ data = @{ id = 'my-org' } } } }
        $null = Get-TfcStateVersion -WorkspaceId 'ws-abcdefghijklmnop' -Status finalized

        $sent[-1].request | Should -Be 'GET /state-versions?filter%5Bworkspace%5D%5Bname%5D=app&filter%5Borganization%5D%5Bname%5D=my-org&page%5Bsize%5D=20&page%5Bnumber%5D=1&filter[status]=finalized'
    }

    # One object is asked for by its ID or name, and a filter next to it would have no effect.
    It '<name> refuses <filters.Keys> next to <one.Keys>' -ForEach @(
        foreach ($case in @(
                @{ name = 'Get-TfcOrganizationMembership'; one = @{ MembershipId = 'ou-1' }; also = @{ OrganizationName = 'my-org' }; filters = @{ Search = 'a' }, @{ Status = 'active' }, @{ Email = 'a@example.com' } }
                @{ name = 'Get-TfcOrganization'; one = @{ Name = 'my-org' }; also = @{}; filters = @{ Search = 'a' }, @{ SearchName = 'a' }, @{ SearchEmail = 'a' } }
                @{ name = 'Get-TfcPolicy'; one = @{ PolicyId = 'pol-1' }; also = @{ OrganizationName = 'my-org' }; filters = @{ Search = 'a' }, @{ Kind = 'opa' } }
                @{ name = 'Get-TfcPolicySet'; one = @{ PolicySetId = 'polset-1' }; also = @{ OrganizationName = 'my-org' }; filters = @{ Search = 'a' }, @{ Kind = 'opa' }, @{ Versioned = $false } }
                @{ name = 'Get-TfcRegistryModule'; one = @{ Name = 'vpc' }; also = @{ Organization = 'my-org'; Provider = 'aws' }; filters = @{ Search = 'a' }, @{ RegistryName = 'public' } }
                @{ name = 'Get-TfcRegistryProvider'; one = @{ Name = 'own' }; also = @{ Organization = 'my-org' }; filters = @{ Search = 'a' }, @{ RegistryName = 'public' } }
                @{ name = 'Get-TfcStackDeploymentGroup'; one = @{ Name = 'a' }; also = @{ StackConfigurationId = 'stc-1' }; filters = @{ Status = 'failed' }, @{ Search = 'a' }, @{ Sort = 'name' } }
                @{ name = 'Get-TfcStateVersion'; one = @{ StateVersionId = 'sv-1' }; also = @{}; filters = @{ Status = 'finalized' } }
                @{ name = 'Get-TfcProject'; one = @{ Name = 'a' }; also = @{ Organization = 'my-org' }; filters = @{ Search = 'a' }, @{ CanCreateWorkspace = $true }, @{ CanUpdate = $true }, @{ CanMoveStack = $true }, @{ Tag = @{ a = 'b' } }, @{ Sort = 'name' } }
                @{ name = 'Get-TfcWorkspace'; one = @{ Name = 'a' }; also = @{ Organization = 'my-org' }; filters = @{ Search = 'a' }, @{ NamePattern = 'a*' }, @{ ProjectId = 'prj-1' }, @{ Tag = @{ a = 'b' } }, @{ TagName = 'a' }, @{ ExcludeTagName = 'a' }, @{ CurrentRunStatus = 'applied' }, @{ Sort = 'name' } }
            )) { foreach ($filter in $case.filters) { @{ name = $case.name; one = $case.one; also = $case.also; filters = $filter } } }
    ) {
        { & $name @also @one @filters } | Should -Throw "*without $($one.Keys)"

        $sent | Should -BeNullOrEmpty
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
