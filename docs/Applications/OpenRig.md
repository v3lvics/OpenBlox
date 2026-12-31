# OpenRig

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Diagnose a broken character before anyone animates it.**

A rigger receives a model with a missing elbow connection and two identically named hands. The animator needs a reliable skeleton map and a way to confirm that repairs preserve the rest pose.

## A complete session

1. Select a root. Switch between a joint graph and viewport overlays for local axes, anchors and disconnected components. Pick a warning to highlight both endpoints.
2. Drag a proposed link from upper arm to lower arm. Preview the pivot using matching attachments or choose it manually. Compare the rest pose on a ghost copy.
3. Pair left and right limbs, set a mirror plane and test the arm through a pose sweep. Confirm each correction and apply the accepted set in one undoable operation.
4. Save a named skeleton profile. OpenAnimator imports semantic roles and bind transforms, with unresolved roles shown for manual mapping.

## How it would work

Build a directed graph of pose joints. Keep welds, decorative attachments and control constraints in separate views. Detect missing endpoints, self-links, cycles, unreachable limbs, multiple parents and ambiguous labels. Compare bind-space transforms before and after repair. Recompute the complementary offset when moving a pivot to preserve world pose.

Model Motor6D rigs and bone hierarchies separately. A bone link does not imply editable mesh weights. Gate bone mutation on an API proof and keep inspection available. Automatic fixes need a unique match. If two hands fit, present both and stop.

## Community roadmap · MIT

1. **First usable release** Inspect Motor6Ds, create and adjust joints, diagnose broken references and export a map with a rest-pose check.
2. **Production workflow** Add paired editing, customizable axes, joint templates, IK chain setup, pose sweeps and bone inspection.
3. **Advanced free tools** Add mechanical and creature profiles, user-authored facial control maps, topology comparison and retargeting hints for OpenAnimator.

## Distribution plan

Keep individual repairs and profile export free. A paid Studio tool could compare and convert many selected models to a shared template. Consider Desktop only for workloads that exceed measured Studio limits. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Fleet rig conversion.** Match a reference skeleton against a collection, score uncertain matches, review exceptions and validate existing clips against each converted copy. Measure the manual corrections needed for 25 enemy variants.

Single-rig construction, repairs, maps and compatibility checks stay free. A Pro run emits normal rigs and an editable report. Never replace a source model automatically.

## Competitive research

[RigEdit Lite](https://create.roblox.com/store/asset/1274343708) supports visual joint editing. [RigLink](https://devforum.roblox.com/t/riglink-%E2%80%93-a-simple-smarter-way-to-rig-models-in-studio-now-free/3680684) describes automatic chains and pivot suggestions. [Avatar Setup](https://create.roblox.com/docs/avatar-setup/auto-setup-requirements) handles supported model conversion.

Target existing custom rigs that need diagnosis and pose-preserving repair. Test a mechanical hinge as well as a humanoid to expose assumptions about limb names.

## Acceptance and comparison tasks

- Plant a disconnected forearm, a cycle and a missing endpoint. Identify each affected joint without flagging an accessory weld.
- Move an elbow pivot. Target less than 0.001 studs of displacement at rest and verify undo restores the exact original links.
- Rename both hands identically. Require explicit mapping and confirm reopening binds the same two distinct nodes.
