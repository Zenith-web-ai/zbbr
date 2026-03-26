param([string]$ScriptDir)

chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // CONTROL CENTER"
$host.UI.RawUI.BackgroundColor = "Black"
$host.UI.RawUI.ForegroundColor = "Green"
Clear-Host

$banner = @"

  ======================================================================

   ________  ________  ________  ________
  |\_____  \|\   __  \|\   __  \|\   __  \
   \|___/  /\ \  \|\ /\ \  \|\ /\ \  \|\  \
       /  / /\ \   __  \ \   __  \ \   _  _\
      /  /_/__\ \  \|\  \ \  \|\  \ \  \\  \|
     |\________\ \_______\ \_______\ \__\\ _\
      \|_______|\|_______|\|_______|\|__|\|__|

   Zbar Background Bug Resolver v4.2.1
   Fortnite Crash Investigation Framework
   Session: $((Get-Random -Min 100000 -Max 999999))-$((Get-Random -Min 1000 -Max 9999))

  ======================================================================

"@

Write-Host $banner -ForegroundColor Green

$modules = @(
    @{Num="1"; Name="Memory Fault Scanner";       File="01-memory.ps1";     Desc="Scans virtual address space for corruption"},
    @{Num="2"; Name="Network Packet Interceptor";  File="02-network.ps1";    Desc="Captures traffic to Epic Games endpoints"},
    @{Num="3"; Name="Patch Acquisition Engine";    File="03-downloader.ps1"; Desc="Downloads hotfixes and driver patches"},
    @{Num="4"; Name="Crash Log Decryption";        File="04-decrypt.ps1";    Desc="Decrypts Epic Games crash telemetry"},
    @{Num="5"; Name="Kernel Signal Tracer";        File="05-tracer.ps1";     Desc="Traces crash signals through system layers"},
    @{Num="6"; Name="Binary Stream Decoder";       File="06-stream.ps1";     Desc="Decodes live game memory streams"},
    @{Num="7"; Name="Deep System Infiltrator";     File="07-infiltrate.ps1"; Desc="Penetrates protection layers to find faults"},
    @{Num="8"; Name="Command Console";             File="08-console.ps1";    Desc="[INTERACTIVE] Main investigation terminal"},
    @{Num="9"; Name="Fault Isolator";              File="09-isolator.ps1";   Desc="[INTERACTIVE] Narrows down crash source"},
    @{Num="10"; Name="Repair Terminal";            File="10-repair.ps1";     Desc="[INTERACTIVE] Applies fixes with progress bars"},
    @{Num="11"; Name="Error Popups";               File="popups.ps1";        Desc="Generates diagnostic error alerts"}
)

function ShowMenu {
    Write-Host ""
    Write-Host "  AVAILABLE MODULES:" -ForegroundColor Cyan
    Write-Host "  ------------------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "  NUM  MODULE                          DESCRIPTION" -ForegroundColor White
    Write-Host "  ---  ------                          -----------" -ForegroundColor DarkGray
    foreach ($m in $modules) {
        $num = $m.Num.PadLeft(3)
        $name = $m.Name.PadRight(32)
        if ($m.Desc -match "INTERACTIVE") {
            Write-Host "  $num  $name $($m.Desc)" -ForegroundColor Yellow
        } else {
            Write-Host "  $num  $name $($m.Desc)" -ForegroundColor Gray
        }
    }
    Write-Host ""
    Write-Host "  ------------------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "  COMMANDS:" -ForegroundColor Cyan
    Write-Host "    all      Open all modules" -ForegroundColor White
    Write-Host "    1-11     Open a specific module" -ForegroundColor White
    Write-Host "    close    Close all running modules" -ForegroundColor White
    Write-Host "    menu     Show this menu again" -ForegroundColor White
    Write-Host "    exit     Exit control center" -ForegroundColor White
    Write-Host ""
}

function LaunchModule($mod, $delay) {
    $path = Join-Path $ScriptDir $mod.File
    if (Test-Path $path) {
        Start-Process powershell.exe -ArgumentList "-ExecutionPolicy Bypass -File `"$path`""
        Write-Host "  [+] $($mod.Name) ... ONLINE" -ForegroundColor Green
        if ($delay) { Start-Sleep -Milliseconds 800 }
    } else {
        Write-Host "  [!] $($mod.Name) ... FILE NOT FOUND" -ForegroundColor Red
    }
}

function CloseAll {
    Write-Host ""
    Write-Host "  Closing all ZBBR modules..." -ForegroundColor Yellow

    # Find all PowerShell processes running ZBBR scripts
    $zbbr = Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -EA SilentlyContinue |
        Where-Object { $_.CommandLine -like "*ZBBR*" -or $_.CommandLine -like "*zbbr*" -or
                       $_.CommandLine -like "*01-memory*" -or $_.CommandLine -like "*02-network*" -or
                       $_.CommandLine -like "*03-downloader*" -or $_.CommandLine -like "*04-decrypt*" -or
                       $_.CommandLine -like "*05-tracer*" -or $_.CommandLine -like "*06-stream*" -or
                       $_.CommandLine -like "*07-infiltrate*" -or $_.CommandLine -like "*08-console*" -or
                       $_.CommandLine -like "*09-isolator*" -or $_.CommandLine -like "*10-repair*" -or
                       $_.CommandLine -like "*popups*" } |
        Where-Object { $_.ProcessId -ne $PID }

    $count = 0
    foreach ($p in $zbbr) {
        try {
            Stop-Process -Id $p.ProcessId -Force -EA SilentlyContinue
            $count++
        } catch {}
    }

    Write-Host "  [+] Closed $count module(s)." -ForegroundColor Green
    Write-Host ""
}

ShowMenu

while ($true) {
    Write-Host -NoNewline "  ZBBR> " -ForegroundColor Green
    $input = Read-Host

    switch ($input.Trim().ToLower()) {
        "all" {
            Write-Host ""
            Write-Host "  Launching all modules..." -ForegroundColor Cyan
            Write-Host ""
            foreach ($m in $modules) {
                LaunchModule $m $true
            }
            Write-Host ""
            Write-Host "  All $($modules.Count) modules are now running." -ForegroundColor Green
            Write-Host "  Type 'close' to shut them all down." -ForegroundColor DarkGray
            Write-Host ""
        }
        "close" {
            CloseAll
        }
        "menu" {
            ShowMenu
        }
        "exit" {
            CloseAll
            Write-Host "  ZBBR session terminated." -ForegroundColor Yellow
            exit
        }
        default {
            # Check if it's a number
            $num = $null
            if ([int]::TryParse($input.Trim(), [ref]$num)) {
                $mod = $modules | Where-Object { $_.Num -eq $num.ToString() }
                if ($mod) {
                    Write-Host ""
                    LaunchModule $mod $false
                    Write-Host ""
                } else {
                    Write-Host "  Unknown module number. Type 'menu' to see options." -ForegroundColor Red
                }
            } else {
                Write-Host "  Unknown command. Type 'menu' for options or 'all' to launch everything." -ForegroundColor Red
            }
        }
    }
}
