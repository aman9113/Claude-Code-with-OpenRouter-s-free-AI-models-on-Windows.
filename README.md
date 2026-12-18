# Claude Code + OpenRouter on Windows

![Platform](https://img.shields.io/badge/platform-Windows-blue) ![Shell](https://img.shields.io/badge/shell-PowerShell-blue) ![Model](https://img.shields.io/badge/model-openrouter%2Ffree-green)

Run the Claude Code CLI with OpenRouter's free model router using a reusable PowerShell launcher. An independent community guide, not affiliated with Anthropic or OpenRouter.

## What this does (and does not do)

- Configures the CLI to use OpenRouter and requests free models.
- Prompts for a key without saving it in the script.
- Validates authentication and opens a dedicated project directory.
- Does not unlock Claude Pro, paid Claude models, or Claude Desktop chat limits.
- Free third-party models may not support every Claude Code feature. Availability and limits can change.

## Observed results

In a Windows test on 18 December 2026, the account dashboard displayed **19 requests, approximately 130K tokens and $0.00 spend**, with Claude Code listed under Top Apps. These are historical observations, not a guaranteed allowance or future price.

![OpenRouter dashboard with key identifiers removed](screenshots/openrouter-activity.png)

A direct API test also returned a response from a free NVIDIA model:

![Successful free model API test](screenshots/free-model-test.png)

## Quick start

1. Install Claude Code from the [official setup guide](https://code.claude.com/docs/en/setup). Verify with `claude --version` in Windows PowerShell.
2. Create an API key at [OpenRouter](https://openrouter.ai/keys). Copy the full key and store it securely. Revoke any exposed keys.
3. Download this repository or clone it using the URL shown by GitHub's Code button.
4. Open PowerShell in the downloaded repository directory.
5. Run:

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\Start-Claude.ps1
```

6. Paste the key only when prompted. Trust the dedicated workspace only if you know its contents. Use normal permission mode and review file changes.
7. Send a simple prompt and check [OpenRouter Activity](https://openrouter.ai/activity) for the actual model and cost.

## Continue a project

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\Start-Claude.ps1 -Continue
```

Use `-Resume` instead to select a prior conversation. Both operate from the dedicated workspace. The launcher asks for the key on each run; no plaintext key is saved by the launcher.

## Troubleshooting and safety

See [troubleshooting](docs/troubleshooting.md) and [security](SECURITY.md). The launcher is derived from a working manual setup; the packaged script itself has not been executed on Windows during preparation.

## References

- [Claude Code documentation](https://code.claude.com/docs/en/setup)
- [OpenRouter Claude Code integration](https://openrouter.ai/docs/guides/coding-agents/claude-code-integration)
- [Free models](https://openrouter.ai/models?max_price=0)
- [OpenRouter limits](https://openrouter.ai/docs/api-reference/limits)

## Contributing

Report reproducible issues with versions, model IDs and sanitized errors. Never include API keys or private project data.
