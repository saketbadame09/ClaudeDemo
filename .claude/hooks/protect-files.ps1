# PreToolUse(Write|Edit): protect source-of-truth docs and secret files.
$in = [Console]::In.ReadToEnd() | ConvertFrom-Json
$path = ([string]$in.tool_input.file_path) -replace '\\', '/'
$protected = @(
  @{ p = '/docs/requirements\.md$'; m = 'docs/requirements.md is the source of truth and is read-only for agents' },
  @{ p = '/docs/user-story\.md$';   m = 'docs/user-story.md is the source of truth and is read-only for agents' },
  @{ p = '(^|/)\.env(\.|$)';        m = '.env files hold secrets and must not be written by agents' },
  @{ p = '\.(pem|key|jks|p12)$';    m = 'key material must not be written by agents' }
)
foreach ($r in $protected) {
  if ($path -match $r.p) {
    [Console]::Error.WriteLine("Blocked: $($r.m). Ask the user to change it.")
    exit 2
  }
}
exit 0
