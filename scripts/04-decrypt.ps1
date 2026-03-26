chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // CRASH LOG DECRYPTION"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR CRASH LOG DECRYPTION MODULE" -ForegroundColor Magenta
Write-Host "  Decrypting Epic Games encrypted crash telemetry..." -ForegroundColor DarkMagenta
Write-Host "  ================================================================" -ForegroundColor DarkMagenta
Write-Host ""
Start-Sleep -Seconds 2

$decoded = @(
    "CRASH: FortniteClient-Win64-Shipping.exe at frame 184729",
    "FATAL: GPU device lost during Present() call",
    "ERROR: EasyAntiCheat integrity check failed module hash mismatch",
    "WARN: Texture pool exceeded VRAM budget by 1.2GB",
    "CRASH: Unhandled exception in UE5 garbage collector thread",
    "FATAL: D3D11 context was destroyed while commands pending",
    "ERROR: Audio thread deadlock detected (Wwise middleware)",
    "WARN: Network socket timeout to matchmaking server",
    "CRASH: Physics simulation NaN propagation in world tick",
    "FATAL: Shader permutation 0x4F2A not found in cache",
    "ERROR: Steam overlay hook conflict with EAC",
    "CRASH: Out of memory allocating 2GB for level streaming",
    "WARN: Frame time spike 847ms (expected <16ms)",
    "FATAL: Kernel driver vgk.sys returned STATUS_ACCESS_DENIED",
    "ERROR: Save game file corrupted (CRC32 mismatch)"
)

$blockNum = 0
while ($true) {
    $blockNum++
    Write-Host "  --- Block #$blockNum | AES-256-CBC ---" -ForegroundColor DarkMagenta

    # Show encrypted data scrolling
    $lines = Get-Random -Minimum 4 -Maximum 8
    for ($i = 0; $i -lt $lines; $i++) {
        $encrypted = -join ((1..60) | ForEach-Object { "{0:X2}" -f (Get-Random -Maximum 256) })
        # Show encrypted first
        Write-Host "  ENC: $encrypted" -ForegroundColor DarkGray
        Start-Sleep -Milliseconds (Get-Random -Minimum 30 -Maximum 100)
    }

    # "Decrypting" animation
    Write-Host -NoNewline "  DECRYPTING " -ForegroundColor Yellow
    for ($i = 0; $i -lt 15; $i++) {
        $chars = @('.', 'o', 'O', '0', '@', '#')
        Write-Host -NoNewline $chars[(Get-Random -Maximum $chars.Count)] -ForegroundColor Yellow
        Start-Sleep -Milliseconds 80
    }
    Write-Host " OK" -ForegroundColor Green

    # Show decoded message
    $msg = $decoded[(Get-Random -Maximum $decoded.Count)]
    $severity = if ($msg -match "^CRASH") { "Red" } elseif ($msg -match "^FATAL") { "Red" } elseif ($msg -match "^ERROR") { "Yellow" } else { "DarkYellow" }
    Write-Host "  DEC: $msg" -ForegroundColor $severity
    Write-Host ""

    Start-Sleep -Milliseconds (Get-Random -Minimum 200 -Maximum 800)
}
