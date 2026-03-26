chcp 437 | Out-Null
Add-Type -AssemblyName System.Windows.Forms

$errors = @(
    @{Title="CRITICAL: GPU TDR Timeout"; Msg="Display driver nvlddmkm stopped responding.`n`nError: DXGI_ERROR_DEVICE_REMOVED`nDriver: NVIDIA v560.94`nTDR Delay: 2847ms (limit: 2000ms)`n`nCorrelation ID: {$(New-Guid)}"},
    @{Title="EasyAntiCheat Integrity Failure"; Msg="Module integrity check failed.`n`nModule: EasyAntiCheat.sys`nExpected hash: $((-join ((48..57)+(65..70) | Get-Random -Count 32 | ForEach-Object {[char]$_})))`nActual hash:   $((-join ((48..57)+(65..70) | Get-Random -Count 32 | ForEach-Object {[char]$_})))`n`nGame will not launch until resolved."},
    @{Title="Memory Allocation Failure"; Msg="FortniteClient-Win64-Shipping.exe`n`nFailed to allocate $(Get-Random -Min 1 -Max 4)GB for texture pool.`nVRAM fragmentation: $(Get-Random -Min 40 -Max 89)%`n`nReduce graphics settings or close background apps."},
    @{Title="Shader Compilation Fatal Error"; Msg="Internal compiler error X4502`n`nShader: BasePassPixelShader_P$(Get-Random -Min 100 -Max 999)`nLine: $(Get-Random -Min 1000 -Max 9999)`nInstruction count: $(Get-Random -Min 70000 -Max 99999)/65536`n`nShader cache corruption detected."},
    @{Title="DirectX Device Lost"; Msg="HRESULT: 0x887A0005`n`nThe GPU device was removed during rendering.`nThis typically indicates a driver crash.`n`nCall Stack:`n dxgi.dll!Present+0x$('{0:X}' -f (Get-Random -Min 256 -Max 4096))`n d3d11.dll!Flush+0x$('{0:X}' -f (Get-Random -Min 256 -Max 4096))`n FortniteClient+0x$('{0:X}' -f (Get-Random -Min 65536 -Max 1048576))"},
    @{Title="Kernel Fault Detected"; Msg="ZBBR intercepted a kernel-level fault.`n`nBug Check: 0x$('{0:X8}' -f (Get-Random))`nFaulting Module: nvlddmkm.sys+0x$('{0:X}' -f (Get-Random -Min 4096 -Max 1048576))`nIRQL: DISPATCH_LEVEL`n`nThis fault would have caused a BSOD.`nZBBR contained it to the game process."},
    @{Title="Network Authentication Error"; Msg="Failed to authenticate with Epic Games services.`n`nEndpoint: account-public-service-prod.ol.epicgames.com`nHTTP Status: $(Get-Random -Min 500 -Max 599)`nOAuth Error: invalid_grant`n`nOnline features unavailable."},
    @{Title="ZBBR Analysis Update"; Msg="Root cause probability updated:`n`n GPU Driver:    $(Get-Random -Min 85 -Max 97)% (CONFIRMED)`n Anti-Cheat:    $(Get-Random -Min 5 -Max 15)% (contributing)`n Memory:        $(Get-Random -Min 1 -Max 5)% (symptom)`n`nEstimated repair time: $(Get-Random -Min 15 -Max 45) minutes"}
)

Start-Sleep -Seconds (Get-Random -Minimum 20 -Maximum 40)

$shown = @()
while ($shown.Count -lt $errors.Count) {
    $idx = Get-Random -Maximum $errors.Count
    if ($shown -contains $idx) { continue }
    $shown += $idx
    $err = $errors[$idx]
    [System.Windows.Forms.MessageBox]::Show($err.Msg, $err.Title,
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error) | Out-Null
    Start-Sleep -Seconds (Get-Random -Minimum 10 -Maximum 30)
}

while ($true) {
    Start-Sleep -Seconds (Get-Random -Minimum 25 -Maximum 50)
    $err = $errors[(Get-Random -Maximum $errors.Count)]
    [System.Windows.Forms.MessageBox]::Show($err.Msg, $err.Title,
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error) | Out-Null
}
