# Security

- Never commit API keys, terminal histories, private settings or client data.
- Revoke exposed keys immediately, even if screenshots are later removed.
- Use a dedicated project folder and normal permission mode. Review commands before approval.
- OpenRouter and downstream model providers may process prompts and code. Review their privacy policies before sending confidential material.
- The launcher uses process environment variables; these are not a secure vault and can be inherited by child processes. It prompts each time and does not intentionally persist the key.
- Review actual usage and costs; free routing does not guarantee all future requests are free.
