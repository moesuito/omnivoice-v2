---
title: Initialize OmniVoice V2 specification and planning foundation
---

## Request Summary

Create the documentation and planning foundation for `Omnivoice-V2` using Spec Driven Development, without operational dependence on the earlier workspace. The new repository must be usable by future chats and future LLM sessions without relying on prior conversation context.

## Description

This task establishes the documentation-first foundation of OmniVoice V2 inside `Omnivoice-V2`. It defines the product vision, consolidates the upstream technical findings already gathered, records the current constraints and risks, creates the handoff path for other LLMs, and prepares the repository for later implementation phases.

The target product is a local-first desktop application with:

- a custom frontend
- a Windows-first delivery strategy
- a local backend that orchestrates inference
- persistent voice clone profiles
- reusable voice design presets
- a clear distinction between session cache and true persistence

## Acceptance Criteria

- An initial `.specs/` structure exists inside `Omnivoice-V2`.
- A design document exists with product vision, target architecture, phases, and non-goals.
- A technical analysis document exists and consolidates the upstream findings.
- A handoff document exists for continuity across chats and LLMs.
- A root `AGENTS.md` exists and defines startup behavior for future sessions.
- An append-only `ACTIVITY_LOG.md` exists and is part of the repository operating contract.
- Local copies of the minimum reference artifacts from the earlier workspace exist inside `Omnivoice-V2`.
- Repository documentation is standardized in English.
- The documentation explicitly records the rule to never operate directly in the old workspace.
- The documentation clearly differentiates:
  - voice design preset
  - persistent voice clone profile
  - session cache versus true persistence

## Architecture Overview

This task does not implement the final product. It creates the minimum durable documentation architecture required to enable phased execution later.

The repository foundation must cover:

- product context
- technical baseline
- high-level target architecture
- phased roadmap
- platform constraints
- future decision points
- operating rules for future agent sessions

All references copied from the earlier workspace must live inside `Omnivoice-V2` so future sessions can work from this repository root alone.

## Expected Changes

- Create or upgrade `README.md`
- Create `AGENTS.md`
- Create `CLAUDE.md` as a lightweight pointer to `AGENTS.md`
- Create `ACTIVITY_LOG.md`
- Create `.specs/tasks/todo/initialize-omnivoice-v2-specification-foundation.docs.md`
- Create `.specs/plans/omnivoice-v2.design.md`
- Create `.specs/analysis/analysis-initialize-omnivoice-v2-specification-foundation.md`
- Create `.specs/context/llm-handoff.md`
- Copy `Start-OmniVoice-AMD.ps1` into `tools/`
- Copy the minimum upstream references into `reference/upstream/`

## Implementation Process

### Step 1 - Create the minimum SDD structure

Success criteria:

- `.specs/tasks/`, `.specs/analysis/`, `.specs/plans/`, `.specs/context/`, and `tools/` exist.
- The repository can be understood without opening the old workspace.

### Step 2 - Consolidate the technical baseline

Success criteria:

- The analysis records that the upstream frontend is thin.
- The analysis records that `VoiceClonePrompt` is reusable in the core.
- The analysis records that current voice design is driven by `instruct`, not by a native persistent voice identity.
- The analysis records the platform risk difference between Windows NVIDIA and Windows AMD.

### Step 3 - Define the product design

Success criteria:

- The design defines the desktop shell, local backend, voice asset storage, and phased roadmap.
- The design describes the recommended flow for promoting a designed voice into a persistent clone profile.
- The design explicitly distinguishes MVP, later phases, and deferred work.

### Step 4 - Establish continuity contracts

Success criteria:

- A handoff file exists with context, decisions, restrictions, and next steps.
- `AGENTS.md` defines what a new session must read first and what the first reply must contain.
- `ACTIVITY_LOG.md` defines append-only operational documentation.

## Risks

- Persisted profile compatibility may depend on model and tokenizer version matching.
- Voice design does not appear to expose a native persistent identity in the upstream implementation.
- Windows ROCm packaging remains riskier than CUDA packaging.
- Tauri simplifies desktop delivery, but it does not remove the need for a robust local Python backend.

## Definition of Done

- `Omnivoice-V2` contains enough local documentation to enable autonomous continuation.
- A new chat can understand the product vision, target architecture, operating rules, and next execution track by reading the repository files only.

## Verification

### Verification Level

Per-item review

### Verification Checklist

- Verify that all listed artifacts exist inside `Omnivoice-V2`.
- Verify that no document instructs the agent to operate directly in the old workspace.
- Verify that the design and the analysis are consistent with each other.
- Verify that `AGENTS.md` is concise and points to the correct startup files.
- Verify that `ACTIVITY_LOG.md` is append-only in structure and wording.
