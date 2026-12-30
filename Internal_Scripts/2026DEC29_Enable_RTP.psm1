# Script modifies the register for system-wide RTP (Real-Time Protection) settings in Windows Defender using PowerShell
# DwordValue 1 disables RTP, DwordValue 0 enables RTP.

# Lines 5-10 define the Enable-RTP function, which takes an optional parameter $DwordValue (defaulting to 0) to set the registry value for disabling or enabling RTP.
function Enable-RTP {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [ValidateRange(0,1)]
        [int]$DwordValue = 0
    )

# Lines 13-25 define the registry path and value name for RTP settings, check if the registry path exists, create it if it doesn't, and set the registry value based on the provided $DwordValue.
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
# Lines 27-30 return a custom object containing the registry path, value name, and the value that was set.
        [pscustomobject]@{
            RegistryPath = $RegistryPath
            ValueName    = $ValueName
            Value        = $DwordValue
        }
    }
}

# Line 36 exports the Enable-RTP function so it can be used when the module is imported.
Export-ModuleMember -Function Enable-RTP