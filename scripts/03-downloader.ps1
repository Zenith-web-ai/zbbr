chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // PATCH ACQUISITION ENGINE"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,45) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR PATCH ACQUISITION ENGINE" -ForegroundColor Cyan
Write-Host "  Downloading hotfixes, driver patches, and integrity files..." -ForegroundColor DarkCyan
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host ""
Start-Sleep -Seconds 2

$files = @(
    @{Name="nvlddmkm_hotfix_560.94.1_x64.sys"; Size=48200},
    @{Name="EAC_integrity_manifest_v3.42.bin"; Size=12400},
    @{Name="FortniteClient_crash_symbols.pdb"; Size=284000},
    @{Name="dxgi_compatibility_shim_26200.dll"; Size=6800},
    @{Name="UE5_memory_allocator_patch.dll"; Size=15200},
    @{Name="BattlEye_certificate_chain.p7b"; Size=3200},
    @{Name="DirectX_runtime_repair_jun2026.cab"; Size=98000},
    @{Name="shader_cache_v2_rebuild_toolkit.pak"; Size=420000},
    @{Name="vgk_kernel_bridge_fix_1.52.sys"; Size=8900},
    @{Name="MSVC_redist_repair_14.40.dll"; Size=22000},
    @{Name="Windows_gaming_subsys_patch.msu"; Size=156000},
    @{Name="Epic_auth_token_refresher.bin"; Size=1800},
    @{Name="GPU_TDR_timeout_registry_fix.reg"; Size=420},
    @{Name="ntdll_heap_hardening_patch.sys"; Size=34000},
    @{Name="Fortnite_texture_streaming_fix.pak"; Size=890000},
    @{Name="audio_middleware_wwise_patch.dll"; Size=18000},
    @{Name="network_stack_optimization.sys"; Size=7600},
    @{Name="crash_reporter_bypass_module.dll"; Size=4200},
    @{Name="physics_engine_stability_fix.dll"; Size=29000},
    @{Name="anti_stutter_frametime_patch.dll"; Size=11000},
    @{Name="DXGI_swapchain_fix_26200.dll"; Size=5500},
    @{Name="kernel32_exception_handler.sys"; Size=42000},
    @{Name="EAC_driver_rollback_v3.38.sys"; Size=16000},
    @{Name="Fortnite_season_cache_clear.bat"; Size=800},
    @{Name="GPU_power_state_fix_nvidia.inf"; Size=2200}
)

$totalDownloaded = 0

while ($true) {
    # Pick a random batch of 3-6 files
    $batch = $files | Get-Random -Count (Get-Random -Minimum 3 -Maximum 7)

    foreach ($f in $batch) {
        $name = $f.Name
        $sizeKB = $f.Size
        $sizeMB = [math]::Round($sizeKB / 1024, 1)
        $speed = Get-Random -Minimum 800 -Maximum 12000

        Write-Host ""
        Write-Host "  >> $name ($sizeMB MB)" -ForegroundColor White

        # Animated progress bar
        $barWidth = 50
        $steps = Get-Random -Minimum 15 -Maximum 35
        for ($i = 0; $i -le $steps; $i++) {
            $pct = [math]::Min(100, [math]::Floor(($i / $steps) * 100))
            $filled = [math]::Floor($pct / 100 * $barWidth)
            $empty = $barWidth - $filled
            $bar = ([char]0x2588).ToString() * $filled + ([char]0x2591).ToString() * $empty
            $currentSpeed = $speed + (Get-Random -Minimum -200 -Maximum 200)
            if ($currentSpeed -lt 100) { $currentSpeed = Get-Random -Minimum 100 -Maximum 500 }
            $speedStr = if ($currentSpeed -gt 1024) { "$([math]::Round($currentSpeed/1024,1)) MB/s" } else { "$currentSpeed KB/s" }
            $downloaded = [math]::Round($sizeMB * $pct / 100, 1)

            Write-Host "`r     [$bar] $pct%  $downloaded/$sizeMB MB  $speedStr   " -NoNewline -ForegroundColor Green

            # Occasional stall
            if ((Get-Random -Maximum 100) -lt 5) {
                Write-Host "`r     [$bar] $pct%  $downloaded/$sizeMB MB  STALLED   " -NoNewline -ForegroundColor Yellow
                Start-Sleep -Milliseconds (Get-Random -Minimum 500 -Maximum 2000)
            }

            Start-Sleep -Milliseconds (Get-Random -Minimum 30 -Maximum 150)
        }

        $totalDownloaded += $sizeKB

        # Verify
        $roll = Get-Random -Maximum 100
        if ($roll -lt 8) {
            Write-Host ""
            Write-Host "     [WARN] Checksum mismatch - re-downloading..." -ForegroundColor Yellow
            Start-Sleep -Seconds 1
            Write-Host "     [OK] Verified on retry (SHA256: $((-join ((48..57)+(97..102) | Get-Random -Count 16 | ForEach-Object {[char]$_}))))" -ForegroundColor Green
        } else {
            Write-Host ""
            Write-Host "     [OK] SHA256: $((-join ((48..57)+(97..102) | Get-Random -Count 16 | ForEach-Object {[char]$_})))...verified" -ForegroundColor DarkGreen
        }
    }

    $totalMB = [math]::Round($totalDownloaded / 1024, 1)
    Write-Host ""
    Write-Host "  ----------------------------------------------------------------" -ForegroundColor DarkCyan
    Write-Host "  Batch complete. Total downloaded this session: $totalMB MB" -ForegroundColor Cyan
    Write-Host "  Scanning for additional required patches..." -ForegroundColor DarkCyan
    Write-Host "  ----------------------------------------------------------------" -ForegroundColor DarkCyan
    Start-Sleep -Seconds (Get-Random -Minimum 3 -Maximum 6)
}
