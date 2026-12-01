# PreToolUse(Bash): block destructive or publishing git/shell commands.
$in = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cmd = [string]$in.tool_input.command
$rules = @(
  @{ p = 'git\s+push\b.*(--force|\s-f\b|--force-with-lease)'; m = 'force push is not allowed' },
  @{ p = 'git\s+push\b.*\b(origin\s+)?(main|master)\b';        m = 'pushing to main/master is not allowed; use a feature branch and PR' },
  @{ p = 'git\s+reset\s+--hard';                               m = 'git reset --hard discards work' },
  @{ p = 'git\s+clean\s+-[a-z]*f';                             m = 'git clean -f deletes untracked files' },
  @{ p = '(^|[;&|]\s*)rm\s+-[a-z]*r[a-z]*f?\s+(/|~|\.\.?(\s|$)|\*)'; m = 'recursive rm on a broad path' },
  @{ p = 'Remove-Item\b.*-Recurse.*-Force.*(\\\s|[A-Z]:\\\s*$|\*)'; m = 'recursive Remove-Item on a broad path' },
  @{ p = 'git\s+commit\b.*--no-verify';                        m = 'skipping hooks is not allowed' }
)
foreach ($r in $rules) {
  if ($cmd -match $r.p) {
    [Console]::Error.WriteLine("Blocked: $($r.m). Ask the user if this is really intended.")
    exit 2
  }
}
exit 0
