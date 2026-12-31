# Roadmap

The first release includes a native toolbar, selection traversal, Find Unanchored, and automated plugin builds. The remaining features are proposals. Each row describes a first usable milestone.

| Module | Milestone |
| --- | --- |
| Builder | Extend selection tools with snap-point previews for modular builds. |
| Animator | Pose R6 and R15 rigs, save keyframes and scrub playback. |
| Cinematics | Sequence camera positions and preview cuts in Studio. |
| VFX | Preview timed bursts across multiple emitters. |
| UI Designer | Preview a ScreenGui at several screen sizes and flag clipping. |
| Rigging | Visualize Motor6D connections and identify missing endpoints. |
| Terrain | Preview seeded terrain and apply it with undo support. |
| Scripting | Generate typed Luau modules from editable templates. |
| Debugger | Show timing and failure counts for instrumented game code. |
| DataStore | Browse test data read-only before adding version recovery. |

Shared timeline work starts with Animator. Cinematics and VFX can reuse its playback and keyframe model once the interface stabilizes.
