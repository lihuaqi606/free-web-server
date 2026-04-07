$ErrorActionPreference = "Stop"
Set-Location "C:\free-web-server"

if (!(Test-Path ".venv")) {
  python -m venv .venv
}

& ".\.venv\Scripts\python.exe" -m pip install -r requirements.txt | Out-Null

$serverCmd = "Set-Location 'C:\free-web-server'; & '.\.venv\Scripts\python.exe' -m uvicorn app:app --host 0.0.0.0 --port 8000"
$tunnelCmd = "ssh -o StrictHostKeyChecking=no -R 80:127.0.0.1:8000 nokey@localhost.run"

Start-Process powershell -ArgumentList "-NoExit", "-Command", $serverCmd | Out-Null
Start-Sleep -Seconds 2
Start-Process powershell -ArgumentList "-NoExit", "-Command", $tunnelCmd | Out-Null

Write-Host "已启动："
Write-Host "1) 本地服务窗口（FastAPI）"
Write-Host "2) 公网隧道窗口（localhost.run）"
Write-Host "请在隧道窗口里查看你的公网网址（https://xxxx.lhr.life）"
