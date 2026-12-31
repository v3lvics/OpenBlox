# OpenScript

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Generate a coherent Luau system that stays easy to edit.**

A developer wants an inventory service, client controller, shared types and tests. A week later the data shape changes. The generator should explain which files need updating and preserve every hand-written function.

## A complete session

1. Choose a Studio hierarchy or Rojo project as the source of truth. Select a service template and assign server, client and shared destinations.
2. Define the item ID, quantity and request fields. Preview the dependency graph, generated types, validation stubs and tests. Mark game-specific checks as required work.
3. Inspect the proposed file tree and each diff. Resolve collisions before applying. Open the generated tests and follow a request from client call to server handler.
4. Add an item category, run the generator again and compare the old template, local edits and proposed result. Accept changes file by file.

## How it would work

Use versioned, declarative templates with parameters, target paths and owned regions. Store the last generated baseline for three-way merges. If the baseline is missing, offer a new copy. Restrict generation to the chosen roots. Preview templates as data without executing downloaded scripts.

Resolve literal module paths into a dependency graph. Mark computed paths unknown and report cycles with the shortest useful chain. Use editor-aware updates for open scripts, recheck content before writing and handle denied permissions. For filesystem projects, generate a patch for the user’s existing toolchain. Avoid concurrent writers. [ScriptEditorService](https://create.roblox.com/docs/reference/engine/classes/ScriptEditorService)

## Community roadmap · MIT

1. **First usable release** Generate typed module and service templates, preview a diff, handle collisions and produce a test skeleton.
2. **Production workflow** Add a dependency browser, contract-driven client and server stubs, docs, template editing, Rojo patch export and safe reruns.
3. **Advanced free tools** Add static rename previews, impact analysis, local project rules, unused-export candidates and OpenDebug instrumentation opt-in.

## Distribution plan

Keep generation, manual migrations and templates free. Cross-repository work belongs in a future Desktop tool that can access explicitly selected folders. Cloud policy sharing would be optional. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Multi-project upgrades.** Maintain private organization templates, detect outdated packages across repositories, rehearse a migration against pinned projects and produce reviewable patches with test summaries. Estimate review hours saved on ten projects using three versions of one framework.

Free users keep editable templates, regeneration, diagnostics, local migrations and generated source. Pro adds coordination and a change history across projects.

## Competitive research

[Script Templates](https://devforum.roblox.com/t/script-templates-plugin/432311) demonstrates quick class generation. [Rojo](https://rojo.space/docs/) supports filesystem-based workflows. [Luau Language Server](https://github.com/JohnnyMorganz/luau-lsp) covers language tooling. Treat the last two as complementary tools and compare a combined setup on the same task.

The proposed advantage is safe regeneration after the developer has edited the output. Measure lost edits and review effort, including time resolving conflicts.

## Acceptance and comparison tasks

- Generate an inventory system twice with identical choices. Require an empty second diff and compilable output.
- Change a generated type and a manually edited handler. Preserve the handler and flag conflicting changes to the same field.
- Deny editor permission halfway through a multi-file change. Verify recovery leaves no partial tree and reports any intervening edits.
