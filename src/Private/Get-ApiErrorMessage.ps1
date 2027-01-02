<#
.SYNOPSIS
    Gets the message of a failed request with the reason that the service gave
.DESCRIPTION
    The message of PowerShell only has the status, such as 422 (Unprocessable Entity). The reason is in the text of the answer.
#>
function Get-ApiErrorMessage {
    [OutputType([string])]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.ErrorRecord]$ErrorRecord
    )

    $message = $ErrorRecord.Exception.Message
    if (-not $ErrorRecord.ErrorDetails.Message) { return $message }

    try { $answer = ConvertFrom-Json $ErrorRecord.ErrorDetails.Message }
    catch { return $message }

    # The answers for identity providers are an error themselves, without a list.
    $reasons = foreach ($item in $(if ($answer.errors) { $answer.errors } elseif ($answer.detail) { $answer })) {
        $reason = [string]$(if ($item -is [string]) { $item } elseif ($item.detail) { $item.detail } else { $item.title })

        # Many answers only repeat the status, such as "not found".
        if ($reason -and -not $message.Contains($reason, [StringComparison]::OrdinalIgnoreCase)) { $reason.TrimEnd('.') }
    }

    if (-not $reasons) { return $message }
    return "$message $(($reasons | Select-Object -Unique) -join '; ')"
}
