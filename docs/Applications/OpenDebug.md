# OpenDebug

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Trace a failed gameplay action across a multiplayer test.**

Two players try to build on the same tile. One sees a wall disappear. A developer needs to know whether the server rejected the request, the client timed out or the preview cleared too early.

## A complete session

1. Enable a local test session. Choose instrumented systems and an allowlist of safe fields. Start a two-client place test with one server.
2. Filter by placement. Select a client request and follow its correlation ID through server validation, reservation, reply and preview cleanup.
3. Scrub a bounded history of logged state changes. Compare a successful placement against the rejected one and inspect handler duration next to frame-time samples.
4. Export a redacted trace, reopen it locally and attach it to a bug report. Stop capture and inspect the captured, dropped and discarded event counts.

## How it would work

Use explicit emitter calls in cooperating code. Each record has a session ID, process ID, sequence number, monotonic timestamp, event type and optional request lineage. Cap record size and ring-buffer memory. Mark gaps when dropping records. Order related events by causal links. Show clock uncertainty before comparing timestamps from different clients.

A replay reconstructs selected values from snapshots and deltas. It cannot reproduce arbitrary physics, networking or unrecorded code. Validate cross-process transport in Studio before committing to a unified live view. A file-based merge of exported traces is the fallback. Raw arguments, credentials and player text are excluded by default.

## Community roadmap · MIT

1. **First usable release** Record opt-in spans, filter errors, inspect local timing and export a bounded redacted session.
2. **Production workflow** Add client/server correlation, state snapshots, replay navigation, histograms, local session comparisons and memory trends.
3. **Advanced free tools** Add custom counters, assertions on event order, regression fixtures and source links to OpenScript where mappings exist.

## Distribution plan

Keep recording, redaction and local comparisons free. Shared history is a possible Cloud service. Evaluate a paid Studio edition only if it can deliver distinct local analysis without a subscription. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Shared regression tracking.** Store explicitly uploaded sanitized traces, compare builds against a team baseline and group repeated failures. Assign an owner to a regression and expire retained sessions on a defined schedule. Test with 30 seeded test runs containing several known regressions.

Leave local recording, comparison, export and redaction free. Hosted data requires explicit consent, deletion controls and access review before a pilot.

## Competitive research

Roblox supplies a [Developer Console](https://create.roblox.com/docs/studio/developer-console) and [MicroProfiler network capture](https://create.roblox.com/docs/performance-optimization/microprofiler/network). Bytebit’s [Event Log](https://devforum.roblox.com/t/introducing-the-event-log-plugin-for-roblox-studio/789535) describes monitoring BindableEvents and RemoteEvents.

Compare time to explain a failure across two clients, including the cost of adding instrumentation. Retain the native profiler as the reference for engine-level measurements.

## Acceptance and comparison tasks

- Inject one server rejection, one delayed response and one missing client cleanup. Ask a tester to classify all three from the saved trace.
- Fill the buffer under load. Verify memory stays bounded, dropped samples are visible and an intentionally planted secret never reaches export.
- Measure p95 frame time with capture off and on across repeated runs. Investigate overhead above 5% on the reference scene before release.
