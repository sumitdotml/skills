# Skills

Reusable agent skills and a small installer for Codex and Claude.

## 1. Install

Run this from the project where you want project-level skills or support files:

```bash
curl -fsSL https://raw.githubusercontent.com/sumitdotml/skills/main/install.sh | bash
```

The installer asks for the scope, tools, and skills, followed by the optional project files. Running `./install.sh` from a checkout uses that checkout instead of fetching GitHub.

For scripted installs:

```bash
./install.sh --scope project --tools both --skills commit,writing-style
./install.sh --list
```

Supplying `--scope`, `--tools`, and `--skills` together skips the prompts and leaves optional project files unchanged. Run `./install.sh --help` for the accepted values.

## 2. Paths

| Scope   | Codex              | Claude             |
| ------- | ------------------ | ------------------ |
| Project | `.agents/skills`   | `.claude/skills`   |
| User    | `~/.agents/skills` | `~/.claude/skills` |

Existing `.agents` and `.claude` directories stay in place. A user skill found under the older `~/.codex/skills` path is skipped for Codex to avoid registering it twice.

## 3. Optional Project Files

- `AGENTS.md` receives a managed guardrails section.
- `AGENT_MISTAKES.md` is created only when missing.
- `CLAUDE.md` imports `AGENTS.md` without replacing existing instructions.
- Claude hooks are added under `.claude/hooks` and merged into `.claude/settings.local.json` with `jq`.

Rerunning the installer skips identical skills and avoids duplicate guardrails, imports, and hook entries.

## 4. Available Skills

`bro`, `coding-principles`, `commit`, `design-taste-frontend`, `learning-diagrams`, `mistake-memory-guardrails`, `model-debate`, `project-state`, `read-arxiv-paper`, `socratic-tutor`, `tinygrad`, `verification-honesty`, `wispr-live`, `writing-style`, and `yasashii-nihongo`.

`wispr-live` also ships a command. Run `skills/wispr-live/install.sh` to install the skill and link `wispr-live` into `~/.local/bin` (macOS, needs `jq`).

Run `./install.sh --list` for descriptions.

## 5. Development

```bash
tests/install.sh
```

The tests use temporary project and home directories, leaving the checkout unchanged.
