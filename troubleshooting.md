# Troubleshooting

| Symptom | Action |
|---|---|
| claude not recognized | Install from official setup guide and reopen PowerShell. |
| 401 Unauthorized | Check that the full key is enabled and not revoked; rerun launcher. |
| Conflicting auth variables | Exit Claude Code and use the launcher in a fresh shell. |
| Model not recognized | Third-party model support is not guaranteed; check current integration docs. |
| 429 | Wait for rate limit reset or provider capacity. |
| 402 | Check model pricing and account limits; do not add credits unless intended. |
| 404 | Check endpoint and model availability. |
| No activity | Refresh dashboard, verify account/workspace and check actual request logs. |
| Script blocked | Review the file and your organization's policy. For a trusted downloaded script, inspect it before using Unblock-File. Do not disable system-wide security. |

The free router is not a fixed token allowance. One agent task can make many requests. Check current limits and per-request costs. A successful direct API call alone does not prove Claude Code compatibility.
