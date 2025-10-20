# ⚡ zsh config

> *where the shell magic happens*

## What's This?

Your modular zsh configuration. Each `.zsh` file here gets loaded to make your terminal do exactly what you want.

## The Players

```
aliases.zsh        → shortcuts for everything
completions.zsh    → tab completion superpowers
exports.zsh        → environment variables
exports.local.zsh  → local overrides (gitignored secrets go here)
functions.zsh      → custom shell functions
projects.zsh       → project-specific workflows
prompt.zsh         → make your prompt look sharp
```

## What You Can Do

**Add new aliases**
Toss them in `aliases.zsh` and reload your shell

**Create custom functions**
Drop them in `functions.zsh` for more complex operations

**Set environment variables**
`exports.zsh` for shared config, `exports.local.zsh` for machine-specific stuff

**Customize your prompt**
Edit `prompt.zsh` to change how your command line looks

**Manage projects**
Add project shortcuts and automations to `projects.zsh`

## Pro Tips

- This is a git repo, so you can version control your setup
- Use `exports.local.zsh` for secrets and API keys (it's gitignored)
- After making changes, run `source ~/.zshrc` or restart your terminal

---

*Built by you, for you*
