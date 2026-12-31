# OpenHub

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Start the right tools and explain project compatibility.**

A small team shares a place. A builder needs construction tools and an animator needs a rig profile. Both should know whether their installed tools can safely open the project before anything changes.

## A complete session

1. Open the command palette and select a workspace such as Animation or Building. Pin frequently used actions. The app list shows installed OpenBlox capabilities, versions and relevant permissions.
2. Inspect a project manifest. Select a mismatch to see the required reader version, available fallback and the exact records that would be affected.
3. Open supported content read-only or create a converted copy. Use explicit installation instructions for missing packages. Show the release tag and checksum for a manual download.
4. Save a local workspace preset and export a portable team manifest with user paths removed. Reopen offline and confirm enabled tools start without a network request.

## How it would work

Begin with a registry compiled into the suite. Each module declares its ID, capabilities, supported document range, optional integrations and cleanup callback. Build an activation order and isolate dependency cycles. Lazy-load panels. A failed module should appear with an actionable diagnostic while unrelated commands remain available.

Distinguish bundled tools from independently installed plugins. Studio reserves its plugin management service for internal use. Use manual package handoff unless a supported integration is proven. A future desktop companion could verify downloads and prepare versioned packages with the user’s consent. The in-Studio registry accepts bundled code only. [PluginManagementService](https://create.roblox.com/docs/reference/engine/classes/PluginManagementService)

## Community roadmap · MIT

1. **First usable release** Launch bundled modules from one palette, search commands, restore local preferences and show diagnostics for missing capabilities.
2. **Production workflow** Add workspace presets, keyboard shortcuts, compatibility inspection, readable migration previews and manual update guidance.
3. **Advanced free tools** Add portable manifests, side-by-side version comparisons, recovery instructions and locally managed collections of projects.

## Distribution plan

The Community launcher works offline and needs no OpenBlox account. A future Desktop utility could prepare local packages. Cloud could coordinate team policies. Launching public tools and recovering workspaces stay free. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Studio operations for teams.** Offer centrally approved tool versions, staged rollouts, shared profiles and compatibility reports across projects. Evaluate an optional desktop deployment utility only after proving the manual flow. Begin with a report that identifies incompatible versions without collecting place content.

Local workspace switching, update guidance and recovery remain free. A paid organization can export a plain manifest and keep working offline when the subscription ends.

## Competitive research

[Studio plugin management](https://devforum.roblox.com/t/introducing-new-and-improved-plugin-management/391535) already covers installed plugin maintenance. [Rokit](https://github.com/rojo-rbx/rokit) manages developer toolchains outside Studio. [Rojo](https://rojo.space/docs/) is a related project workflow.

Compare a new teammate’s time to open a shared project safely. These are adjacent baselines with different permissions, so measure onboarding outcomes and report integration limits.

## Acceptance and comparison tasks

- Open a project from a newer writer with one unknown effect track. Block destructive saves, preserve the original and identify a compatible reader.
- Disable one optional module and force another to fail on startup. Launch a third tool and verify cleanup across ten workspace switches.
- Onboard a teammate offline using a local package and manifest. Count external steps, permission prompts and time to first successful command.
