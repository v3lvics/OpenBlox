# OpenFX

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Build a reusable effect and see its cost before release.**

An effects artist wants a ground impact that reads clearly on a low-end phone. The same effect must support different surface colors and intensity values without maintaining separate copies.

## A complete session

1. Pick an impact point and normal. Connect a burst, beam ring, debris mesh and light to a trigger. The graph shows dependencies while the timeline controls delays and duration.
2. Expose tint, radius, seed and intensity. Preview repeatable emission schedules on sand and rock. Scrub the first half-second and solo the silhouette.
3. Choose a mobile variant. Remove secondary particles, shorten the light and preserve the gameplay cue. Inspect estimated peak counts alongside measured device results.
4. Publish an effect preset with the free playback module. Trigger it from an animation marker, cancel midway and inspect the cleanup report.

## How it would work

Separate effect definitions from play instances. Validate typed ports, a finite lifetime and a cycle-free execution order. Compile into a timed list of emissions and property changes. Give each run a cancellation token and reset pooled attachments, trails, lights and connections before reuse.

Estimate simultaneous particles from rate, burst and lifetime. Screen coverage and transparency can dominate actual render cost, so report estimates separately from measurements. Reconstruct a preview by replaying from a checkpoint. Do not promise pixel-identical particle positions across devices. [ParticleEmitter](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter) · [Performance guidance](https://create.roblox.com/docs/performance-optimization/design)

## Community roadmap · MIT

1. **First usable release** Sequence ParticleEmitters, beams and trails, edit curves and gradients, save presets and export a cancellable effect.
2. **Production workflow** Add a visual graph, mesh and flipbook cues, camera and light tracks, parameter binding, pooling and quality variants.
3. **Advanced free tools** Add reusable subgraphs, surface-aware triggers, trail paths, frame-budget warnings and timing exchange with OpenAnimator and OpenCinematic.

## Distribution plan

Keep graph editing, profiling and playback free. Evaluate local Pro variant generation first. Expensive simulation jobs could later use Desktop with a portable bake file. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Simulation baking and optimization.** Bake complex debris trajectories and procedural lightning paths to portable samples. Compare several simplified versions against a reference, then pick a variant by device measurements. Test batch production of 40 material variants with artist-defined bounds.

Community keeps the graph, manual variants, performance readouts and playback. Bake results must include ordinary tracks with no paid runtime dependency.

## Competitive research

[Arc](https://devforum.roblox.com/t/arc-a-vfx-animation-plugin/4903133) advertises frame-based bursts and particle preview. [VFX Forge](https://devforum.roblox.com/t/plugin-vfx-forge-an-advanced-custom-vfx-system/3867553) combines a library with editable effect properties. [VFX Suite](https://create.roblox.com/store/asset/14328968969/VFX-Suite) covers curve editing, resizing and retiming.

Compare the work needed to reuse an effect at a different scale, cancel it safely and verify a cheaper mobile version. Count manual fixes after export.

## Acceptance and comparison tasks

- Move the impact marker by 100 ms. Confirm every linked burst moves once, including after reverse scrubbing.
- Start 50 overlapping impacts and cancel half. After the longest lifetime, verify no active emitters, callbacks or borrowed objects remain.
- Compare mobile and full variants on the same device with a fixed camera. Record frame-time percentiles and whether viewers can identify impact direction.
