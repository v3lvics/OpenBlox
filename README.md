# OpenBlox

[![Build OpenBlox](https://github.com/v3lvics/OpenBlox/actions/workflows/build.yml/badge.svg)](https://github.com/v3lvics/OpenBlox/actions/workflows/build.yml)
[![License MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

OpenBlox is a free, modular Roblox Studio plugin written in Luau. The first release helps builders find unanchored parts before a playtest.

**[Download OpenBlox.rbxm](https://github.com/v3lvics/OpenBlox/releases/latest/download/OpenBlox.rbxm)** · [Install and try it](docs/Getting-Started.md) · [Roadmap](docs/Roadmap.md)

## Try Find Unanchored

Select a building in Explorer and click **Plugins → OpenBlox → Find Unanchored**. Studio selects the parts with `Anchored = false` and prints the count in Output. You can inspect each result before deciding what to change.

The tool checks the property on each part. A welded part can appear in the results even if its assembly stays in place. OpenBlox leaves all part properties alone.

## Explore the product plan

[OpenBlox documentation](docs/README.md) covers eleven proposed applications, from OpenRig and OpenAnimator to OpenDebug and OpenData. Find Unanchored is the first shipped utility. The specifications describe future work.

- [Compare Community and proposed Pro editions](docs/Product/Editions.md)
- [Review competitor research and the 80% benchmark target](docs/Product/Benchmarks.md)
- [Read the Creator Store plan and future Desktop and Cloud options](docs/Product/Commercialization.md)

## Build a tool

The [architecture guide](docs/Architecture.md) walks through adding a second command. [Contributing](CONTRIBUTING.md) covers local checks, pull requests, and builds.

Released under the [MIT license](LICENSE).
