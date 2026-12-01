$in = [Console]::In.ReadToEnd() | ConvertFrom-Json
if ($in.tool_input.command -match 'git commit') {
  $diff = git diff --cached -- ':(glob)**/src/main/**' | Out-String
  if ($diff -match '(?i)(password|secret|api[_-]?key|token)\s*[:=]\s*["''][^"'']{6,}') {
    [Console]::Error.WriteLine("Blocked: possible hard-coded secret in src/main. Use environment variables.")
    exit 2
  }
}
exit 0
