# Community and Pro

[Planning index](../README.md) · [Ownership and sales](Commercialization.md) · [Release scorecard](Benchmarks.md)

**Product direction.** A solo creator should be able to finish, ship, maintain and monetize a game with Community. Pro should pay for itself through work a team repeats often. Individual features and prices are hypotheses until tested.

## What goes where

| Product | Distribution | Availability and responsibility |
| --- | --- | --- |
| OpenBlox Community | Public MIT source and free GitHub releases, with a free Creator Store listing planned | The current release includes Find Unanchored. Community owns the local workspace, core authoring tools, data formats and exported runtimes. |
| OpenBlox Pro | Separately authored proprietary plugins sold individually through the Roblox Creator Store | First commercial route after validation. A one-time purchase should deliver the advertised local operation in Studio. |
| OpenBlox Desktop | Optional future companion, distributed separately | Consider for native processing, local project folders and package preparation when Studio limits have been measured. |
| OpenBlox Cloud | Optional future hosted services | Consider for shared history, managed jobs and team coordination. Evaluate recurring charges against actual operating costs. |

Community and Pro are editor editions. Desktop and Cloud describe where future work could run. Local editing, existing exports and in-game playback must work without either service. A buyer should be able to identify exactly what a paid Studio plugin does on its own before purchasing.

OpenHub will surface available commands from its own bundle. Studio manages separately installed plugins. Until a supported integration is demonstrated, users exchange versioned documents and open each package through Studio. [Package and sales rules](Commercialization.md)

## Where the line falls

| App | Free, open-source Community target | Potential paid work | Evidence a team would pay |
| --- | --- | --- | --- |
| [OpenAnimator](../Applications/OpenAnimator.md) | Multi-rig, curves, layers, IK, contact pins, manual retarget and export | Batch retargeting and capture cleanup | Time to adapt 30 clips to three rigs |
| [OpenDesigner](../Applications/OpenDesigner.md) | Responsive canvas, components, themes, animations and native export | Versioned design-system releases and visual review queues | Time to update 20 screens without losing overrides |
| [OpenCinematic](../Applications/OpenCinematic.md) | Multi-actor editing, runtime casting, skip, branches and subtitles | Multi-take review and automated shot checks | Review time and missed occlusions per sequence |
| [OpenFX](../Applications/OpenFX.md) | Node graph, curves, quality variants, pooling and playback | Simulation bakes and optimization across presets | Artist hours per set of 40 material variants |
| [OpenRig](../Applications/OpenRig.md) | Diagnostics, joint editing, symmetry, mappings and repair | Batch skeleton conversion and exception review | Manual fixes per 25 character variants |
| [OpenTerrain](../Applications/OpenTerrain.md) | Seeds, masks, rivers, layers, local generation and recovery | Tiled simulation worker and resumable queues | Iteration time for 16 adjoining tiles |
| [OpenBuilder](../Applications/OpenBuilder.md) | Snapping, splines, arrays, scatter and editable kit rules | District layout and multi-building regeneration | Rework after a street boundary changes |
| [OpenScript](../Applications/OpenScript.md) | Typed generators, diffs, docs, dependency graph and tests | Organization templates and cross-repository migrations | Review effort across ten projects |
| [OpenDebug](../Applications/OpenDebug.md) | Local traces, replay, comparison, redaction and export | Hosted trends, build comparisons and issue assignment | Time to isolate a regression across a month of runs |
| [OpenData](../Applications/OpenData.md) | Local validation, migration rehearsal, backups and supported restore | Managed schedules, approvals, retention and audit operations | Recovery drill success and operator time |
| [OpenHub](../Applications/OpenHub.md) | Launch, preferences, compatibility, local manifests and recovery | Managed rollout and organization policy | Time to onboard and recover a team workspace |

## Community commitments

- Maintain public source, build instructions, tests, schemas, extension interfaces and every runtime needed by exported games under MIT. Document required third-party notices separately.
- Allow unlimited local projects, seats, exports and commercial game use. Keep exports clean and usable offline. Online platform operations still require the appropriate platform access.
- Keep essential safety, accessibility, privacy, compatibility readers, bug fixes, backup and undo in Community. Publish fixes to affected free components first or alongside Pro.
- Preserve released free capabilities. If a capability must be retired for platform reasons, explain why and provide a migration path.
- A Community contributor can build and test each public tool from a clean checkout without credentials for private repositories.

## Handoff between editions

An artist runs a paid motion cleanup on Monday and hands the result to a Community teammate on Tuesday. Deliver the editable sampled keys, the original source take and the mapping report. Advanced solver settings may travel in an optional extension block. The teammate can adjust keys, republish and finish the game. If the edit invalidates an advanced cache, label it stale and preserve the metadata.

Repeat that handoff for each proposed paid feature. Disable Pro, disconnect the network, reopen a copy, make an ordinary edit and play the result. Inspect the exported place for account checks, missing paid libraries and credentials. A failure blocks the paid release.

## Deciding when to build Pro

1. Get the Community workflow through its safety and quality gates. Observe five independent teams running the proposed paid task with free tools.
2. Count how often the work repeats and what it costs in active minutes, compute and mistakes. Pilot a manual service or prototype against the same inputs.
3. For the first batch tool, target at least 50% lower median active time, equivalent output quality and three teams willing to pilot at a stated price. Record teams that declined and why.
4. Publish the exact edition boundary, export example, support window and cancellation behavior before taking payment. Keep speculative ideas out of the store listing.

These thresholds are proposed product decisions. There are no sales, adoption figures or benchmark wins implied by this plan.
