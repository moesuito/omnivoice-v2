# Analysis - Initialize OmniVoice V2 Specification Foundation

## Purpose

Consolidate the upstream technical findings already gathered and turn them into a durable local baseline for OmniVoice V2.

## Source Artifacts Copied Into OmniVoice V2

- `tools/Start-OmniVoice-AMD.ps1`
- `reference/upstream/README.md`
- `reference/upstream/docs/voice-design.md`

These files exist to avoid operational dependence on the old workspace in future sessions.

## Upstream Findings That Matter

### 1. The current frontend is thin

The current Gradio app mostly collects inputs, creates `voice_clone_prompt` when needed, and calls `model.generate(...)`.

Implication:

- building a custom frontend is viable
- Tauri can replace Gradio without requiring a rewrite of the inference core

### 2. Persistent voice cloning is technically promising

The core exposes a reusable type named `VoiceClonePrompt`.

Implication:

- the technical foundation exists for saved clone profiles
- the current demo does not materialize this as a product feature
- V2 should turn this reusable object into a durable application asset

### 3. Persistent voice design does not appear to be native

The current voice design flow uses textual `instruct` conditioning.

Implication:

- saving design presets is straightforward
- saving the exact resulting voice identity as a fixed reusable asset does not appear to be a native upstream feature
- the recommended path is to generate a sample and promote it into a persistent clone profile

### 4. Session cache is not the same as persistence

The faster second generation observed when reusing the same audio most likely comes from:

- the model already being loaded
- ASR already being loaded
- tokenizers already being active
- GPU kernels already being warmed up

Implication:

- the current system may look like it "learns and remembers", but that does not mean it saved a durable profile
- V2 must clearly separate:
  - session cache
  - persistent voice profile

### 5. Windows-first is the right delivery order

The desired product prioritizes Windows.

Technical reading:

- NVIDIA is the lower-risk path
- AMD is supportable, but requires more care in packaging and distribution
- macOS should follow only after the local runtime and persistence model are stable

## Product Constraints

- never operate directly inside `OmniVoice-upstream`
- anything reusable must be copied into `Omnivoice-V2`
- documentation must be sufficient for continuity by other LLMs
- this phase is specification and planning only

## Recommended Reuse Strategy

### Copy and Keep Local

- validated AMD launcher script
- essential upstream documentation
- future API notes and validated utility scripts

### Do Not Copy Yet

- the full upstream repository as a new working base
- old virtual environments
- heavy caches
- temporary inference artifacts

## Reference Script Note

`tools/Start-OmniVoice-AMD.ps1` is currently a copied reference artifact. It should not be treated as the V2 runtime launcher until the V2 runtime boundary and directory layout are defined.

## Risks To Track

- compatibility of persisted profiles across model versions
- dependence on a local Python runtime
- Windows AMD packaging complexity
- lack of a native persistent identity path in voice design

## Recommendation

The project should proceed as:

- Tauri for the desktop shell
- local Python for the backend
- a voice library as a central feature
- a promotion flow that turns a designed voice into a reusable persistent profile
