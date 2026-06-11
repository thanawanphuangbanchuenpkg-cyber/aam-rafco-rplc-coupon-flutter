$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Log = Join-Path $Root 'server-5177.log'
$Err = Join-Path $Root 'server-5177.err.log'
$PidFile = Join-Path $Root 'server-5177.pid'

if (Test-Path $PidFile) {
  $ExistingPid = Get-Content -LiteralPath $PidFile -ErrorAction SilentlyContinue
  if ($ExistingPid) {
    $ExistingProcess = Get-Process -Id $ExistingPid -ErrorAction SilentlyContinue
    if ($ExistingProcess) {
      Stop-Process -Id $ExistingPid -Force
      Start-Sleep -Seconds 1
    }
  }
}

$PortOwner = Get-NetTCPConnection -LocalPort 5177 -ErrorAction SilentlyContinue |
  Select-Object -First 1 -ExpandProperty OwningProcess
if ($PortOwner) {
  Stop-Process -Id $PortOwner -Force -ErrorAction SilentlyContinue
  Start-Sleep -Seconds 1
}

Remove-Item -LiteralPath $Log, $Err, $PidFile -Force -ErrorAction SilentlyContinue

$BatchFile = Join-Path $Root 'run_server_task.bat'
$ShortBatchFile = cmd /c "for %I in (`"$BatchFile`") do @echo %~sI"
$TaskName = 'PMSCouponServer5177'
schtasks /End /TN $TaskName 2>$null | Out-Null
schtasks /Delete /TN $TaskName /F 2>$null | Out-Null
$StartTime = (Get-Date).AddMinutes(2).ToString('HH:mm')
schtasks /Create /TN $TaskName /SC ONCE /ST $StartTime /TR $ShortBatchFile /F /RL LIMITED | Out-Null
schtasks /Run /TN $TaskName | Out-Null

Start-Sleep -Seconds 5

$ProcessId = Get-Process node -ErrorAction SilentlyContinue |
  Sort-Object StartTime -Descending |
  Select-Object -First 1 -ExpandProperty Id
if ($ProcessId) {
  Set-Content -LiteralPath $PidFile -Value $ProcessId
}

try {
  $Status = (Invoke-WebRequest -Uri 'http://127.0.0.1:5177' -UseBasicParsing -TimeoutSec 10).StatusCode
  "Server started: http://127.0.0.1:5177 status=$Status pid=$ProcessId"
} catch {
  "Server failed to respond. pid=$ProcessId"
  "stderr:"
  Get-Content -LiteralPath $Err -ErrorAction SilentlyContinue
  exit 1
}
