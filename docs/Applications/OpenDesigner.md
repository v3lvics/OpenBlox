# OpenDesigner

[All apps](../README.md) · [Edition policy](../Product/Editions.md) · [Benchmark method](../Product/Benchmarks.md)

**Planned · Design once and see exactly where a layout breaks.**

A UI designer builds an inventory that must survive a narrow phone, controller focus, 100 items and a long translation. The deliverable is an editable ScreenGui with reusable styles, component states and explicit interaction bindings.

## A complete session

1. Import a copy of a ScreenGui or start on a blank artboard. Pin phone, tablet and desktop previews side by side. Keep the layer tree and property inspector linked to the active selection.
2. Create an item tile with empty, equipped and disabled variants. Define spacing, color and font tokens. Bind a grid to local fixture data and cycle through empty, loading and full states.
3. Run the size sweep. Select a clipped label in the report to jump to the earliest failing width. Compare a wrapping fix with a minimum-size fix and apply the chosen constraint to the master.
4. Connect click, focus and close transitions. Export native instances and optional readable Luau bindings. Reimport a copy and compare the tree against the last export.

## How it would work

Represent components as masters with stable child IDs and per-instance overrides. Resolve theme, component, variant and local values in that order. Map supported properties to native styles. Keep unsupported children opaque so a round trip preserves hand-written behavior. Never execute imported scripts for preview.

Measure visible bounds after layout settles. Intersect ancestor clip regions, distinguish intentional scrolling from unreachable content and group duplicate findings by rule. Confirm emulated previews on real devices, especially safe areas and text measurements. [Roblox UI styling](https://create.roblox.com/docs/ui/styling)

## Community roadmap · MIT

1. **First usable release** Inspect an existing ScreenGui across presets, identify clipping and overflow, preview a fix, undo and export native UI.
2. **Production workflow** Add a zoomable canvas, snap guides, responsive layouts, templates, reusable components, variants, styles, keyboard navigation and interaction previews.
3. **Advanced free tools** Add localization stress tests, accessibility checks, data fixtures, theme switching and an OpenAnimator-compatible property timeline for UI transitions.

## Distribution plan

Ship design, responsive checks and component editing in Community. A local Pro plugin could compare and apply a versioned design pack across imported screens. Shared approvals and team history would require a later Cloud offering. [Edition boundaries](../Product/Editions.md)

## Pro proposal

**Design system publishing.** Track approved component versions across games. Show which overrides survive an upgrade. Generate screenshot comparisons for changed states, assign reviewers and roll out an approved version to selected projects. Investigate design-file imports only after verifying the provider API and licensing.

Charge for coordinating releases across teams. Ship editable component instances, tokens and local comparison tools in Community. Measure time to update 20 screens without losing overrides.

## Competitive research

[Sketch](https://devforum.roblox.com/t/plugin-sketch-a-figma-like-ui-editor-for-roblox-studio-v177/4570888) offers a free canvas and UI export. [UIForge](https://devforum.roblox.com/t/uiforge-the-ultimate-ui-design-suite-for-roblox-studio/4180068) focuses on alignment and selection. These make basic canvas manipulation an entry requirement.

Studio’s [Style Editor](https://create.roblox.com/docs/ui/styling/editor) manages native styles. Test whether OpenDesigner can expose a breakpoint failure across several states and repair it at the component level with fewer repeated edits.

## Acceptance and comparison tasks

- Run 4 viewport sizes × 3 locales × 3 inventory states. Detect all deliberately clipped purchase buttons and exclude intentionally scrollable rows.
- Change the master padding while one tile has a color override. Confirm the override and a custom child script survive export.
- Navigate the inventory with a controller, close it and verify focus returns. Compare time to find the faulty focus link.
