# Agent Instructions

## Project
- OmniVoice V2 is a product-owned OmniVoice desktop app.
- Core goals: custom UI, local-first runtime, persistent clone profiles, reusable design presets, Windows-first delivery.
- Work only inside `Omnivoice-V2/`.

## Start Here
- Read in this order:
  1. `AGENTS.md` - startup contract and repository rules
  2. `ACTIVITY_LOG.md` - append-only history of changes and reasons
  3. `README.md` - project overview, status, scope, roadmap
  4. `.specs/context/llm-handoff.md` - fastest continuation brief
  5. `.specs/plans/omnivoice-v2.design.md` - target architecture and phases
  6. `.specs/analysis/analysis-initialize-omnivoice-v2-specification-foundation.md` - upstream findings and risks

## First Reply Contract
- The first reply after a context reset must briefly summarize:
  - what the project is
  - what has already been completed
  - what is currently next or in progress
  - what open decisions or blockers remain

## Documentation Contract
- Keep repository documentation in English.
- For every meaningful change, append a dated entry to `ACTIVITY_LOG.md`.
- Never delete or rewrite old log entries.
- If specs, rules, or architecture change, update the relevant document in the same turn.

## Workspace Contract
- Never operate directly inside `D:\Antigravity\omnivoice\OmniVoice-upstream`.
- If something reusable is needed from the earlier workspace, copy it into `Omnivoice-V2` first.
- Treat `tools/Start-OmniVoice-AMD.ps1` as a copied reference until the V2 runtime is defined.

## Git Contract
- Repository URL: `https://github.com/moesuito/omnivoice-v2`
- Do not create a commit unless the user explicitly approves a commit in the current thread.
- Before any approved commit, summarize the exact files to be committed and the proposed commit message.
- Stage only files relevant to the approved scope.
- Do not push, tag, open a PR, amend a commit, force-push, or rewrite history without explicit user approval.

## Package Manager
- Not established yet. Do not invent install, build, lint, or test commands before scaffolding exists.

## File-Scoped Commands
- Not established yet. Add canonical file-scoped commands after the first runnable shell/backend scaffold exists.
