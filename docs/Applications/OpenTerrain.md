# OpenTerrain

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Regenerate terrain without burying hand-built locations.**

A level designer needs three valley options around an existing village. The village footprint, bridge approaches and spawn area must remain intact while the river and hills change.

## A complete session

1. Draw a bounded region. Add keep-out masks around buildings and a blend band outside each protected edge. Snapshot the affected cells and review the memory estimate.
2. Stack a base height field, ridges, moisture, river paths and biome rules. Lock the seed, compare low-resolution previews and pin a preferred river crossing.
3. Request a full-resolution change map. Review differences in height, materials and water. Inspect steep paths with OpenBuilder road guides.
4. Apply in bounded chunks with progress and cancellation. Save a recipe and recovery record. Reopen, change only the forest line and preview the affected chunks.

## How it would work

Represent a world as an ordered recipe with generator versions, numeric parameters, seed, masks and region bounds. Use world coordinates when sampling noise so adjacent tiles agree. Include a border of neighboring samples for filters. Rivers require a wider drainage pass before local carving. Allow users to draw a fallback channel where automatic routing fails.

Check current cells against the snapshot before writing. Stop on concurrent edits. Retain the previous material and occupancy of every changed block until verification completes. If interrupted, compare current cells against recorded outputs before rollback so another builder’s edits survive. Prove a safe recovery size on Studio before allowing larger writes. [Terrain API](https://create.roblox.com/docs/reference/engine/classes/Terrain)

## Community roadmap · MIT

1. **First usable release** Generate a seeded region, preview material bands, protect a mask, apply a small bounded edit and restore it.
2. **Production workflow** Add layers, brush masks, lakes, drainage paths, biome painting, user-supplied heightmaps and reproducible vegetation placement.
3. **Advanced free tools** Add a visual recipe graph, tile seam inspection, slope maps, region comparison, local erosion filters and OpenBuilder path exchange.

## Distribution plan

Keep local generation, masks and recovery in Community. Benchmark tiled erosion before choosing a Studio Pro plugin or a separate Desktop worker. Avoid selling a plugin that depends on an unavailable worker. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Large-world processing.** Explore an optional desktop worker for high-resolution hydraulic and thermal simulation, tiled drainage, resumable builds and multiple seed comparisons. Return ordinary height fields, material maps and simplified recipes. Keep terrain usable after removing the worker.

Measure elapsed time, memory and visible seams against a Community build across a 16-tile fixture. Charge for the processing workflow only if it materially reduces iteration time.

## Competitive research

The [Studio Terrain Editor](https://create.roblox.com/docs/studio/terrain-editor) supplies generation and manual editing. [AtlasStudio](https://create.roblox.com/store/asset/90290312189566) is a paid procedural generation reference. [Odyssey](https://create.roblox.com/store/asset/126172314995863) advertises editable low-poly terrain, roads and branching water.

Test protected edits and recovery. Score low-poly and voxel tools separately on output fidelity because their representations differ.

## Acceptance and comparison tasks

- Regenerate a valley twice from a saved seed and generator version. Compare cell hashes per tile, including shared edges.
- Change the seed and verify zero modified cells inside protected masks. Count disconnected river exits at tile boundaries.
- Cancel at 40% and simulate a concurrent change on one tile. Restore owned edits and report the conflict without overwriting it.
