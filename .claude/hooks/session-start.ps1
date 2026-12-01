# SessionStart: inject pipeline progress so every session knows where the SDLC stands.
$root = if ($env:CLAUDE_PROJECT_DIR) { $env:CLAUDE_PROJECT_DIR } else { (Get-Location).Path }
$f = Join-Path $root 'docs/progress.md'
if (-not (Test-Path $f)) { exit 0 }
$rows = Get-Content $f | Where-Object { $_ -match '^\| T-\d+' }
$count = @{ TODO = 0; IN_PROGRESS = 0; DONE = 0; BLOCKED = 0 }
$next = $null
foreach ($r in $rows) {
  $cols = $r.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
  $s = $cols[2]
  if ($count.ContainsKey($s)) { $count[$s]++ }
  if (-not $next -and $s -eq 'TODO') { $next = $cols[0] }
}
$branch = git -C $root branch --show-current
Write-Output ("SDLC status: branch={0}; DONE={1} IN_PROGRESS={2} BLOCKED={3} TODO={4}; next candidate={5}. Use /sdlc status or /sdlc next." -f $branch, $count.DONE, $count.IN_PROGRESS, $count.BLOCKED, $count.TODO, $next)
exit 0
