# OpenCinematic

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Direct a sequence that survives unpredictable multiplayer sessions.**

A team stages a four-player evacuation. A solo player must still see a coherent scene. Skipping, respawning or losing an actor halfway through should always return camera and input control.

## A complete session

1. Arrange shots on a strip above camera, actor, subtitle, sound, lighting and effect tracks. Preview a cut or a curved move with field-of-view and focus guides.
2. Assign roles such as pilot and passengers. For each missing actor choose an NPC stand-in, a substitute shot or an omitted track. Audition one, two and four players.
3. Place an OpenAnimator boarding clip and an OpenFX dust cue. Add a dialogue decision and a timed default. Test subtitles with long strings and a reduced-motion camera path.
4. Export the scene plus a small playback module. Run a server test where one client joins late and another skips. Review cue delivery and camera ownership.

## How it would work

Store shot IDs, role constraints, clips, transition curves, cue IDs and explicit exits. Anchor motion to a scene origin so a shot can move with the set. Validate missing references and unbounded branch loops before export.

The server owns casting, shared branch decisions and gameplay consequences. Clients derive scene time from the agreed start, sample their own cameras and seek to current state when joining. Track which one-shot cues already ran. A single cleanup path releases owned input bindings, restores the current valid camera subject and cancels outstanding work on every exit. Gameplay must keep working if presentation fails.

## Community roadmap · MIT

1. **First usable release** Create camera keys, cuts, eased moves and field-of-view tracks. Preview, save and export a skippable single-player sequence.
2. **Production workflow** Add actor bindings, lighting, dialogue, subtitle localization, user-provided audio cues, synchronized starts and missing-player policies.
3. **Advanced free tools** Add branching, nested sequences, reusable shot templates, alternate accessibility tracks and a multiplayer rehearsal panel.

## Distribution plan

Community owns scene playback, casting and fallback behavior. A Pro plugin could batch-check takes in the open project. Cross-project production reviews could later use Cloud with explicit uploads. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Virtual production.** Compare alternate takes across a shot list, batch-check camera occlusion over many cast combinations and queue review notes against exact frames. Explore suggested reframing around actors with different heights. Directors accept individual changes.

The free player must run all exported cuts and fallback paths. A Pro pilot should reduce manual review of a 20-shot sequence while catching each planted continuity error.

## Competitive research

[Cutscene Editor](https://devforum.roblox.com/t/cutscene-editor-make-easy-cutscenes/692718) illustrates accessible camera waypoints with per-segment timing. [Kullero’s Cutscene Exporter](https://devforum.roblox.com/t/kulleros-cutscene-exporter-v01/4271005) targets the gap between editing and runtime frames. [Motion](https://devforum.roblox.com/t/motion-an-all-in-one-animation-plugin/5041580) combines camera and character work.

Compare the complete route from a camera edit to a resilient multiplayer playtest. Developers have explicitly raised the missing-player problem. [Developer question](https://devforum.roblox.com/t/how-to-make-cutscenes/4576875)

## Acceptance and comparison tasks

- Direct a 12-second scene using two actors. Change its origin and verify every camera remains aligned.
- Disconnect the pilot at the cut, join halfway and skip during a tween. Check controls, camera and cue counts on each client.
- Repeat play and cancel 25 times. Require zero retained scene-owned bindings and zero repeated gameplay actions.
