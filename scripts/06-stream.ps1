chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // BINARY STREAM DECODER"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR BINARY STREAM DECODER" -ForegroundColor Green
Write-Host "  Real-time game memory stream analysis..." -ForegroundColor DarkGreen
Write-Host "  ================================================================" -ForegroundColor DarkGreen
Write-Host ""
Start-Sleep -Seconds 1

$discoveries = @(
    "Player position data: X=2847.3 Y=-1923.7 Z=142.0",
    "Weapon loadout: AR(30/30) Shotgun(5/5) SMG(24/30)",
    "Match state: LOADING -> IN_PROGRESS",
    "Server tick rate: 30Hz (expected 60Hz) ** DEGRADED **",
    "Anti-cheat heartbeat: LAST_SEEN 47s ago ** STALE **",
    "Shader compilation queue: 847 pending (bottleneck!)",
    "VRAM allocation: 7.2GB / 8.0GB ** NEAR LIMIT **",
    "Physics substep count: 12 (expected 4) ** OVERLOADED **",
    "Audio channels active: 127/128 ** NEAR LIMIT **",
    "Network RTT to server: 287ms ** HIGH LATENCY **",
    "Garbage collector pause: 180ms ** FRAME STUTTER **",
    "Texture streaming pool: 2.8GB evictions this session",
    "Blueprint VM instruction count: 48291/50000 per frame",
    "Particle system: 12847 active particles (GPU bottleneck)",
    "Crash signature match: UE-CrashReport-2026-03-26-#4728"
)

while ($true) {
    # Binary rain phase
    $binaryLines = Get-Random -Minimum 3 -Maximum 8
    for ($i = 0; $i -lt $binaryLines; $i++) {
        $binary = -join ((1..80) | ForEach-Object { @('0','1')[(Get-Random -Maximum 2)] })
        $color = @("DarkGreen", "Green", "DarkGreen")[(Get-Random -Maximum 3)]
        Write-Host "  $binary" -ForegroundColor $color
        Start-Sleep -Milliseconds (Get-Random -Minimum 20 -Maximum 60)
    }

    # Decode moment
    Write-Host -NoNewline "  DECODE >> " -ForegroundColor Cyan
    $discovery = $discoveries[(Get-Random -Maximum $discoveries.Count)]

    # Type it out character by character
    foreach ($char in $discovery.ToCharArray()) {
        $c = if ($discovery -match "\*\*") { "Yellow" } else { "White" }
        Write-Host -NoNewline $char -ForegroundColor $c
        Start-Sleep -Milliseconds (Get-Random -Minimum 5 -Maximum 25)
    }
    Write-Host ""

    Start-Sleep -Milliseconds (Get-Random -Minimum 100 -Maximum 500)
}
