# OpenAnimator

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Keep two characters in contact while the timing changes.**

An animator hands a lantern from one character to another. At frame 36 both hands must meet the handle. Moving that moment six frames later should preserve the grips, anticipation and release. A designer should be able to play the result in a new place without installing an editor.

## A complete session

1. Bind two rigs and the lantern by role. A rig tree lists missing channels before the first key is set. Mark the neutral pose and choose a local or world space for each control.
2. Block the reach with stepped keys. Pin each hand to an attachment on the handle for a time range. Give the lantern a single controlling track so two solvers cannot fight over it.
3. Switch to curves. Move the handoff marker, ripple the selected ranges and preview trajectories with ghost poses. A contact error strip shows frames where the target is out of reach.
4. Bake copies of the actor clips and a prop track. Review a before/after overlay and package the named cues for OpenCinematic. Keep the layered take editable.

## How it would work

A take stores a skeleton map from OpenRig, bind transforms, local pose channels, masks, layer weights, markers and contact intervals. Evaluate base keys, then additive offsets relative to the reference pose, then constraints. Use a two-bone solve with a pole target for a supported limb. Clamp unreachable goals, display residual error and let the artist adjust the body. For rigid single-segment limbs, offer rotation controls and flag unsupported bends.

Sample the solved pose into an export copy. Preserve contact boundaries and cue times when reducing keys. Compare forward playback to random seeks before publishing. Prototype the Studio handoff with an owned test animation early. Treat native clip publication and multi-actor orchestration as separate steps. [Studio Animation Editor](https://create.roblox.com/docs/animation/editor)

## Community roadmap · MIT

1. **First usable release** Pose, scrub, undo, save, reopen and export an R6 and an R15 clip. Include markers, loop preview and pose mirroring.
2. **Production workflow** Add simultaneous rigs, props, a curve editor, onion skinning, layers, IK pins, motion trails and a reusable pose shelf.
3. **Advanced free tools** Add contact diagnostics, custom bone maps, manual retargeting, root-motion extraction, key reduction and marker exchange with OpenFX.

## Distribution plan

First Creator Store pilot candidate. Keep single-clip tools in Community. Package multi-rig batch conversion and exception review as a self-contained Pro operation. Evaluate Desktop for costly motion processing only after measuring Studio performance. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Motion processing for a whole library.** Learn a reusable mapping from artist-confirmed joint pairs. Process many takes against several character proportions, rank foot sliding and grip drift, then send failed ranges to a review queue. Explore motion-capture cleanup and secondary-motion bakes after validating input rights and format support.

Keep single-clip solving, mapping and export free. A paid batch delivers ordinary editable takes. Test whether a studio can adapt 30 clips to three characters in half its usual hands-on time.

## Competitive research

Roblox already provides editable curves and timed events. Include both in the free baseline. [Curve Editor](https://create.roblox.com/docs/animation/curve-editor) · [Animation events](https://create.roblox.com/docs/animation/events)

[Motion](https://devforum.roblox.com/t/motion-an-all-in-one-animation-plugin/5041580) advertises multi-rig editing, property animation and synchronized effects in a free beta. [Moon Animator 2](https://create.roblox.com/store/asset/4725618216/Moon-Animator-) is a paid reference with substantial marketplace adoption. Test them on retiming and recovering a broken contact. The listing alone does not establish their accuracy.

## Acceptance and comparison tasks

- Export a 60-frame walk. Reopen, change the stride and verify the loop seam and event frames in playback.
- Move the lantern handoff six frames. On a reachable reference rig, target under 0.05 studs of grip drift at every pinned sample. Record correction time.
- Shorten one arm until contact fails. Measure how quickly a new user can locate the first failing frame and restore the original take.
