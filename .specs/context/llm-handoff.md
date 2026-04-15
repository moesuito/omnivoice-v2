# LLM Handoff

## Read This First

If you are continuing OmniVoice V2, read these files in this order:

1. `AGENTS.md`
2. `ACTIVITY_LOG.md`
3. `README.md`
4. `.specs/plans/omnivoice-v2.design.md`
5. `.specs/analysis/analysis-initialize-omnivoice-v2-specification-foundation.md`
6. `.specs/tasks/todo/initialize-omnivoice-v2-specification-foundation.docs.md`

## Startup Reply Contract

The first reply after a context reset must briefly summarize:

- what the project is
- what has already been completed
- what is currently next or in progress
- what open decisions or blockers remain

## Project Identity

OmniVoice V2 is a product-owned, local-first desktop version of OmniVoice.

Core goals:

- custom frontend
- Windows-first delivery
- local backend
- persistent voice clone profiles
- reusable voice design presets
- promotion of approved designed voices into persistent profiles

## Hard Rules

- work only inside `D:\Antigravity\omnivoice\Omnivoice-V2`
- do not operate directly inside `D:\Antigravity\omnivoice\OmniVoice-upstream`
- if something from the earlier workspace is needed, copy it into V2 first
- keep documentation in English
- append to `ACTIVITY_LOG.md` for every meaningful change
- never delete or rewrite prior log entries

## What Is Already Settled

- the upstream frontend is thin and replaceable
- `VoiceClonePrompt` is the best technical foundation for persistent clone profiles
- current voice design is driven by `instruct`, not by a native persistent identity
- the "faster second generation" behavior in the upstream demo looks like session cache, not a saved profile

## Recommended Next Execution Track

### Immediate Next Task

Define the runtime boundary between the desktop shell and the local backend:

- IPC contract
- profile storage format
- application data directory layout

### After That

- design the Tauri shell skeleton
- design the voice library
- implement persistent clone profiles
- implement the design promotion flow

## Local Reference Assets

- `tools/Start-OmniVoice-AMD.ps1`
- `reference/upstream/README.md`
- `reference/upstream/docs/voice-design.md`

## Important Distinctions

- `voice clone profile`
  - durable product asset
- `voice design preset`
  - reusable textual configuration
- `session cache`
  - temporary runtime acceleration

Do not confuse these three concepts when continuing the project.
