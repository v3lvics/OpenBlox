# OpenBuilder

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Shipped utility · Planned construction workspace.**

The current plugin selects unanchored parts. The planned workspace lets a builder assemble a modular shelter and run a perimeter fence along uneven ground. Moving the gate later should preserve hand-placed decorations.

## A complete session

1. Run Find Unanchored on the selected kit. Inspect the result and distinguish moving parts from mistakes. Set an origin and tag socket types for walls, corners and doorframes.
2. Drag a ghost wall near a foundation. Cycle valid orientations and inspect overlap warnings. Commit a row, then replace one bay with a doorway.
3. Draw a perimeter spline and choose a post kit. Reserve a gap for the gate. Preview slope handling, endpoint spacing and the number of instances.
4. Move the gap and compare additions, removals and retained objects. Protect hand-edited segments, commit one operation or bake a detached model.

## How it would work

Keep kit metadata separate from authored models. A socket stores local frame, category, allowed mates and rotation increments. Solve placement by aligning compatible frames. Rank candidates by distance and angle, then stabilize the selection until the pointer leaves a tolerance band. Test oriented bounds first and let the builder inspect conservative warnings.

Sample paths by accumulated distance. Track generated pieces by recipe, segment and slot with an override list. If a changed spline invalidates slot identity, show conflicts before replacing pieces. A repeated build with identical input should create zero new objects.

## Community roadmap · MIT

1. **First usable release** The shipped Find Unanchored command checks the Anchored property only. Next add editable socket overlays, ghost alignment and undoable placement. [Current behavior](../Getting-Started.md)
2. **Production workflow** Add grid and angle tools, precise pivots, measurement, arrays, mirrored copies, spline fences, roads, cables and seeded scatter.
3. **Advanced free tools** Add saved kit rules, linked replacement previews, collision reports, terrain-aware paths and portable building recipes.

## Distribution plan

Keep kit editing and single-building workflows in Community. Pro could apply district rules within Studio and export ordinary models. Evaluate Desktop for city-scale layout searches. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Parametric districts.** Define frontage, floor count, corner rules and setbacks. Generate editable building alternatives from a user-owned kit, preserve marked landmarks and compare instance budgets. Evaluate on a block of 20 buildings with a revised street boundary.

Community retains custom kits, sockets, paths, scatter and individual recipes. Pro automates layout across many connected structures and bakes normal models.

## Competitive research

[BetterSnap](https://devforum.roblox.com/t/bettersnap-plugin-model-and-part-smart-snapper-tool/1930079) addresses point-based placement. [PathStudio](https://devforum.roblox.com/t/plugin-pathstudio-roads-rivers-and-props-from-one-spline/4942940) uses a shared spline for roads and props. [F3X](https://devforum.roblox.com/t/building-tools-by-f3x/1273) is a reference for direct building tools.

Compare the second editing pass. Count lost overrides and time to replace a kit after a road changes shape.

## Acceptance and comparison tasks

- Snap 30 wall segments into a closed loop. Measure closure error and verify the gate still opens.
- Change the path length twice and regenerate. Confirm protected decorations survive and a second identical run creates no duplicates.
- Undo a mixed insert and replacement. Compare parentage, pivots, properties and selection with the original fixture.
