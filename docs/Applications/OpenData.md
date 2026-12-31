# OpenData

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Rehearse a player-data migration before touching a live key.**

A team is changing an inventory from a list of item names to a map of IDs and counts. Developers need to find malformed records, preserve unknown fields and prove a rollback works on disposable data.

## A complete session

1. Open an offline workspace with synthetic profiles. The environment banner shows universe, store, scope, access mode and sample origin. Inspect the tree, raw value and inferred shape side by side.
2. Describe a schema and map legacy names to stable IDs. Preview the migration on a copy. Group errors by field path and retain records with unmapped items for review.
3. Run a second pass to catch duplicate awards. Compare before and after counts and generate a per-key recovery plan. Test restoration on a disposable universe.
4. For a future authorized live workflow, start read-only. Review the exact delta, expected revision and recovery copy. Stop if a game session owns the record or a concurrent write changes it.

## How it would work

Model the environment and store kind explicitly. Page reads, respect request budgets and cache only within a session. A migration records its input schema, transform revision, expected value fingerprint and output schema. Treat each key as a separate outcome. Resume from verified receipts and quarantine uncertain writes. Re-read state after a timeout before retrying.

Use a separate test experience. A different place in the same experience can share live data. Standard version history can collapse multiple writes within one UTC hour. Ordered stores lack version history. Preserve explicit recovery copies and disable unsupported restore paths. Verify the game’s session-lock and revision protocol before enabling any writes. [Data stores](https://create.roblox.com/docs/cloud-services/data-stores) · [Versioning](https://create.roblox.com/docs/cloud-services/data-stores/versioning-listing-and-caching) · [OrderedDataStore](https://create.roblox.com/docs/reference/engine/classes/OrderedDataStore)

## Community roadmap · MIT

1. **First usable release** Ship local fixtures, tree and raw value views, schema checks, diffs, reversible edits and dry-run migrations.
2. **Production workflow** Add authorized read-only browsing, version comparison, redacted export and single-key restore drills in an isolated test experience.
3. **Advanced free tools** Offer guarded edits, local backups and verified restores for supported stores after conflict and recovery testing. Keep all safety checks free.

## Distribution plan

Keep backups, conflict checks, dry runs and supported restores free. Schedules and team approvals are potential Cloud operations. Defer any paid offering until a synthetic recovery drill and access review pass. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Managed data operations.** Explore scheduled backups, multi-person approval, expiring access, staged migrations, retention controls and audit exports. Start with a synthetic staging service. A production offering depends on a separate permissions, privacy, reliability and operating-cost review.

Free users retain manual backups, restore, schema checks and migration rehearsal. Never put long-lived privileged credentials in a plugin, place file, export or repository.

## Competitive research

[Data Stores Manager](https://create.roblox.com/docs/cloud-services/data-stores/data-stores-manager) covers native browsing and monitoring. [DataStore Editor V3](https://devforum.roblox.com/t/datastore-editor-v3/716915/) covers standard and ordered editing with key import/export. [DataDelve](https://devforum.roblox.com/t/datadelve-%E2%80%94-easy-free-datastore-editor/3067950/25) describes JSON exchange and editing controls.

Compare the work needed to prove that a migration preserves inventory totals and to recover a single failed change. Browsing alone is a weak reason to switch.

## Acceptance and comparison tasks

- Run 1,000 synthetic profiles including duplicates, unknown IDs and missing fields. Require exact item totals or a named exception for every record.
- Run the same transform twice. The second pass must produce zero additional changes. Restore a sample and compare every field.
- Simulate a stale revision, a held session lock and a timeout after commit. Require no lost update, no duplicate write and a visible status for each key.
