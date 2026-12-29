param(
    [Parameter(Mandatory=$true)][string]$ScriptFile,
    [Parameter(Mandatory=$true)][string]$Log,
    [Parameter(Mandatory=$true)][string]$Done,
    [int]$TimeoutSec = 7200
)
$ErrorActionPreference = "Continue"
$bld = Split-Path -Parent $MyInvocation.MyCommand.Path
$ws  = Split-Path -Parent $bld
$vmx = Join-Path $bld "vmware\bsd45\bsd45.vmx"
$vmrun = "C:\Program Files (x86)\VMware\VMware Workstation\vmrun.exe"
$py = "C:\Users\Administrator\.workbuddy\binaries\python\versions\3.13.12\python.exe"
$status = "$Log.status"
"task start $(Get-Date -Format s) script=$ScriptFile" | Set-Content $status
& $vmrun -T ws stop $vmx hard 2>&1 | Out-Null
Start-Sleep -Seconds 2
Get-ChildItem -Path $bld -Filter *.lck -Force -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue
Get-ChildItem -Path (Split-Path -Parent $vmx) -Filter *.lck -Force -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue
$argsList = @("`"$ws\tools\vm_pipe_run.py`"", "--pipe", "bsd45_vm_serial", "--log", "`"$Log`"", "--script-file", "`"$ScriptFile`"", "--done", "`"$Done`"", "--timeout", "$TimeoutSec", "--wait-pipe-ms", "90000")
$p = Start-Process -FilePath $py -ArgumentList $argsList -PassThru -WindowStyle Hidden
Start-Sleep -Seconds 2
& $vmrun -T ws start $vmx nogui 2>&1 | Add-Content $status
Start-Sleep -Seconds 3
Get-Process vmware-vmx -ErrorAction SilentlyContinue | ForEach-Object { try { $_.ProcessorAffinity = [IntPtr]0x0FFF } catch { } }
$exited = $p.WaitForExit(($TimeoutSec + 120) * 1000)
if (-not $exited) { try { $p.Kill() } catch { } }
"done: True rc=$($p.ExitCode) at $(Get-Date -Format s)" | Add-Content $status
