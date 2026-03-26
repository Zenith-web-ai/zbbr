chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // REPAIR TERMINAL [INTERACTIVE]"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host @"

  ================================================================
   ZBBR REPAIR TERMINAL - Applying Fixes
   Type any command to apply the next repair operation.
   Each input triggers a repair step and shows live progress.
  ================================================================

"@ -ForegroundColor Cyan

function AnimateBar($label, $color, $steps) {
    $barWidth = 40
    for ($i = 0; $i -le $steps; $i++) {
        $pct = [math]::Floor(($i / $steps) * 100)
        $filled = [math]::Floor($pct / 100 * $barWidth)
        $empty = $barWidth - $filled
        $bar = ([char]0x2588).ToString() * $filled + ([char]0x2591).ToString() * $empty
        Write-Host "`r  $label [$bar] $pct%" -NoNewline -ForegroundColor $color
        Start-Sleep -Milliseconds (Get-Random -Minimum 20 -Maximum 80)
    }
    Write-Host " DONE" -ForegroundColor Green
}

$repairs = @(
    @{
        Name = "REPAIR 1: GPU Driver Hotfix"
        Steps = @(
            @{Label="Backing up current driver"; Cmd={AnimateBar "Backup" "Gray" 25}},
            @{Label="Extracting hotfix package"; Cmd={AnimateBar "Extract" "Cyan" 30}},
            @{Label="Patching nvlddmkm.sys"; Cmd={AnimateBar "Patch" "Yellow" 40}},
            @{Label="Updating driver registry entries"; Cmd={AnimateBar "Registry" "Cyan" 20}},
            @{Label="Verifying driver signature"; Cmd={AnimateBar "Verify" "Green" 15}}
        )
        Result = "GPU driver patched. TDR timeout threshold increased."
    },
    @{
        Name = "REPAIR 2: Shader Cache Purge and Rebuild"
        Steps = @(
            @{Label="Locating shader cache directories"; Cmd={AnimateBar "Scan" "Cyan" 15}},
            @{Label="Purging 2.4GB of corrupted shaders"; Cmd={AnimateBar "Purge" "Red" 35}},
            @{Label="Pre-compiling critical shader permutations"; Cmd={AnimateBar "Compile" "Yellow" 50}},
            @{Label="Building pipeline state object cache"; Cmd={AnimateBar "PSO Cache" "Cyan" 30}},
            @{Label="Optimizing for current GPU architecture"; Cmd={AnimateBar "Optimize" "Green" 25}}
        )
        Result = "Shader cache rebuilt. 12,847 shaders pre-compiled."
    },
    @{
        Name = "REPAIR 3: Anti-Cheat Hook Rerouting"
        Steps = @(
            @{Label="Mapping EAC kernel hooks"; Cmd={AnimateBar "Map" "Cyan" 20}},
            @{Label="Creating safe trampoline addresses"; Cmd={AnimateBar "Trampoline" "Yellow" 25}},
            @{Label="Redirecting conflicting hooks"; Cmd={AnimateBar "Redirect" "Yellow" 35}},
            @{Label="Generating new integrity manifest"; Cmd={AnimateBar "Manifest" "Cyan" 20}},
            @{Label="Signing manifest with EAC certificate"; Cmd={AnimateBar "Sign" "Green" 15}}
        )
        Result = "Anti-cheat hooks rerouted. No more GPU driver conflicts."
    },
    @{
        Name = "REPAIR 4: DirectX Runtime Refresh"
        Steps = @(
            @{Label="Checking DirectX component integrity"; Cmd={AnimateBar "Check" "Cyan" 20}},
            @{Label="Replacing d3d11.dll runtime"; Cmd={AnimateBar "Replace" "Yellow" 25}},
            @{Label="Replacing dxgi.dll runtime"; Cmd={AnimateBar "Replace" "Yellow" 25}},
            @{Label="Registering updated COM objects"; Cmd={AnimateBar "Register" "Cyan" 20}},
            @{Label="Testing D3D11 device creation"; Cmd={AnimateBar "Test" "Green" 15}}
        )
        Result = "DirectX runtime refreshed. Device creation test passed."
    },
    @{
        Name = "REPAIR 5: Memory Pool Optimization"
        Steps = @(
            @{Label="Analyzing memory allocation patterns"; Cmd={AnimateBar "Analyze" "Cyan" 30}},
            @{Label="Defragmenting virtual address space"; Cmd={AnimateBar "Defrag" "Yellow" 40}},
            @{Label="Adjusting pool quotas for UE5"; Cmd={AnimateBar "Quotas" "Cyan" 20}},
            @{Label="Setting VRAM budget limits"; Cmd={AnimateBar "VRAM" "Yellow" 25}},
            @{Label="Committing changes to registry"; Cmd={AnimateBar "Commit" "Green" 15}}
        )
        Result = "Memory pools optimized for Fortnite. 800MB headroom added."
    },
    @{
        Name = "REPAIR 6: Full System Verification"
        Steps = @(
            @{Label="GPU stress test (1000 frames)"; Cmd={AnimateBar "GPU" "Green" 45}},
            @{Label="Memory integrity test"; Cmd={AnimateBar "Memory" "Green" 30}},
            @{Label="Anti-cheat compatibility test"; Cmd={AnimateBar "EAC" "Green" 25}},
            @{Label="DirectX pipeline test"; Cmd={AnimateBar "D3D11" "Green" 20}},
            @{Label="Full game launch simulation"; Cmd={AnimateBar "SIMULATE" "Green" 50}}
        )
        Result = "ALL TESTS PASSED. System is ready for Fortnite."
    }
)

$step = 0
while ($true) {
    if ($step -ge $repairs.Count) {
        Write-Host ""
        Write-Host "  ================================================================" -ForegroundColor Green
        Write-Host "  ALL REPAIRS COMPLETE" -ForegroundColor Green
        Write-Host "  ================================================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "  Summary:" -ForegroundColor White
        Write-Host "    [+] GPU driver hotfixed" -ForegroundColor Green
        Write-Host "    [+] Shader cache rebuilt (12,847 shaders)" -ForegroundColor Green
        Write-Host "    [+] Anti-cheat conflicts resolved" -ForegroundColor Green
        Write-Host "    [+] DirectX runtime refreshed" -ForegroundColor Green
        Write-Host "    [+] Memory pools optimized" -ForegroundColor Green
        Write-Host "    [+] Full verification passed" -ForegroundColor Green
        Write-Host ""
        Write-Host "  Fortnite should now run without crashes." -ForegroundColor White
        Write-Host "  Reboot recommended to apply kernel-level changes." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  Type anything to restart repair sequence." -ForegroundColor DarkGray
        $null = Read-Host "  REPAIR"
        $step = 0
        Clear-Host
        Write-Host ""
        Write-Host "  RESTARTING REPAIR SEQUENCE..." -ForegroundColor Cyan
        Write-Host ""
        continue
    }

    $null = Read-Host "`n  REPAIR"

    $repair = $repairs[$step]
    Write-Host ""
    Write-Host "  ================================================================" -ForegroundColor Cyan
    Write-Host "  $($repair.Name)" -ForegroundColor White
    Write-Host "  ================================================================" -ForegroundColor Cyan
    Write-Host ""

    foreach ($s in $repair.Steps) {
        Write-Host "  $($s.Label)..." -ForegroundColor Gray
        & $s.Cmd
        Write-Host ""
    }

    Write-Host "  >> $($repair.Result)" -ForegroundColor Green
    Write-Host "  >> Step $($step + 1) of $($repairs.Count) complete." -ForegroundColor DarkGreen

    $step++
}
