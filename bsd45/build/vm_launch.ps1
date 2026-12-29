param(
    [Parameter(Mandatory=$true)][string]$ScriptFile,
    [Parameter(Mandatory=$true)][string]$Log,
    [Parameter(Mandatory=$true)][string]$Done,
    [int]$TimeoutSec = 7200
)
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$task = Join-Path $here "vm_task.ps1"
$vbs = Join-Path $here "vm_task_hidden.vbs"
$cmd = "wscript.exe //B //Nologo `"$vbs`" `"$task`" `"$ScriptFile`" `"$Log`" `"$Done`" $TimeoutSec"
$r = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{ CommandLine = $cmd }
Write-Host "started pid=$($r.ProcessId) rv=$($r.ReturnValue)"
