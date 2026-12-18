param([switch]$Resume, [switch]$Continue)
$ErrorActionPreference = 'Stop'
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) { throw 'Install Claude Code first. See README.md.' }
$secret = Read-Host 'Enter OpenRouter API key' -AsSecureString
$key = [System.Net.NetworkCredential]::new('', $secret).Password.Trim()
if (-not $key.StartsWith('sk-or-v1-')) { throw 'Expected a full OpenRouter API key.' }
try {
    $headers = @{ Authorization = "Bearer $key" }
    $null = Invoke-RestMethod -Uri 'https://openrouter.ai/api/v1/key' -Headers $headers
    Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue
    $env:ANTHROPIC_AUTH_TOKEN = $key
    $env:ANTHROPIC_BASE_URL = 'https://openrouter.ai/api'
    foreach ($name in @('ANTHROPIC_MODEL','ANTHROPIC_DEFAULT_OPUS_MODEL','ANTHROPIC_DEFAULT_SONNET_MODEL','ANTHROPIC_DEFAULT_HAIKU_MODEL','CLAUDE_CODE_SUBAGENT_MODEL')) {
        Set-Item "Env:$name" 'openrouter/free'
    }
    $workspace = Join-Path $HOME 'Claude-Projects'
    New-Item -ItemType Directory -Force $workspace | Out-Null
    Push-Location $workspace
    try {
        if ($Resume) { claude --resume }
        elseif ($Continue) { claude --continue }
        else { claude }
    } finally { Pop-Location }
} finally {
    Remove-Item Env:ANTHROPIC_AUTH_TOKEN -ErrorAction SilentlyContinue
    Remove-Variable key,secret,headers -ErrorAction SilentlyContinue
}
