# Jarvis PC check — run in PowerShell on the Windows PC that will host Jarvis
# Right-click this file > Run with PowerShell, or paste the commands into PowerShell.

Write-Host "=== GPU ==="
Get-CimInstance Win32_VideoController | ForEach-Object {
  $vramGB = [math]::Round($_.AdapterRAM / 1GB, 1)
  Write-Host "$($_.Name)  (driver-reported RAM: $vramGB GB — note: this caps at 4 GB on some systems)"
}

Write-Host ""
Write-Host "=== NVIDIA detail (accurate VRAM) ==="
$nvsmi = "C:\Program Files\NVIDIA Corporation\NVSMI\nvidia-smi.exe"
if (Get-Command nvidia-smi -ErrorAction SilentlyContinue) {
  nvidia-smi --query-gpu=name,memory.total,driver_version --format=csv
} elseif (Test-Path $nvsmi) {
  & $nvsmi --query-gpu=name,memory.total,driver_version --format=csv
} else {
  Write-Host "nvidia-smi not found — NVIDIA driver may not be installed yet."
}

Write-Host ""
Write-Host "=== System ==="
$cs = Get-CimInstance Win32_ComputerSystem
Write-Host "RAM: $([math]::Round($cs.TotalPhysicalMemory / 1GB, 1)) GB"
Get-CimInstance Win32_Processor | ForEach-Object { Write-Host "CPU: $($_.Name)" }
Get-PSDrive C | ForEach-Object { Write-Host "C: free space: $([math]::Round($_.Free / 1GB, 1)) GB" }

Write-Host ""
Write-Host "Copy everything above and send it to Zo in Muse chat."
Pause
