chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // KERNEL SIGNAL TRACER"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR KERNEL SIGNAL TRACER" -ForegroundColor Yellow
Write-Host "  Tracing crash signal propagation through system layers..." -ForegroundColor DarkYellow
Write-Host "  ================================================================" -ForegroundColor DarkYellow
Write-Host ""
Start-Sleep -Seconds 2

$layers = @(
    @{Name="USER MODE"; Depth=0; Color="Green"},
    @{Name="WIN32 API"; Depth=1; Color="Green"},
    @{Name="NT SUBSYSTEM"; Depth=2; Color="Cyan"},
    @{Name="EXECUTIVE"; Depth=3; Color="Cyan"},
    @{Name="I/O MANAGER"; Depth=4; Color="Yellow"},
    @{Name="HAL"; Depth=5; Color="Yellow"},
    @{Name="KERNEL"; Depth=6; Color="Red"},
    @{Name="RING 0 / DRIVERS"; Depth=7; Color="Red"}
)

$signals = @(
    "IRQ dispatch to EasyAntiCheat.sys",
    "DPC callback from nvlddmkm.sys",
    "APC queued for FortniteClient.exe",
    "Page fault forwarded to memory manager",
    "I/O completion routed to miniport driver",
    "Exception propagated from GPU scheduler",
    "Timer expiry in DirectX kernel subsystem",
    "Interrupt storm from audio controller",
    "Context switch blocked by anti-cheat lock",
    "TDR timeout signal from display driver",
    "Pool allocation failure in tagged pool 'Epic'",
    "Mutex deadlock detected in object manager"
)

$traceNum = 0
while ($true) {
    $traceNum++
    $signal = $signals[(Get-Random -Maximum $signals.Count)]
    $startLayer = Get-Random -Maximum 3
    $endLayer = Get-Random -Minimum 4 -Maximum $layers.Count

    Write-Host "  ================================================================" -ForegroundColor DarkGray
    Write-Host "  TRACE #$traceNum : $signal" -ForegroundColor White
    Write-Host ""

    # Animate signal going down through layers
    for ($i = $startLayer; $i -le $endLayer; $i++) {
        $layer = $layers[$i]
        $indent = "  " + ("    " * $layer.Depth)
        $arrow = if ($i -lt $endLayer) { " |" } else { " X" }
        $pipe = "    " * $layer.Depth

        # Show the node lighting up
        Write-Host -NoNewline "$indent" -ForegroundColor DarkGray
        Write-Host -NoNewline "[" -ForegroundColor DarkGray
        Write-Host -NoNewline "$($layer.Name)" -ForegroundColor $layer.Color
        Write-Host -NoNewline "]" -ForegroundColor DarkGray

        $latency = Get-Random -Minimum 1 -Maximum 500
        if ($latency -gt 200) {
            Write-Host " ${latency}us SLOW" -ForegroundColor Red
        } elseif ($latency -gt 50) {
            Write-Host " ${latency}us" -ForegroundColor Yellow
        } else {
            Write-Host " ${latency}us" -ForegroundColor DarkGreen
        }

        if ($i -lt $endLayer) {
            Write-Host "  $pipe    |" -ForegroundColor DarkGray
            Write-Host "  $pipe    v" -ForegroundColor DarkGray
        }

        Start-Sleep -Milliseconds (Get-Random -Minimum 100 -Maximum 400)
    }

    # Result
    if ((Get-Random -Maximum 100) -lt 30) {
        Write-Host ""
        Write-Host "  >> SIGNAL TRAPPED: Crash originated at $($layers[$endLayer].Name) layer" -ForegroundColor Red
        Write-Host "  >> Correlating with crash dump timeline..." -ForegroundColor Yellow
    } else {
        Write-Host ""
        Write-Host "  >> Signal propagated normally through $($endLayer - $startLayer + 1) layers" -ForegroundColor DarkGreen
    }

    Write-Host ""
    Start-Sleep -Seconds (Get-Random -Minimum 1 -Maximum 3)
}
