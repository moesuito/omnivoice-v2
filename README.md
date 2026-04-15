# OmniVoice V2

OmniVoice V2 is a product-focused desktop layer built around OmniVoice. The goal is not to replace the upstream inference core in the short term, but to turn it into a reusable local-first application with a custom interface, persistent voice assets, and a clear delivery path for Windows first.

Repository URL: [moesuito/omnivoice-v2](https://github.com/moesuito/omnivoice-v2)

## Status

- Stage: specification and documentation foundation
- Product implementation: not started yet
- Target runtime: Tauri desktop shell + local Python backend
- License target: Apache-2.0 (`LICENSE` file to be added)

## Why This Repository Exists

The upstream project already proves the core capabilities:

- zero-shot multilingual TTS
- voice cloning
- voice design

This repository exists to solve the product-layer gaps that the upstream demo does not solve out of the box:

- custom desktop UX
- persistent voice clone profiles
- reusable voice design presets
- a promotion flow from designed voice to reusable clone profile
- local operational continuity across sessions

## Scope

The initial scope is:

- custom desktop interface
- local execution
- persistent voice clone profiles
- persistent voice design presets
- design-to-clone promotion flow
- Windows-first delivery

Out of scope for the first milestone:

- training a new model from scratch
- replacing the core inference model
- simultaneous support for every target platform and hardware stack

## Architecture at a Glance

- **Desktop shell**: Tauri
- **Local backend**: Python runtime for inference, profile creation, IPC, and job orchestration
- **Voice asset store**: persistent clone profiles, design presets, promoted designs, source assets, and metadata
- **Operational distinction**: session cache is not the same as a durable product asset

## Current Technical Conclusions

- The upstream frontend is thin and replaceable.
- Persistent clone profiles are technically viable because the core exposes a reusable `VoiceClonePrompt`.
- Voice design is currently instruction-driven (`instruct`), not a native persistent voice identity.
- The faster second generation observed in the upstream demo is most likely session warm-up, not true persisted product state.

## Documentation Map

Read these files in this order when continuing the project:

1. `AGENTS.md`
   - agent startup contract and repository operating rules
2. `ACTIVITY_LOG.md`
   - append-only history of what changed and why
3. `.specs/context/llm-handoff.md`
   - fastest continuation brief for a new session
4. `.specs/plans/omnivoice-v2.design.md`
   - target architecture, phases, and delivery strategy
5. `.specs/analysis/analysis-initialize-omnivoice-v2-specification-foundation.md`
   - upstream findings, constraints, and risks
6. `.specs/tasks/todo/initialize-omnivoice-v2-specification-foundation.docs.md`
   - root specification task for the repository foundation

## Repository Layout

- `AGENTS.md`
  - canonical agent-facing quick-start instructions
- `ACTIVITY_LOG.md`
  - append-only operational record
- `.specs/`
  - SDD workspace for plans, analysis, context, and task artifacts
- `reference/upstream/`
  - local copies of the minimum upstream reference documents
- `tools/`
  - copied utility scripts from the earlier workspace

## Working Rules

- Never operate directly inside `D:\Antigravity\omnivoice\OmniVoice-upstream`.
- If anything reusable is needed from the earlier workspace, copy it into `Omnivoice-V2` first.
- Keep repository documentation in English.
- Update `ACTIVITY_LOG.md` for every meaningful change.
- Do not commit, push, tag, open pull requests, amend commits, or rewrite Git history without explicit user approval.

## Reference Assets

The repository already includes local copies of the minimum upstream references:

- `reference/upstream/README.md`
- `reference/upstream/docs/voice-design.md`
- `tools/Start-OmniVoice-AMD.ps1`

Note: `tools/Start-OmniVoice-AMD.ps1` is currently a copied reference artifact, not a validated V2 runtime launcher yet.

## Roadmap

1. Define the runtime boundary between the Tauri shell and the local Python backend.
2. Define IPC contracts, profile storage format, and application data layout.
3. Scaffold the desktop shell and backend contract.
4. Build the voice library and persistent clone profile workflow.
5. Build design preset management and the promotion flow.
6. Package the Windows release, then evaluate macOS.

## Acknowledgements

OmniVoice V2 is informed by the OmniVoice upstream project and uses copied local reference material from that codebase for analysis and planning.
