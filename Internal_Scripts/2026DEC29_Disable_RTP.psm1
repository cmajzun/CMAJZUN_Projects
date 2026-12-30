# Script modifies the register for system-wide RTP (Real-Time Protection) settings in Windows Defender using PowerShell
# Modify lines 4 through 6 to select the register you want to change.
# DwordValue 1 disables RTP, DwordValue 0 enables RTP.

function Disable-RTP {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [ValidateRange(0,1)]
        [int]$DwordValue = 1
    )

    $RegistryPath = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection'
    $ValueName = 'DisableRealtimeMonitoring'

    if ($PSCmdlet.ShouldProcess($RegistryPath, "Set $ValueName to $DwordValue")) {
        if (-not (Test-Path -LiteralPath $RegistryPath)) {
            New-Item -Path $RegistryPath -Force | Out-Null
        }

        Set-ItemProperty `
            -LiteralPath $RegistryPath `
            -Name $ValueName `
            -Value $DwordValue `
            -Force

        [pscustomobject]@{
            RegistryPath = $RegistryPath
            ValueName    = $ValueName
            Value        = $DwordValue
        }
    }
}

Export-ModuleMember -Function Disable-RTP