# OmniVoice V2 Design

## Objective

Build a product-owned version of OmniVoice as a local-first desktop application with a custom interface, reusable voice assets, and documentation strong enough for handoff across multiple LLM sessions.

## Product Goal

The short-term goal is not to replace the upstream inference core. The goal is to wrap that core in a stronger product experience with:

- a custom UX
- persistent voice assets
- local execution
- continuity across application restarts
- a delivery strategy optimized for Windows first

## Non-Goals

The first milestone does not include:

- reimplementing the inference model
- training a new model from scratch
- simultaneous support for every target platform
- solving packaging for all hardware combinations on day one

## Technical Baseline

Based on the upstream reading already completed:

- the current frontend is only a thin Gradio layer
- the core already accepts a reusable `voice_clone_prompt`
- voice design is driven by `instruct`
- repeating the same `instruct` does not guarantee the same exact voice identity
- the performance gain observed between first and second generations in the upstream demo looks like warm session behavior, not product-grade persistence

## Proposed Product Architecture

### 1. Desktop Shell

Tauri is the recommended desktop shell.

Responsibilities:

- application window and navigation
- local settings management
- UI orchestration
- IPC with the local backend

### 2. Local Backend Worker

A local Python backend hosts the inference runtime and exposes a local API to the shell.

Responsibilities:

- load model and tokenizers
- run inference
- create `VoiceClonePrompt`
- materialize and rehydrate persisted voice assets
- manage the local job queue
- handle logs and runtime errors

### 3. Voice Asset Store

The product must keep these concepts separate:

- `voice clone profile`
  - durable product asset, ready for reuse
- `voice design preset`
  - reusable textual preset, not a fixed identity
- `session cache`
  - temporary runtime acceleration, not reusable across restarts

Recommended storage model:

- store clone profiles under local application data
- version metadata with model, tokenizer, and format hashes
- store source artifacts when available:
  - reference audio
  - reference text
  - profile labels

### 4. Promotion Flow for Designed Voices

The upstream implementation does not appear to expose a native persistent identity for voice design. The recommended product flow is:

1. the user creates a voice through `voice design`
2. the system generates a short sample
3. the user approves the result
4. the approved sample becomes the source for `voice clone`
5. the backend creates a reusable persistent profile

This turns a designed voice into a durable operational asset.

## Documentation and Continuity Contract

The repository must always maintain:

- a concise `AGENTS.md` for startup behavior
- an append-only `ACTIVITY_LOG.md`
- a current handoff file under `.specs/context/`

Every meaningful documentation or implementation change must update the relevant source document and append a new activity log entry in the same turn.

## Platform Strategy

### Phase 1

Windows first.

Technical priority:

- Windows NVIDIA
- Windows AMD as a supported but higher-risk path

### Phase 2

macOS.

Reason for delay:

- the product should stabilize shell, backend, persistence, and Windows packaging first
- Apple Silicon needs separate runtime, packaging, and UX validation

## UX Modules

Recommended MVP modules:

- home dashboard
- voice clone
- voice design
- voice library
- sample player and comparison view
- generation queue
- settings

## Storage Model

Each voice asset should carry:

- id
- human-friendly name
- type
  - clone
  - design preset
  - promoted design
- source
  - audio file
  - textual preset
  - promoted sample
- compatibility metadata
  - model
  - tokenizer
  - device profile
- timestamps
- user-defined tags

## Delivery Phases

### Phase 0 - Specification Foundation

- repository documentation
- project rules
- technical baseline

### Phase 1 - Runtime Boundary

- define the local Python process
- define IPC contracts
- define the persisted profile format

### Phase 2 - UX Skeleton

- Tauri shell
- navigation
- loading, error, and queue states

### Phase 3 - Voice Library

- save clone profiles
- list, rename, delete, duplicate
- attach sample, metadata, and tags

### Phase 4 - Design Promotion Flow

- save design presets
- promote approved designed voices into persistent profiles

### Phase 5 - Packaging and Distribution

- package the Windows build
- validate NVIDIA and AMD paths
- harden operational delivery

## Key Risks

- persisted profile formats may break across core version changes
- design promotion quality depends on careful sample selection
- Windows ROCm remains the most sensitive packaging path
- Tauri reduces shell complexity, but not Python runtime complexity

## Decision Summary

- adopt Tauri as the desktop shell
- keep a local Python backend
- treat persistent voice clone profiles as a first-class feature
- treat persistent voice design as a combination of textual presets and a promotion flow
- operate only inside `Omnivoice-V2`, using copied local references when needed
