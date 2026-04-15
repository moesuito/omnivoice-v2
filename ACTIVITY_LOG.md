# Activity Log

Append-only repository activity record.

Rules:

- Add new entries only.
- Do not delete, rewrite, or compress older entries.
- For every meaningful change, record what changed and why it changed.

## 2026-04-15 - Repository foundation and agent operating contract

### What changed

- Created the initial SDD repository structure under `.specs/`.
- Copied the minimum upstream reference artifacts into `reference/upstream/` and `tools/`.
- Wrote the initial repository foundation documents:
  - `README.md`
  - `.specs/plans/omnivoice-v2.design.md`
  - `.specs/analysis/analysis-initialize-omnivoice-v2-specification-foundation.md`
  - `.specs/context/llm-handoff.md`
  - `.specs/tasks/todo/initialize-omnivoice-v2-specification-foundation.docs.md`
- Standardized the repository-authored documentation to English.
- Added `AGENTS.md` as the canonical startup guide for future sessions.
- Added `CLAUDE.md` as a lightweight pointer to `AGENTS.md`.
- Added `ACTIVITY_LOG.md` as the append-only documentation contract for all future work.

### Why it changed

- The project needs to be continuation-safe across context resets and across different LLM sessions.
- The old workspace must remain reference-only; the new repository needs its own local operating context.
- Future implementation work depends on stable operating rules, a clear architecture target, and durable handoff documents.
- The repository is intended for GitHub, so the authored documentation needs to be in English.

### Notes

- `tools/Start-OmniVoice-AMD.ps1` is currently a copied reference script, not yet a validated V2 launcher.
- No product implementation code has been started yet.

## 2026-04-15 - Git contract and defensive ignore policy

### What changed

- Added the live repository URL to `AGENTS.md`.
- Tightened the commit contract in `AGENTS.md` to require explicit user approval before any commit, push, PR, amend, force-push, tag, or history rewrite.
- Added the repository URL to `README.md`.
- Added a security-focused `.gitignore`.

### Why it changed

- The repository now has a canonical GitHub destination and the operating rules need to reflect that.
- The user requires clear guardrails so no AI session can commit or publish changes without explicit approval.
- The repository needs a defensive ignore policy to reduce the chance of leaking API keys, local credentials, certificates, virtual environments, caches, or other sensitive local artifacts.

## 2026-04-15 - Git initialization and first repository publish

### What changed

- Initialized the local Git repository in `Omnivoice-V2`.
- Connected the local repository to `https://github.com/moesuito/omnivoice-v2`.
- Preserved the remote `LICENSE` commit and prepared the repository foundation files for the first project commit on top of it.

### Why it changed

- The project needs a canonical Git history so development can continue in a new session without local-only drift.
- The remote repository already existed, so the local repository needed to attach safely without overwriting upstream history.
