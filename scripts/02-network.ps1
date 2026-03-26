chcp 437 | Out-Null
$host.UI.RawUI.WindowTitle = "ZBBR // NETWORK PACKET INTERCEPTOR"
$host.UI.RawUI.BackgroundColor = "Black"
try { $host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size(110,40) } catch {}
Clear-Host

Write-Host ""
Write-Host "  ZBBR NETWORK PACKET INTERCEPTOR" -ForegroundColor Cyan
Write-Host "  Capturing traffic on all interfaces | Filter: Epic Games endpoints" -ForegroundColor DarkCyan
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host ""
Start-Sleep -Seconds 1

$hosts = @("epicgames.com", "fortnite-api.com", "ol.epicgames.com",
    "cdn1.epicgames.com", "cdn2.unrealengine.com", "akamaihd.net",
    "easyanticheat.net", "battleye.com", "live.epicgames.dev",
    "cloudfront.net", "fastly.net", "epicgames-social.com")

$n = 0
while ($true) {
    $n++
    $srcIP = "192.168.1.$(Get-Random -Min 2 -Max 254)"
    $dstIP = "$(Get-Random -Min 34 -Max 199).$(Get-Random -Min 1 -Max 254).$(Get-Random -Min 1 -Max 254).$(Get-Random -Min 1 -Max 254)"
    $sport = Get-Random -Minimum 49152 -Maximum 65535
    $dport = @(443, 80, 5222, 3478, 8080, 9000, 5795)[(Get-Random -Maximum 7)]
    $h = $hosts[(Get-Random -Maximum $hosts.Count)]
    $sz = Get-Random -Minimum 64 -Maximum 8192
    $proto = @("TCP", "UDP", "TLS", "QUIC", "DTLS")[(Get-Random -Maximum 5)]
    $seq = Get-Random -Minimum 100000 -Maximum 9999999

    $roll = Get-Random -Maximum 100
    if ($roll -lt 4) {
        Write-Host ("  {0:D6} " -f $n) -NoNewline -ForegroundColor White
        Write-Host "$proto " -NoNewline -ForegroundColor Red
        Write-Host "$srcIP`:$sport --> $h`:$dport " -NoNewline
        Write-Host "[TIMEOUT] " -ForegroundColor Red -NoNewline
        Write-Host "seq=$seq" -ForegroundColor DarkRed
    } elseif ($roll -lt 10) {
        Write-Host ("  {0:D6} " -f $n) -NoNewline -ForegroundColor White
        Write-Host "$proto " -NoNewline -ForegroundColor Yellow
        Write-Host "$srcIP`:$sport --> $h`:$dport " -NoNewline
        Write-Host "[RST] " -ForegroundColor Yellow -NoNewline
        Write-Host "seq=$seq ${sz}B" -ForegroundColor DarkYellow
    } else {
        Write-Host ("  {0:D6} " -f $n) -NoNewline -ForegroundColor DarkGray
        Write-Host "$proto " -NoNewline -ForegroundColor Green
        Write-Host "$srcIP`:$sport --> $h`:$dport " -NoNewline -ForegroundColor DarkGray
        Write-Host "${sz}B seq=$seq" -ForegroundColor DarkGreen
    }

    Start-Sleep -Milliseconds (Get-Random -Minimum 20 -Maximum 150)
}
