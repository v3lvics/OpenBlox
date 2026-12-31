# Proposed shared architecture

[Planning index](../README.md) · [Current code](../Architecture.md)

The existing toolbar and selection helper are the starting point. The following contracts describe future work. Introduce a shared abstraction only after a real tool exercises it.

## Product boundaries

| Owner | Owns | Exchanges |
| --- | --- | --- |
| OpenHub | Command discovery, workspace preferences and compatibility | Module descriptors and capability reports |
| OpenRig | Skeleton identity, rest pose and semantic joint names | Rig profile consumed by OpenAnimator |
| OpenAnimator | Poses, clips, markers and contact constraints | Baked clips and named cues |
| OpenCinematic | Cast, shots, scene origin and exits | Role bindings, cue schedule and playback data |
| OpenFX | Effect graphs, budgets and quality tiers | Compiled effect presets |
| OpenDesigner | Components, styles, UI states and fixtures | Native instance trees and transition tracks |
| OpenBuilder | Kit sockets, path rules and authored overrides | Paths, footprints and exclusion regions |
| OpenTerrain | Seeded layers, masks and terrain patches | Height samples, material maps and change previews |
| OpenScript | Templates, generated baselines and source edits | Typed contracts and optional instrumentation points |
| OpenDebug | Trace sessions and local replay | Sanitized events and diagnostics |
| OpenData | Schema checks, rehearsal and recovery records | Synthetic fixture shapes and redacted reports |

## One workflow to prove the design

A team stages a rescue sequence. A mechanic grabs a lever, sparks fly and a gate opens. The demo should fit in a blank place and use original sample assets.

1. OpenRig exports a profile that identifies the wrist and lever socket. OpenAnimator pins the wrist, bakes a clip and emits a named lever cue.
2. OpenCinematic binds the mechanic role and plays the clip at the scene origin. OpenFX uses the cue to emit sparks. OpenDesigner shows a localized skip control.
3. OpenScript generates the optional handler signatures. The server independently validates the gameplay action. A visual marker alone cannot open a gate or grant a reward.
4. OpenDebug correlates one accepted action and one rejected duplicate. OpenData supplies synthetic progress records for both tests.
5. OpenBuilder relocates the gate. OpenTerrain preserves its footprint during a regeneration. OpenHub reports any incompatible document versions before opening the revised scene.

This is a long-term integration test. Start by proving the wrist, cue and clip handoff with just two tools.

## Documents and portability

A document header carries a stable ID, kind, schema version, writer version, dependencies, units and optional extensions. A record such as cue C17 can reference actor A2 and clip K9 by stable ID. A display-name change must leave those references intact. Duplicating a subtree remaps internal IDs and asks how to handle links outside it.

Store authoring documents separately from generated gameplay files. Prototype a Studio-native save path and a documented interchange format. Measure document size, open time and Team Create conflicts before choosing defaults. Keep credentials, absolute user paths and imported executable content out of project files.

- **Open.** Validate schema, bounds, finite numbers and references before allocating a large preview. Report unresolved records by human-readable path.
- **Upgrade.** Migrate a copy one schema version at a time. Compare object counts, references and sampled outputs against the original. Preserve the original until the user accepts.
- **Downgrade.** Open unknown required features read-only. Retain optional blocks verbatim where possible. If a reader cannot preserve them, offer a separate baked copy.
- **Concurrent edit.** Compare the base revision immediately before applying. Prompt for a rebase or a copy on conflict. Never silently replace another author’s change.
- **Export.** Include a manifest of required assets, attribution, runtime versions and any unsupported fields. Verify the output with all editors removed.

## Timeline contract

Choose an integer timebase per document and represent frame rate as a rational number. Convert between ticks and display frames at boundaries. Check the timebase supports the requested frame rate. Preserve seconds when changing the display rate unless the author explicitly retimes the take.

Separate sampled values from one-shot effects. A seek evaluates the pose, camera and UI at a chosen tick. Normal forward playback emits cues in the interval after the previous tick through the current tick. Split wrapped intervals at the loop boundary. Give tick-zero events an explicit start policy and a unique key per play, loop and cue. Reverse scrubbing suppresses gameplay side effects.

Start with step, linear and eased scalar channels. Define rotation interpolation and angle wrapping explicitly before adding curve handles. Bake solved constraints to output samples and compare those samples with editor playback. Test 24, 30 and 60 fps, a long frame that crosses several cues, reverse seeks, a loop and cancellation.

## Plugin lifecycle and extension policy

A bundled module advertises a stable ID, supported schema range, commands, optional capabilities and a cleanup contract. Open panels on demand. On close or unload, disconnect listeners, stop preview work and restore temporary scene state. A failing optional capability should disable only affected commands.

Use a separate preview copy for destructive operations. Revalidate targets before applying, refuse changes if a Studio recording cannot start and commit related edits together. External writes, published assets and database actions require their own recovery records. [ChangeHistoryService](https://create.roblox.com/docs/reference/engine/classes/ChangeHistoryService)

Begin with reviewed, bundled extensions. Public integrations exchange versioned data rather than loading arbitrary executable code from documents. Document the supported entry points and add compatibility fixtures before allowing external extension packages. A public build must pass without access to any private package.

## Interface conventions for future design work

Use Studio-native selection and familiar editing gestures. Keep the primary action close to the active object and show the effect of a change before applying it. Link diagnostics directly to affected objects or time ranges. Support narrow docks, keyboard operation, theme changes and reduced motion. Reserve color for emphasis and pair warnings with text. Keep authoring previews distinct from changes to the place. Design actual panels during each app’s development phase.
