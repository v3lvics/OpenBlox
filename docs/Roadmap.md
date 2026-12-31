# OpenBlox roadmap

[Application index](README.md) · [Shared architecture](Product/Shared-Architecture.md) · [Edition plan](Product/Editions.md)

## Current release

[v0.1.0](https://github.com/v3lvics/OpenBlox/releases/tag/v0.1.0) includes a native toolbar, selection traversal, Find Unanchored and automated builds. Run the [Studio checks](Getting-Started.md#check-a-model) before treating the selection command as a tested integration baseline. The rest of this page describes proposed milestones without release dates.

## Proposed sequence

| Phase | Deliverable | Evidence required to move on |
| --- | --- | --- |
| 0 · Planning | Review the eleven specifications, Community boundary and competitor studies | Select a first user workflow, test rigs and comparison tools. Record unresolved product decisions. |
| 1 · Workspace | [OpenHub](Applications/OpenHub.md) launches the existing [OpenBuilder](Applications/OpenBuilder.md) command from a bundled registry | Verify offline startup, module failure isolation, close and reopen, and selection behavior in Studio. |
| 2 · Rig and clip | [OpenRig](Applications/OpenRig.md) supplies a verified skeleton to [OpenAnimator](Applications/OpenAnimator.md) | Save, reopen and export a short clip on R6 and R15. Play it in a clean place without editor dependencies. |
| 3 · Animation | Editable curves, layers, multiple actors and contact constraints | Complete the lantern handoff exercise, compare costs of retiming and test recovery from a missing joint. |
| 4 · Sequencing | [OpenCinematic](Applications/OpenCinematic.md) and [OpenFX](Applications/OpenFX.md) consume shared markers | Test actor substitutions, two-client playback, seeking, cancellation and effect cleanup. |
| 5 · Interface | [OpenDesigner](Applications/OpenDesigner.md) previews existing UI, then adds components and transitions | Validate the inventory across 36 layouts and preserve native children during export. |
| 6 · World building | OpenBuilder sockets and paths feed protection masks to [OpenTerrain](Applications/OpenTerrain.md) | Rebuild a perimeter around a protected village, cancel mid-edit and verify restoration. |
| 7 · Developer tools | [OpenScript](Applications/OpenScript.md) templates, [OpenDebug](Applications/OpenDebug.md) traces and [OpenData](Applications/OpenData.md) fixture rehearsal | Trace a failed placement, preserve manual code during regeneration and recover a synthetic profile. |
| 8 · Paid pilot | Test OpenAnimator Pro batch processing as the first standalone Creator Store candidate | Confirm seller onboarding, pass the [commercial review](Product/Commercialization.md) and demonstrate Community-only handoff. |
| Later · Desktop and Cloud | Evaluate local compute and hosted teamwork separately | Require measured need, a distribution review and a working offline path before choosing either investment. |

These phases prioritize one creative workflow. A contributor can tackle an independent tool sooner if its fixtures and interfaces are ready. OpenDesigner layout checks, OpenBuilder snapping and OpenData offline fixtures have no timeline dependency.

## Highest-risk questions

| Question | Cheapest useful proof | Fallback |
| --- | --- | --- |
| Can a native clip preserve the solved pose and cue times? | Export one elbow bend and one grip marker. Sample the result in a new place. | Bake more samples and supply cue metadata separately. |
| Can workspace modules discover one another safely? | Start with two bundled modules and one incompatible reader. | Keep installation manual and exchange documents explicitly. |
| Can scene edits be rolled back within memory limits? | Cancel a small tile write and compare the affected region cell by cell. | Restrict writes to measured safe chunks and export larger previews. |
| Can a trace correlate accurately across Studio processes? | Send fixture events with known latency and one deliberate gap. | Merge explicitly exported local traces and show timing uncertainty. |
| Can player data be edited safely with a live session owner? | Rehearse a conflicting write against a disposable store and a cooperating game adapter. | Keep unsupported configurations read-only. |

## Release checklist

- **Preview.** Document supported inputs, reproduce the principal workflow in Studio and publish a small original fixture with known limitations.
- **Beta.** Exercise cancellation, failure recovery, a prior-format project, a clean installation and the relevant multiplayer or device scenarios. Record timings and memory on named hardware.
- **Stable.** Complete all critical acceptance tests, verify a Community-only handoff, document migrations, run the build from a clean checkout and check the downloaded artifact. Publish benchmark evidence separately under the [comparison rules](Product/Benchmarks.md).
- **Pro pilot.** Validate team demand, distribution rights, support costs and exit behavior. Keep the public release independently usable.
