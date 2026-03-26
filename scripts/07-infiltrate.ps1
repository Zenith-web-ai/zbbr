chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // DEEP SYSTEM INFILTRATOR"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR DEEP SYSTEM INFILTRATOR" -ForegroundColor Red
Write-Host "  Penetrating system protection layers to reach crash origin..." -ForegroundColor DarkRed
Write-Host "  ================================================================" -ForegroundColor DarkRed
Write-Host ""
Start-Sleep -Seconds 2

$targets = @(
    @{Name="Windows Security Center"; Level="Ring 3"},
    @{Name="NT Kernel Executive"; Level="Ring 0"},
    @{Name="Hardware Abstraction Layer"; Level="Ring -1"},
    @{Name="GPU Command Processor"; Level="Device"},
    @{Name="EasyAntiCheat Kernel Module"; Level="Ring 0"},
    @{Name="DirectX Graphics Kernel"; Level="Ring 0"},
    @{Name="NVIDIA Display Driver Stack"; Level="Ring 0"},
    @{Name="Memory Manager Subsystem"; Level="Ring 0"},
    @{Name="I/O Request Packet Handler"; Level="Ring 0"},
    @{Name="Interrupt Descriptor Table"; Level="Ring -1"},
    @{Name="System Service Dispatch Table"; Level="Ring 0"},
    @{Name="PatchGuard Integrity Monitor"; Level="Ring 0"}
)

while ($true) {
    $target = $targets[(Get-Random -Maximum $targets.Count)]

    Write-Host "  ================================================================" -ForegroundColor DarkGray
    Write-Host "  TARGET: $($target.Name) [$($target.Level)]" -ForegroundColor White
    Write-Host ""

    # Phase 1: Bypassing
    Write-Host -NoNewline "  [1/4] Bypassing protection " -ForegroundColor DarkYellow
    $bypassSteps = Get-Random -Minimum 8 -Maximum 20
    for ($i = 0; $i -lt $bypassSteps; $i++) {
        Write-Host -NoNewline "." -ForegroundColor Yellow
        Start-Sleep -Milliseconds (Get-Random -Minimum 50 -Maximum 200)
    }
    if ((Get-Random -Maximum 100) -lt 15) {
        Write-Host " BLOCKED (retrying)" -ForegroundColor Red
        Start-Sleep -Milliseconds 500
        Write-Host -NoNewline "  [1/4] Alternate route " -ForegroundColor DarkYellow
        for ($i = 0; $i -lt 10; $i++) {
            Write-Host -NoNewline "." -ForegroundColor Yellow
            Start-Sleep -Milliseconds 100
        }
    }
    Write-Host " OK" -ForegroundColor Green

    # Phase 2: Attaching
    Write-Host -NoNewline "  [2/4] Attaching debugger " -ForegroundColor DarkCyan
    for ($i = 0; $i -lt 12; $i++) {
        Write-Host -NoNewline "." -ForegroundColor Cyan
        Start-Sleep -Milliseconds (Get-Random -Minimum 50 -Maximum 150)
    }
    Write-Host " OK" -ForegroundColor Green

    # Phase 3: Reading
    Write-Host -NoNewline "  [3/4] Reading internal state " -ForegroundColor DarkCyan
    for ($i = 0; $i -lt 15; $i++) {
        Write-Host -NoNewline "." -ForegroundColor Cyan
        Start-Sleep -Milliseconds (Get-Random -Minimum 30 -Maximum 100)
    }
    Write-Host " OK" -ForegroundColor Green

    # Phase 4: Analysis
    Write-Host -NoNewline "  [4/4] Analyzing fault vectors " -ForegroundColor DarkCyan
    for ($i = 0; $i -lt 10; $i++) {
        Write-Host -NoNewline "." -ForegroundColor Cyan
        Start-Sleep -Milliseconds (Get-Random -Minimum 80 -Maximum 200)
    }

    $roll = Get-Random -Maximum 100
    if ($roll -lt 20) {
        Write-Host " FAULT FOUND!" -ForegroundColor Red
        Write-Host ""
        Write-Host "  >> $($target.Name) contains corrupted state" -ForegroundColor Red
        Write-Host "  >> This is a contributing factor to Fortnite crashes" -ForegroundColor Yellow
        Write-Host "  >> Flagging for repair sequence..." -ForegroundColor Yellow
    } elseif ($roll -lt 40) {
        Write-Host " SUSPICIOUS" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  >> Anomalous behavior detected but not conclusive" -ForegroundColor Yellow
        Write-Host "  >> Adding to watchlist for next scan cycle..." -ForegroundColor DarkYellow
    } else {
        Write-Host " CLEAN" -ForegroundColor Green
        Write-Host ""
        Write-Host "  >> No fault vectors found in this component" -ForegroundColor DarkGreen
    }

    Write-Host ""
    Start-Sleep -Seconds (Get-Random -Minimum 2 -Maximum 5)
}
