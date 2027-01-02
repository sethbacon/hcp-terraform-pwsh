<#
.SYNOPSIS
    Creates a new policy
.DESCRIPTION
    Creates a Sentinel or OPA policy for compliance enforcement
.PARAMETER OrganizationName
    The organization name
.PARAMETER Name
    The policy name
.PARAMETER Description
    Optional policy description
.PARAMETER Kind
    Policy kind: sentinel, opa or tfpolicy
.PARAMETER EnforcementLevel
    Enforcement level. For sentinel: advisory, soft-mandatory or hard-mandatory. For opa: advisory or mandatory. For
    tfpolicy: advisory, mandatory or mandatory_overridable
.PARAMETER PolicyCode
    The policy code content
.PARAMETER Query
    The query that returns the violations, such as data.terraform.deny. Only for the kind opa, which needs one
.PARAMETER PolicySetIds
    The IDs of the policy sets that get the policy
.EXAMPLE
    New-TfcPolicy -OrganizationName "my-org" -Name "require-tags" -Kind "sentinel" -EnforcementLevel "soft-mandatory" -PolicyCode $code
.EXAMPLE
    New-TfcPolicy -OrganizationName "my-org" -Name "no-public-buckets" -Kind "opa" -EnforcementLevel "mandatory" -Query "data.terraform.deny" -PolicyCode (Get-Content "./policy.rego" -Raw)
.OUTPUTS
    PSCustomObject representing the created policy
#>
function New-TfcPolicy {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$OrganizationName,
        [Parameter(Mandatory = $true)]
        [string]$Name,
        [Parameter(Mandatory = $false)]
        [string]$Description,
        [Parameter(Mandatory = $true)]
        [ValidateSet("sentinel", "opa", "tfpolicy")]
        [string]$Kind,
        [Parameter(Mandatory = $true)]
        [ValidateSet("advisory", "soft-mandatory", "hard-mandatory", "mandatory", "mandatory_overridable")]
        [string]$EnforcementLevel,
        [Parameter(Mandatory = $true)]
        [string]$PolicyCode,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateNotNull()]
        [string[]]$PolicySetIds
    )

    Initialize-TfcConnection

    $body = @{
        data = @{
            type = "policies"
            attributes = @{
                name = $Name
                kind = $Kind
                "enforcement-level" = $EnforcementLevel
            }
        }
    }

    if ($Description) {
        $body.data.attributes.description = $Description
    }
    if ($Query) {
        $body.data.attributes.query = $Query
    }

    $relationships = ConvertTo-IdRelationship -Parameters $PSBoundParameters -Names @{ PolicySetIds = 'policy-sets', 'policy-sets' }
    if ($relationships.Count -gt 0) { $body.data.relationships = $relationships }

    $jsonBody = $body | ConvertTo-Json -Depth 10

    if ($PSCmdlet.ShouldProcess("Policy '$Name'", "Create")) {
        Write-Verbose "Creating policy: $Name in organization $OrganizationName"
        $policy = Invoke-TfcApi -Uri "/organizations/$OrganizationName/policies" -Method POST -Body $jsonBody

        Invoke-TfcPolicyUpload -PolicyId $policy.data.id -PolicyCode $PolicyCode -Confirm:$false

        return $policy
    }
}
