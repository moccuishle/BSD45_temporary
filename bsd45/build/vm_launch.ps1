param(
    [Parameter(Mandatory=$true)][string]$ScriptFile,
    [Parameter(Mandatory=$true)][string]$Log,
    [Parameter(Mandatory=$true)][string]$Done,
    [int]$TimeoutSec = 7200
)
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$task = Join-Path $here "vm_task.ps1"
$cmd = "powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$task`" -ScriptFile `"$ScriptFile`" -Log `"$Log`" -Done `"$Done`" -TimeoutSec $TimeoutSec"
$r = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{ CommandLine = $cmd }
Write-Host "started pid=$($r.ProcessId) rv=$($r.ReturnValue)"
