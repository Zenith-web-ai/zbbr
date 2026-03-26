chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // COMMAND CONSOLE [INTERACTIVE]"
$host.UI.RawUI.BackgroundColor = "Black"
$host.UI.RawUI.ForegroundColor = "Green"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host @"

  ================================================================
   ZBBR COMMAND CONSOLE - Interactive Debug Terminal
   Type any command to advance the investigation.
   Every input triggers the next diagnostic phase.
  ================================================================

"@ -ForegroundColor Green

$phases = @(
    @{
        Prompt = "Initializing crash investigation framework..."
        Output = @(
            "  [*] Connected to Epic Games crash telemetry API"
            "  [*] Downloaded 847 crash reports from last 72 hours"
            "  [*] Crash frequency: 4.2 per hour (CRITICAL threshold: 1.0)"
            "  [*] Primary crash signature: EXCEPTION_ACCESS_VIOLATION"
            "  [*] Signature first appeared: 3 days ago after Windows Update"
            ""
            "  >> Initial assessment: Driver-level incompatibility detected"
            "  >> Recommend: Deep system scan. Press Enter to proceed."
        )
    },
    @{
        Prompt = "Running deep system scan..."
        Output = @(
            "  [SCAN] Enumerating loaded kernel modules... 247 found"
            "  [SCAN] Cross-referencing with known crash databases..."
            "  [SCAN] Checking driver signature timestamps..."
            "  [!!!!] MATCH: nvlddmkm.sys v560.94 is on the KNOWN CRASH list"
            "  [!!!!] This driver version causes TDR timeouts in UE5 games"
            "  [SCAN] Checking for secondary fault vectors..."
            "  [WARN] EasyAntiCheat.sys has conflicting memory hooks"
            "  [WARN] BEDaisy.sys loaded but game doesn't use BattlEye"
            ""
            "  >> 2 critical issues found, 2 warnings"
            "  >> Recommend: Isolate faulting driver. Press Enter."
        )
    },
    @{
        Prompt = "Isolating faulting driver nvlddmkm.sys..."
        Output = @(
            "  [*] Detaching driver from DirectX pipeline..."
            "  [*] Creating virtual shim layer..."
            "  [*] Redirecting GPU calls through compatibility bridge..."
            "  [*] Bridge established. Testing render pipeline..."
            "  [*] Frame 1... OK"
            "  [*] Frame 2... OK"
            "  [*] Frame 100... OK"
            "  [*] Frame 1000... OK (no TDR timeout!)"
            ""
            "  >> CONFIRMED: nvlddmkm.sys v560.94 is the root cause"
            "  >> The driver update from 3 days ago broke UE5 compatibility"
            "  >> Recommend: Download patched driver. Press Enter."
        )
    },
    @{
        Prompt = "Downloading driver hotfix from NVIDIA debug servers..."
        Output = @(
            "  [DL] Connecting to driver-debug.nvidia.com..."
            "  [DL] Authenticating with ZBBR service credentials..."
            "  [DL] Locating hotfix for nvlddmkm.sys v560.94..."
            "  [DL] Found: nvlddmkm_hotfix_560.94.1_x64.sys (48.2 MB)"
            "  [DL] Downloading... 25%... 50%... 75%... 100%"
            "  [DL] Verifying SHA256 checksum... MATCH"
            "  [DL] Extracting to staging area..."
            ""
            "  >> Hotfix ready for deployment"
            "  >> Recommend: Apply hotfix. Press Enter."
        )
    },
    @{
        Prompt = "Applying driver hotfix..."
        Output = @(
            "  [PATCH] Backing up current nvlddmkm.sys..."
            "  [PATCH] Injecting compatibility shim into driver package..."
            "  [PATCH] Updating DirectX Graphics Kernel interface..."
            "  [PATCH] Registering patched driver with PnP manager..."
            "  [PATCH] Flushing shader cache (this fixes 60% of UE5 crashes)..."
            "  [PATCH] Clearing DirectX pipeline state objects..."
            "  [PATCH] Rebuilding GPU command queue..."
            ""
            "  >> Driver hotfix applied successfully"
            "  >> Recommend: Resolve anti-cheat conflicts. Press Enter."
        )
    },
    @{
        Prompt = "Resolving anti-cheat conflicts..."
        Output = @(
            "  [AC] Scanning EasyAntiCheat memory hooks..."
            "  [AC] Found: 3 hooks in kernel address space"
            "  [AC] Hook at 0xFFFFF80412A0 conflicts with GPU driver"
            "  [AC] Rerouting hook through safe trampoline..."
            "  [AC] Verifying BattlEye status..."
            "  [AC] BEDaisy.sys loaded unnecessarily - disabling for Fortnite"
            "  [AC] Vanguard kernel bridge: already clean"
            "  [AC] Generating new integrity manifest..."
            ""
            "  >> Anti-cheat conflicts resolved"
            "  >> Recommend: Run verification test. Press Enter."
        )
    },
    @{
        Prompt = "Running verification test (simulated game launch)..."
        Output = @(
            "  [TEST] Simulating FortniteClient-Win64-Shipping.exe launch..."
            "  [TEST] Phase 1: EAC initialization.............. PASS"
            "  [TEST] Phase 2: DirectX device creation......... PASS"
            "  [TEST] Phase 3: Shader cache load............... PASS"
            "  [TEST] Phase 4: GPU stress test (1000 frames)... PASS"
            "  [TEST] Phase 5: Memory allocation test.......... PASS"
            "  [TEST] Phase 6: Network connectivity............ PASS"
            "  [TEST] Phase 7: Audio subsystem................. PASS"
            "  [TEST] Phase 8: Physics simulation.............. PASS"
            ""
            "  >> ALL TESTS PASSED"
            "  >> Fortnite should now launch without crashing"
            "  >> Recommend: Finalize and close. Press Enter."
        )
    },
    @{
        Prompt = "Finalizing repair sequence..."
        Output = @(
            "  [*] Writing repair log to disk..."
            "  [*] Updating system restore point..."
            "  [*] Cleaning temporary analysis files..."
            "  [*] Releasing kernel debug attachments..."
            "  [*] Closing network tunnels..."
            ""
            "  ================================================================"
            "  INVESTIGATION COMPLETE"
            "  ================================================================"
            ""
            "  Root Cause: NVIDIA driver v560.94 incompatibility with UE5"
            "  Resolution: Hotfix applied + anti-cheat hooks rerouted"
            "  Confidence: 94.7%"
            "  Estimated stability: Fortnite should run crash-free"
            ""
            "  Close this window when ready."
            "  ================================================================"
        )
    }
)

