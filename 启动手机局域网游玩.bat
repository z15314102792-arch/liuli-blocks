@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo   琉璃叠块 · 手机局域网预览与安装服务
echo   请用手机和电脑连同一 Wi-Fi，在浏览器打开：
echo ============================================
powershell -NoProfile -Command "$ips = Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notmatch 'Loopback|vEthernet|WSL|ZeroTier' -and $_.IPAddress -notlike '169.*' } | Select-Object -ExpandProperty IPAddress; foreach($ip in $ips){ Write-Host ('  http://' + $ip + ':8765/') -ForegroundColor Green }"
echo.
echo   打开后点浏览器菜单「添加到主屏幕」即可桌面全屏游玩。
echo   按 Ctrl+C 关闭服务。
echo ============================================
python -m http.server 8765 --bind 0.0.0.0
pause
