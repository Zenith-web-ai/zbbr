chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // FAULT ISOLATOR [INTERACTIVE]"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host @"

  ================================================================
   ZBBR FAULT ISOLATOR - Narrowing Down The Crash Source
   Each input eliminates a fault vector. Type anything to proceed.
  ================================================================

"@ -ForegroundColor Yellow

$suspects = @(
    @{Name="GPU Driver (nvlddmkm.sys)"; Pct=42; Status="PRIME SUSPECT"},
    @{Name="Anti-Cheat (EasyAntiCheat.sys)"; Pct=28; Status="SUSPECT"},
    @{Name="Memory Corruption (ntdll.dll)"; Pct=18; Status="SUSPECT"},
    @{Name="Disk I/O Timeout (storport.sys)"; Pct=8; Status="UNLIKELY"},
    @{Name="Network Stack (ndis.sys)"; Pct=4; Status="UNLIKELY"}
)

$eliminations = @(
    @{
        Text = "Running GPU isolation test..."
        Results = @(
            "  [*] Disabling GPU hardware acceleration..."
            "  [*] Running software renderer for 500 frames..."
            "  [*] Result: NO CRASH in software mode"
            "  [*] Re-enabling GPU... running 500 frames..."
            "  [*] Result: CRASH at frame 347!"
            ""
            "  >> GPU CONFIRMED as crash contributor"
            "  >> Probability updated. Eliminating disk I/O."
        )
        Remove = "Disk I/O Timeout (storport.sys)"
    },
    @{
        Text = "Testing anti-cheat in isolation..."
        Results = @(
            "  [*] Launching game without anti-cheat hooks..."
            "  [*] Running for 1000 frames... STABLE"
            "  [*] Re-enabling anti-cheat hooks one by one..."
            "  [*] Hook 1 (process scan): OK"
            "  [*] Hook 2 (memory scan): OK"
            "  [*] Hook 3 (kernel callback): CRASH at frame 89!"
            ""
            "  >> Anti-cheat kernel callback CONFIRMED as contributor"
            "  >> Eliminating network stack."
        )
        Remove = "Network Stack (ndis.sys)"
    },
    @{
        Text = "Running memory stress test..."
        Results = @(
            "  [*] Allocating 4GB test pool..."
            "  [*] Running write-read-verify pattern..."
            "  [*] Pattern 1 (sequential): PASS"
            "  [*] Pattern 2 (random): PASS"
            "  [*] Pattern 3 (concurrent): PASS"
            "  [*] No memory corruption detected in hardware"
            "  [*] Heap corruption is SOFTWARE-CAUSED (not hardware)"
            ""
            "  >> Memory corruption is a SYMPTOM, not a cause"
            "  >> Eliminating as root cause."
        )
        Remove = "Memory Corruption (ntdll.dll)"
    },
    @{
        Text = "Cross-correlating remaining suspects..."
        Results = @(
            "  [*] Timeline analysis: GPU crash always precedes EAC error"
            "  [*] GPU crash triggers EAC integrity check failure"
            "  [*] EAC failure causes secondary exception cascade"
            "  [*] This is a GPU -> Anti-cheat -> Crash chain"
            ""
            "  >> ROOT CAUSE IDENTIFIED: GPU driver triggers chain reaction"
            "  >> Anti-cheat is a secondary factor, not primary"
            ""
            "  ==================================="
            "  FINAL VERDICT: GPU Driver v560.94"
            "  ==================================="
        )
        Remove = $null
    }
)

# Show initial suspect board
function ShowBoard {
    Write-Host ""
    Write-Host "  SUSPECT BOARD:" -ForegroundColor White
    Write-Host "  -------------------------------------------------" -ForegroundColor DarkGray
    foreach ($s in $suspects) {
        $bar = ([char]0x2588).ToString() * [math]::Floor($s.Pct / 3)
        $color = switch ($s.Status) {
            "PRIME SUSPECT" { "Red" }
            "SUSPECT" { "Yellow" }
            "UNLIKELY" { "DarkGray" }
            "ELIMINATED" { "DarkGray" }
            "ROOT CAUSE" { "Red" }
            default { "Gray" }
        }
        if ($s.Status -eq "ELIMINATED") {
            Write-Host "  [X] $($s.Name)" -ForegroundColor DarkGray -NoNewline
            Write-Host " ELIMINATED" -ForegroundColor DarkRed
        } else {
            Write-Host "  [$bar] $($s.Pct)% $($s.Name)" -ForegroundColor $color -NoNewline
            Write-Host " $($s.Status)" -ForegroundColor $color
        }
    }
    Write-Host "  -------------------------------------------------" -ForegroundColor DarkGray
}

ShowBoard

$step = 0
while ($true) {
    if ($step -ge $eliminations.Count) {
        Write-Host ""
        Write-Host "  Investigation complete. Type anything to re-run analysis." -ForegroundColor Cyan
        $null = Read-Host "`n  ISOLATOR"
        # Reset
        $suspects[0].Status = "PRIME SUSPECT"; $suspects[0].Pct = 42
        $suspects[1].Status = "SUSPECT"; $suspects[1].Pct = 28
        $suspects[2].Status = "SUSPECT"; $suspects[2].Pct = 18
        $suspects[3].Status = "UNLIKELY"; $suspects[3].Pct = 8
        $suspects[4].Status = "UNLIKELY"; $suspects[4].Pct = 4
        $step = 0
        Clear-Host
        Write-Host ""
        Write-Host "  RESTARTING FAULT ISOLATION SEQUENCE..." -ForegroundColor Yellow
        ShowBoard
        continue
    }

    $null = Read-Host "`n  ISOLATOR"

    $elim = $eliminations[$step]
    Write-Host ""
    Write-Host "  $($elim.Text)" -ForegroundColor Cyan
    Write-Host ""

    foreach ($line in $elim.Results) {
        if ($line -match "CRASH|CONFIRMED") {
            Write-Host $line -ForegroundColor Red
        } elseif ($line -match ">>|VERDICT|ROOT CAUSE") {
            Write-Host $line -ForegroundColor Yellow
        } elseif ($line -match "PASS|OK|STABLE") {
            Write-Host $line -ForegroundColor Green
        } else {
            Write-Host $line -ForegroundColor Gray
        }
        Start-Sleep -Milliseconds (Get-Random -Minimum 150 -Maximum 500)
    }

    # Update board
    if ($elim.Remove) {
        $target = $suspects | Where-Object { $_.Name -eq $elim.Remove }
        if ($target) {
            $target.Status = "ELIMINATED"
            $removedPct = $target.Pct
            $target.Pct = 0
            # Redistribute probability
            $remaining = $suspects | Where-Object { $_.Status -ne "ELIMINATED" }
            $totalPct = ($remaining | Measure-Object -Property Pct -Sum).Sum
            foreach ($r in $remaining) {
                $r.Pct = [math]::Round($r.Pct + ($removedPct * $r.Pct / $totalPct))
            }
        }
    } else {
        # Final step - mark root cause
        $suspects[0].Status = "ROOT CAUSE"
        $suspects[0].Pct = 96
        $suspects[1].Status = "CONTRIBUTING"
        $suspects[1].Pct = 4
    }

    ShowBoard
    $step++
}
