chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // MEMORY FAULT SCANNER"
$host.UI.RawUI.BackgroundColor = "Black"
$host.UI.RawUI.ForegroundColor = "Green"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(100,40) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR MEMORY FAULT SCANNER" -ForegroundColor Green
Write-Host "  Scanning virtual address space for corruption signatures..." -ForegroundColor DarkGreen
Write-Host "  ================================================================" -ForegroundColor DarkGreen
Write-Host ""
Start-Sleep -Seconds 2

$faults = @("HEAP_CORRUPTION", "USE_AFTER_FREE", "BUFFER_OVERRUN", "DOUBLE_FREE",
    "NULL_DEREF", "STACK_SMASH", "PAGE_FAULT", "ALIGNMENT_FAULT",
    "POOL_CORRUPTION", "INVALID_POINTER", "DANGLING_REF", "SLAB_OVERFLOW")

while ($true) {
    $addr = "0x" + ("{0:X16}" -f [int64](Get-Random -Minimum 0x10000000 -Maximum 0x7FFFFFFF))
    $size = Get-Random -Minimum 64 -Maximum 65536

    $roll = Get-Random -Maximum 100
    if ($roll -lt 6) {
        # Critical fault - show hex dump
        $fault = $faults[(Get-Random -Maximum $faults.Count)]
        Write-Host "  [!!] $addr  FAULT >> $fault" -ForegroundColor Red
        for ($i = 0; $i -lt 3; $i++) {
            $hex = "       "
            for ($j = 0; $j -lt 24; $j++) { $hex += "{0:X2} " -f (Get-Random -Maximum 256) }
            Write-Host $hex -ForegroundColor DarkRed
        }
    } elseif ($roll -lt 15) {
        Write-Host "  [??] $addr  SUSPICIOUS  ($size bytes uninitialized)" -ForegroundColor Yellow
    } else {
        Write-Host "  [--] $addr  clean  ($size bytes)" -ForegroundColor DarkGreen
    }

    Start-Sleep -Milliseconds (Get-Random -Minimum 40 -Maximum 250)
}
