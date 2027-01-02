# Which server the requests go to, with which token, and when a token may be sent without encryption.
# Tests/Unit/ApiContract shows that every function uses this connection.

BeforeAll {
    $saved = @{}
    foreach ($name in 'TFE_TOKEN', 'TFE_ADDRESS', 'TFE_HOSTNAME', 'TFE_SSL_SKIP_VERIFY', 'TFE_SYSTEM_ADDRESS', 'TFE_SYSTEM_TOKEN', 'TFE_SCIM_TOKEN') { $saved[$name] = [Environment]::GetEnvironmentVariable($name) }

    # What the last request looked like. The functions in the module stand in for the real commands.
    function Get-Sent([scriptblock]$Call = { Get-TfcAccount }) {
        $sent.Clear()
        $null = & $Call
        $sent[-1]
    }
}

AfterAll {
    foreach ($name in $saved.Keys) { [Environment]::SetEnvironmentVariable($name, $saved[$name]) }
    Remove-Module TerraformCloud -Force -ErrorAction SilentlyContinue
}

Describe 'Connection' {
    BeforeEach {
        foreach ($name in $saved.Keys) { [Environment]::SetEnvironmentVariable($name, $null) }
        $env:TFE_TOKEN = 'token-of-the-environment'
        Import-Module (Join-Path $PSScriptRoot '..' '..' '..' 'Output' 'TerraformCloud' 'TerraformCloud.psd1') -Force
        $sent = [System.Collections.Generic.List[object]]::new()
        & (Get-Module TerraformCloud) {
            $script:connectionRequests = $args[0]
            function script:Invoke-RestMethod {
                param($Uri, $Token, [switch]$AllowUnencryptedAuthentication, [switch]$SkipCertificateCheck, [Parameter(ValueFromRemainingArguments)]$Rest)
                $text = if ($Token) { [System.Net.NetworkCredential]::new('', $Token).Password }
                $connectionRequests.Add([pscustomobject]@{ uri = "$Uri"; token = $text; unencrypted = $AllowUnencryptedAuthentication.IsPresent; unchecked = $SkipCertificateCheck.IsPresent })
            }
        } $sent

        # The file that 'terraform login' writes.
        $file = '{"credentials":{"app.terraform.io":{"token":"token-of-hcp"},"tfe.example.com":{"token":"token-of-tfe"},"localhost:4610":{"token":"token-of-localhost"}}}'
        Mock -ModuleName TerraformCloud Test-Path { $true } -ParameterFilter { "$Path" -like '*credentials.tfrc.json' }
        Mock -ModuleName TerraformCloud Get-Content { $file } -ParameterFilter { "$Path" -like '*credentials.tfrc.json' }
    }

    Context 'Address' {
        It 'TFE_ADDRESS "<address>" and TFE_HOSTNAME "<hostname>" lead to <server>' -ForEach @(
            @{ address = ''; hostname = ''; server = 'https://app.terraform.io' }
            @{ address = 'https://tfe.example.com'; hostname = ''; server = 'https://tfe.example.com' }
            @{ address = 'https://tfe.example.com/'; hostname = ''; server = 'https://tfe.example.com' }
            @{ address = 'https://tfe.example.com/api/v2/'; hostname = ''; server = 'https://tfe.example.com' }
            @{ address = 'https://tfe.example.com:8443'; hostname = ''; server = 'https://tfe.example.com:8443' }
            @{ address = 'tfe.example.com'; hostname = ''; server = 'https://tfe.example.com' }
            @{ address = ''; hostname = 'tfe.example.com'; server = 'https://tfe.example.com' }
            @{ address = ''; hostname = 'app.eu.terraform.io'; server = 'https://app.eu.terraform.io' }
            @{ address = 'https://one.example.com'; hostname = 'two.example.com'; server = 'https://one.example.com' }
        ) {
            $env:TFE_ADDRESS, $env:TFE_HOSTNAME = $address, $hostname
            (Get-Sent).uri | Should -Be "$server/api/v2/account/details"
            (Get-Sent { Get-TfcIPRange }).uri | Should -Be "$server/api/meta/ip-ranges"
        }

        It '<variable> "<value>" is refused' -ForEach @(
            @{ variable = 'TFE_ADDRESS'; value = 'https://tfe.example.com/terraform' }
            @{ variable = 'TFE_ADDRESS'; value = 'https://user@tfe.example.com' }
            @{ variable = 'TFE_ADDRESS'; value = 'ftp://tfe.example.com' }
            @{ variable = 'TFE_HOSTNAME'; value = 'my server' }
        ) {
            [Environment]::SetEnvironmentVariable($variable, $value)
            { Get-TfcAccount } | Should -Throw "*$variable*https://tfe.example.com*"
            $sent.Count | Should -Be 0
        }
    }

    Context 'Token' {
        It 'comes from TFE_TOKEN first' {
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            (Get-Sent).token | Should -Be 'token-of-the-environment'
        }

        It 'comes from the entry of <address> in the file otherwise' -ForEach @(
            @{ address = ''; token = 'token-of-hcp' }
            @{ address = 'https://tfe.example.com'; token = 'token-of-tfe' }
            @{ address = 'http://localhost:4610'; token = 'token-of-localhost' }
        ) {
            $env:TFE_TOKEN, $env:TFE_ADDRESS = $null, $address
            (Get-Sent).token | Should -Be $token
        }

        It 'is the new one when TFE_TOKEN changes' {
            (Get-Sent).token | Should -Be 'token-of-the-environment'
            $env:TFE_TOKEN = 'another-token'
            (Get-Sent).token | Should -Be 'another-token'
            $env:TFE_TOKEN = $null
            (Get-Sent).token | Should -Be 'token-of-hcp'
            $env:TFE_TOKEN = 'another-token'
            (Get-Sent).token | Should -Be 'another-token'
        }

        It 'is read from the file once' {
            $env:TFE_TOKEN = $null
            $null = Get-Sent
            $null = Get-Sent
            Should -Invoke -ModuleName TerraformCloud Get-Content -Times 1 -Exactly
        }

        It 'of another server is never used' {
            $env:TFE_TOKEN, $env:TFE_ADDRESS = $null, 'https://other.example.com'
            { Get-TfcAccount } | Should -Throw '*other.example.com*'
            $sent.Count | Should -Be 0
        }

        It 'is looked up again when the server changes' {
            $env:TFE_TOKEN = $null
            (Get-Sent).token | Should -Be 'token-of-hcp'
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            (Get-Sent).token | Should -Be 'token-of-tfe'
            $env:TFE_ADDRESS = 'https://other.example.com'
            { Get-TfcAccount } | Should -Throw '*other.example.com*'
            $env:TFE_ADDRESS = $null
            (Get-Sent).token | Should -Be 'token-of-hcp'
        }

        It 'that Get-TfcCurrentUser gets goes to the chosen server' {
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            $request = Get-Sent { Get-TfcCurrentUser -UserToken 'token-of-a-user' }
            $request.uri | Should -Be 'https://tfe.example.com/api/v2/account/details'
            $request.token | Should -Be 'token-of-a-user'
        }
    }

    Context 'Encryption' {
        It 'a token goes to <_> without encryption' -ForEach 'http://localhost:4610', 'http://127.0.0.1:4610', 'http://[::1]:4610' {
            $env:TFE_ADDRESS = $_
            $request = Get-Sent
            $request.uri | Should -Be "$_/api/v2/account/details"
            $request.unencrypted | Should -BeTrue
        }

        It 'a token does not go to another computer without encryption' {
            $env:TFE_ADDRESS = 'http://tfe.example.com'
            { Get-TfcAccount } | Should -Throw '*TFE_ADDRESS*https*'
            { Get-TfcCurrentUser -UserToken 'token-of-a-user' } | Should -Throw '*TFE_ADDRESS*https*'
            $sent.Count | Should -Be 0
        }

        It 'is required again after a server on this computer' {
            $env:TFE_ADDRESS = 'http://localhost:4610'
            (Get-Sent).unencrypted | Should -BeTrue
            $env:TFE_ADDRESS = $null
            (Get-Sent).unencrypted | Should -BeFalse
        }

        It 'TFE_SSL_SKIP_VERIFY "<value>" leaves out the check of the certificate: <unchecked>' -ForEach @(
            @{ value = 'true'; unchecked = $true }
            @{ value = '1'; unchecked = $true }
            @{ value = 'false'; unchecked = $false }
            @{ value = '0'; unchecked = $false }
            @{ value = ''; unchecked = $false }
        ) {
            $env:TFE_SSL_SKIP_VERIFY = $value
            (Get-Sent).unchecked | Should -Be $unchecked
        }

        It 'the check of the certificate comes back when TFE_SSL_SKIP_VERIFY is removed' {
            $env:TFE_SSL_SKIP_VERIFY = 'true'
            (Get-Sent).unchecked | Should -BeTrue
            $env:TFE_SSL_SKIP_VERIFY = $null
            (Get-Sent).unchecked | Should -BeFalse
        }
    }

    Context 'System API' {
        BeforeEach { $env:TFE_SYSTEM_TOKEN = 'token-of-the-system' }

        It 'with TFE_ADDRESS "<address>" and TFE_SYSTEM_ADDRESS "<system>" is at <server>' -ForEach @(
            @{ address = 'https://tfe.example.com'; system = ''; server = 'https://tfe.example.com:8443' }
            @{ address = 'https://tfe.example.com:9443'; system = ''; server = 'https://tfe.example.com:8443' }
            @{ address = 'http://localhost:4610'; system = ''; server = 'https://localhost:8443' }
            @{ address = 'https://tfe.example.com'; system = 'https://node-1.example.com:8444/'; server = 'https://node-1.example.com:8444' }
            @{ address = 'https://tfe.example.com'; system = 'https://tfe.example.com/platform/admin'; server = 'https://tfe.example.com/platform/admin' }
            @{ address = 'https://tfe.example.com'; system = 'tfe.example.com/platform/admin/api/v1/'; server = 'https://tfe.example.com/platform/admin' }
            @{ address = ''; system = 'https://tfe.example.com:8443/api/v1'; server = 'https://tfe.example.com:8443' }
        ) {
            $env:TFE_ADDRESS, $env:TFE_SYSTEM_ADDRESS = $address, $system
            (Get-Sent { Get-TfcSystemNode }).uri | Should -Be "$server/api/v1/nodes"
        }

        It 'TFE_SYSTEM_ADDRESS "<_>" is refused' -ForEach 'https://tfe.example.com/other', 'https://user@tfe.example.com', 'http://tfe.example.com:8443' {
            $env:TFE_SYSTEM_ADDRESS = $_
            { Get-TfcSystemNode } | Should -Throw '*TFE_SYSTEM_ADDRESS*'
            $sent.Count | Should -Be 0
        }

        It 'needs the address of a server' {
            { Get-TfcSystemNode } | Should -Throw '*TFE_ADDRESS*'
            $env:TFE_SYSTEM_ADDRESS = 'https://tfe.example.com:8443'
            { Get-TfcSystemReadiness } | Should -Throw '*TFE_ADDRESS*'
            $sent.Count | Should -Be 0
        }

        It 'and the other API each get only their own token' {
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            (Get-Sent { Get-TfcSystemNode }).token | Should -Be 'token-of-the-system'
            (Get-Sent).token | Should -Be 'token-of-the-environment'

            $env:TFE_SYSTEM_TOKEN = $null
            { Get-TfcSystemNode } | Should -Throw '*tfectl admin api-token generate*'
            $sent.Count | Should -Be 1
        }

        It 'shows whether one node is ready without any token' {
            $env:TFE_ADDRESS, $env:TFE_SYSTEM_TOKEN = 'https://tfe.example.com', $null
            $request = Get-Sent { Get-TfcSystemReadiness }
            $request.uri | Should -Be 'https://tfe.example.com/api/v1/health/readiness'
            $request.token | Should -BeNullOrEmpty
        }

        It 'is used without encryption only on this computer' {
            $env:TFE_ADDRESS, $env:TFE_SYSTEM_ADDRESS = 'https://tfe.example.com', 'http://localhost:4611'
            (Get-Sent { Get-TfcSystemNode }).unencrypted | Should -BeTrue
            (Get-Sent).unencrypted | Should -BeFalse

            $env:TFE_ADDRESS, $env:TFE_SYSTEM_ADDRESS = 'http://localhost:4610', $null
            (Get-Sent { Get-TfcSystemNode }).unencrypted | Should -BeFalse
        }

        It 'answers <status> with <text>: <expected>' -ForEach @(
            @{ status = 503; text = '[{"node":"a","status":"OK"},{"node":"b","status":"ERROR"}]'; expected = 'OK,ERROR' }
            @{ status = 503; text = '{"errors":[{"detail":"no database"}]}'; expected = '*no database*(HTTP ServiceUnavailable)' }
            @{ status = 503; text = 'proxy error'; expected = '*(HTTP ServiceUnavailable)' }
            @{ status = 500; text = '{"status":"ERROR"}'; expected = '*(HTTP InternalServerError)' }
        ) {
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            & (Get-Module TerraformCloud) {
                $script:failure = $args[0]
                function script:Invoke-RestMethod {
                    $response = [System.Net.Http.HttpResponseMessage]::new($failure.status)
                    $record = [System.Management.Automation.ErrorRecord]::new([Microsoft.PowerShell.Commands.HttpResponseException]::new('failed', $response), 'x', 'InvalidOperation', $null)
                    $record.ErrorDetails = [System.Management.Automation.ErrorDetails]::new($failure.text)
                    throw $record
                }
            } @{ status = $status; text = $text }

            if ($expected -like '`**') { { Get-TfcSystemReadiness -AllNodes } | Should -Throw $expected }
            else { (Get-TfcSystemReadiness -AllNodes).status -join ',' | Should -Be $expected }
        }
    }

    Context 'SCIM' {
        BeforeEach { $env:TFE_SCIM_TOKEN = 'token-of-the-identity-provider' }

        It 'with TFE_ADDRESS "<address>" and the configuration "<id>" is at <uri>' -ForEach @(
            @{ address = ''; id = 'scimconf-1'; uri = 'https://app.terraform.io/scim/v2/scimconf-1/Users' }
            @{ address = 'https://app.eu.terraform.io'; id = 'scimconf-1'; uri = 'https://app.eu.terraform.io/scim/v2/scimconf-1/Users' }
            @{ address = 'https://tfe.example.com'; id = ''; uri = 'https://tfe.example.com/scim/v2/Users' }
            @{ address = 'http://localhost:4610'; id = ''; uri = 'http://localhost:4610/scim/v2/Users' }
        ) {
            $env:TFE_ADDRESS = $address
            (Get-Sent { Get-TfcSCIMUser -SCIMConfigurationId $id }).uri | Should -Be $uri
        }

        It 'needs the configuration in HCP Terraform' {
            { Get-TfcSCIMGroup } | Should -Throw '*-SCIMConfigurationId*'
            $sent.Count | Should -Be 0
        }

        It 'and the other API each get only their own token' {
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            (Get-Sent { Get-TfcSCIMUser }).token | Should -Be 'token-of-the-identity-provider'
            (Get-Sent { Get-TfcSCIMUser -AllPages }).token | Should -Be 'token-of-the-identity-provider'
            (Get-Sent).token | Should -Be 'token-of-the-environment'

            $env:TFE_SCIM_TOKEN = $null
            { Get-TfcSCIMUser } | Should -Throw '*New-TfcSCIMToken*'
            $sent.Count | Should -Be 1
        }

        It 'gets all pages of <total> users with the requests <starts>' -ForEach @(
            @{ total = 5; starts = 1, 3, 5 }
            @{ total = 4; starts = 1, 3 }
            @{ total = 0; starts = , 1 }
        ) {
            $env:TFE_ADDRESS = 'https://tfe.example.com'
            & (Get-Module TerraformCloud) {
                $script:users = $args[0]
                # A server that gives two users at most, whatever the request asks for.
                function script:Invoke-RestMethod {
                    param($Uri, [Parameter(ValueFromRemainingArguments)]$Rest)
                    $connectionRequests.Add([pscustomobject]@{ uri = "$Uri" })
                    $start = [int]([regex]::Match($Uri, 'startIndex=(\d+)').Groups[1].Value)
                    # An answer without users may leave out Resources.
                    if ($start -gt $users) { return [pscustomobject]@{ totalResults = $users } }
                    [pscustomobject]@{ totalResults = $users; Resources = @($start..[math]::Min($start + 1, $users) | ForEach-Object { [pscustomobject]@{ id = "u-$_" } }) }
                }
            } $total

            $answer = Get-TfcSCIMUser -AllPages

            $answer.totalResults | Should -Be $total
            @($answer.Resources).Count | Should -Be $total
            $sent.uri | Should -Be @($starts | ForEach-Object { "https://tfe.example.com/scim/v2/Users?count=200&startIndex=$_" })
            (Get-Sent { Get-TfcSCIMGroup -WithoutMembers -AllPages }).uri | Should -BeLike 'https://tfe.example.com/scim/v2/Groups[?]excludedAttributes=members&count=200&startIndex=*'
        }
    }
}
