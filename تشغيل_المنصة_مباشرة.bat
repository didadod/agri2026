@echo off
chcp 65001 >nul
title سوقنا الزراعي العربي - ArabAgriTrade (Portable)
color 0A

echo =========================================================================
echo    سوقنا الزراعي العربي | ArabAgriTrade (Portable Edition)
echo    المنصة الرقمية المتكاملة للتجارة الزراعية العربية البينية
echo =========================================================================
echo.

if exist "%~dp0ArabAgriTrade.exe" (
    echo  [+] جاري تشغيل التطبيق المحمول عبر ArabAgriTrade.exe ...
    start "" "%~dp0ArabAgriTrade.exe"
    exit /b
)

echo  [+] جاري تشغيل الخادم المحلي وفتح نافذة العرض ...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& { $port = 5173; $listener = New-Object System.Net.HttpListener; $listener.Prefixes.Add('http://127.0.0.1:' + $port + '/'); try { $listener.Start() } catch { $port = 5175; $listener = New-Object System.Net.HttpListener; $listener.Prefixes.Add('http://127.0.0.1:' + $port + '/'); $listener.Start() }; Write-Host ' [OK] Server running at http://127.0.0.1:'$port; $base = Join-Path $PSScriptRoot 'app'; if (!(Test-Path $base)) { $base = $PSScriptRoot }; $url = 'http://127.0.0.1:' + $port + '/'; $edge = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'; if (!(Test-Path $edge)) { $edge = 'C:\Program Files\Microsoft\Edge\Application\msedge.exe' }; if (Test-Path $edge) { Start-Process $edge -ArgumentList ('--app=' + $url + ' --window-size=1440,900') } else { Start-Process $url }; while ($listener.IsListening) { $ctx = $listener.GetContext(); $req = $ctx.Request.Url.AbsolutePath.TrimStart('/'); if ([string]::IsNullOrEmpty($req)) { $req = 'index.html' }; $file = Join-Path $base $req; if (!(Test-Path $file)) { $file = Join-Path $base 'index.html' }; $bytes = [System.IO.File]::ReadAllBytes($file); $ext = [System.IO.Path]::GetExtension($file).ToLower(); $mime = 'application/octet-stream'; if ($ext -eq '.html') { $mime = 'text/html; charset=utf-8' } elseif ($ext -eq '.js') { $mime = 'application/javascript; charset=utf-8' } elseif ($ext -eq '.css') { $mime = 'text/css; charset=utf-8' } elseif ($ext -eq '.svg') { $mime = 'image/svg+xml' } elseif ($ext -eq '.json') { $mime = 'application/json' } elseif ($ext -eq '.mp4') { $mime = 'video/mp4' } elseif ($ext -eq '.png') { $mime = 'image/png' }; $ctx.Response.ContentType = $mime; $ctx.Response.ContentLength64 = $bytes.Length; $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length); $ctx.Response.OutputStream.Close() } }"
pause
