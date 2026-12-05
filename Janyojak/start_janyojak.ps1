Write-Host "Starting Janyojak backend and frontend..."
Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy Bypass", "-File `"$PSScriptRoot\start_backend.ps1`""
Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy Bypass", "-File `"$PSScriptRoot\start_frontend.ps1`""
Write-Host "Two terminals have been opened. Backend: http://127.0.0.1:8002  Frontend: Vite URL shown in the frontend terminal."
