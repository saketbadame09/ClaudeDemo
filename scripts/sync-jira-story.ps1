<#
.SYNOPSIS
  Read a user story from Jira and write it to docs/user-story.md.

.DESCRIPTION
  Credentials come ONLY from environment variables. Never put the token in this file,
  in a command line, in chat, or in git.

    JIRA_BASE_URL    e.g. https://yourcompany.atlassian.net  (no trailing slash)
    JIRA_API_TOKEN   Jira Cloud API token, or Server/Data Center personal access token
    JIRA_EMAIL       Jira Cloud only. Set it to use Basic auth (email:token).
                     Leave it unset for Server/Data Center (Bearer PAT).
    JIRA_AC_FIELD    optional, custom field id holding acceptance criteria, e.g. customfield_10040

.EXAMPLE
  $env:JIRA_BASE_URL = 'https://yourcompany.atlassian.net'
  $env:JIRA_EMAIL = 'you@company.com'
  $env:JIRA_API_TOKEN = Read-Host -AsSecureString | ConvertFrom-SecureString -AsPlainText   # or paste once per session
  ./scripts/sync-jira-story.ps1 -IssueKey PROJ-123 -DryRun
  ./scripts/sync-jira-story.ps1 -IssueKey PROJ-123
#>
param(
  [Parameter(Mandatory)][ValidatePattern('^[A-Z][A-Z0-9_]+-\d+$')][string]$IssueKey,
  [string]$OutFile = (Join-Path $PSScriptRoot '..\docs\user-story.md'),
  [switch]$DryRun
)
$ErrorActionPreference = 'Stop'

foreach ($v in 'JIRA_BASE_URL', 'JIRA_API_TOKEN') {
  if (-not (Get-Item "env:$v" -ErrorAction SilentlyContinue)) { throw "Environment variable $v is not set." }
}
$base = $env:JIRA_BASE_URL.TrimEnd('/')
if ($base -notmatch '^https://') { throw 'JIRA_BASE_URL must start with https://' }

$headers = @{ Accept = 'application/json' }
if ($env:JIRA_EMAIL) {
  $pair = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes("$($env:JIRA_EMAIL):$($env:JIRA_API_TOKEN)"))
  $headers.Authorization = "Basic $pair"
} else {
  $headers.Authorization = "Bearer $($env:JIRA_API_TOKEN)"
}

$fields = 'summary,description,issuetype,status,priority,labels'
if ($env:JIRA_AC_FIELD) { $fields += ",$($env:JIRA_AC_FIELD)" }
$uri = "$base/rest/api/2/issue/${IssueKey}?fields=$fields"

try {
  $issue = Invoke-RestMethod -Uri $uri -Headers $headers -Method Get
} catch {
  $code = $_.Exception.Response.StatusCode.value__
  throw "Jira request for $IssueKey failed (HTTP $code). Check the key, JIRA_BASE_URL and credentials."
}

$f = $issue.fields
$desc = if ($f.description) { [string]$f.description } else { '(no description in Jira)' }
$ac = $null
if ($env:JIRA_AC_FIELD -and $f.($env:JIRA_AC_FIELD)) { $ac = [string]$f.($env:JIRA_AC_FIELD) }

$sb = New-Object Text.StringBuilder
[void]$sb.AppendLine("# $IssueKey: $($f.summary)")
[void]$sb.AppendLine()
[void]$sb.AppendLine("Source: $base/browse/$IssueKey  |  Type: $($f.issuetype.name)  |  Status: $($f.status.name)  |  Priority: $($f.priority.name)")
if ($f.labels -and $f.labels.Count) { [void]$sb.AppendLine("Labels: $($f.labels -join ', ')") }
[void]$sb.AppendLine("Synced from Jira on $(Get-Date -Format 'yyyy-MM-dd'). Edit the story in Jira, then re-run scripts/sync-jira-story.ps1.")
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Story')
[void]$sb.AppendLine()
[void]$sb.AppendLine($desc.Trim())
if ($ac) {
  [void]$sb.AppendLine()
  [void]$sb.AppendLine('## Acceptance criteria')
  [void]$sb.AppendLine()
  [void]$sb.AppendLine($ac.Trim())
}
$text = $sb.ToString()

if ($DryRun) { Write-Host $text; Write-Host "(dry run: $OutFile not written)"; return }

$full = [IO.Path]::GetFullPath($OutFile)
[IO.File]::WriteAllText($full, $text, (New-Object Text.UTF8Encoding($false)))
Write-Host "Wrote $full from $IssueKey. Review with: git diff docs/user-story.md"
