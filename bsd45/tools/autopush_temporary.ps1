# autopush_temporary.ps1 - 45-minute backup push to BSD45_temporary.git
# Commits all changes in work_temporary and pushes origin main regardless of
# whether the current stage is finished. Log: bsd45\build\autopush.log
$ErrorActionPreference = 'Continue'
$repo = 'C:\Users\Administrator\Desktop\work_temporary'
$git  = 'C:\Users\Administrator\.workbuddy\binaries\PortableGit\versions\1.3.0\cmd\git.exe'
$log  = Join-Path $repo 'bsd45\build\autopush.log'
New-Item -ItemType Directory -Force -Path (Split-Path $log) | Out-Null

function Log([string]$m) {
    $ts = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    Add-Content -Path $log -Value "[$ts] $m" -Encoding UTF8
}

$env:GIT_SSH_COMMAND = 'ssh -o StrictHostKeyChecking=accept-new -p 443 -o HostName=ssh.github.com'
try {
    & $git -C $repo add -A 2>&1 | Out-Null
    $st = & $git -C $repo status --porcelain
    if ($st) {
        $note = ''
        $np = Join-Path $repo 'bsd45\build\progress_note.txt'
        if (Test-Path $np) {
            $note = (Get-Content $np -Raw -ErrorAction SilentlyContinue).Trim()
        }
        $msg = 'backup: 45min snapshot ' + (Get-Date -Format 'yyyy-MM-dd HH:mm')
        if ($note) { $msg += ' - ' + ($note -replace '\s+', ' ') }
        & $git -C $repo commit -q -m $msg 2>&1 | ForEach-Object { Log "commit: $_" }
        Log "commit: $msg"
    }
    $out = & $git -C $repo push origin main 2>&1
    $rc = $LASTEXITCODE
    foreach ($line in $out) { Log "push: $line" }
    Log "push rc=$rc"
} catch {
    Log "ERROR: $_"
}