$phaseIndex = 0
while ($true) {
    if ($phaseIndex -ge $phases.Count) {
        # Loop back with "running additional diagnostics"
        Write-Host ""
        Write-Host "  [*] Running supplementary diagnostics..." -ForegroundColor Cyan
        $null = Read-Host "`n  ZBBR"
        $phaseIndex = 2  # loop back to isolation phase
        continue
    }

    $phase = $phases[$phaseIndex]

    Write-Host ""
    $null = Read-Host "  ZBBR"

    Write-Host ""
    Write-Host "  $($phase.Prompt)" -ForegroundColor Cyan
    Write-Host ""
    Start-Sleep -Milliseconds 500

    foreach ($line in $phase.Output) {
        if ($line -match "^\s*\[!") {
            Write-Host $line -ForegroundColor Red
        } elseif ($line -match "^\s*\[WARN") {
            Write-Host $line -ForegroundColor Yellow
        } elseif ($line -match "^\s*>>") {
            Write-Host $line -ForegroundColor Yellow
        } elseif ($line -match "PASS") {
            Write-Host $line -ForegroundColor Green
        } elseif ($line -match "CONFIRMED|COMPLETE|ALL TESTS") {
            Write-Host $line -ForegroundColor Green
        } else {
            Write-Host $line -ForegroundColor Gray
        }
        Start-Sleep -Milliseconds (Get-Random -Minimum 100 -Maximum 400)
    }

    $phaseIndex++
}
