# Contributing to OpenBlox

Start with the [architecture guide](docs/Architecture.md). Keep a pull request focused on one tool or fix. Include reproduction steps and expected Studio behavior.

## Local checks

Install [Rojo 7.8.1](https://github.com/rojo-rbx/rojo/releases/tag/v7.8.1) and [Luau 0.751](https://github.com/luau-lang/luau/releases/tag/0.751). Put the executables on PATH and run these commands from the repository root.

```sh
luau-compile --null src tests
luau tests/collect.luau
rojo build -o OpenBlox.rbxm
```

The Luau tests use small stand-ins for Studio instances. Check the [Studio scenarios](docs/Getting-Started.md#check-a-model) after changing toolbar or selection behavior. Include screenshots for visual changes.

## Releases

Pull requests and main pushes run the build workflow. Maintainers publish a tested commit by pushing a version tag such as `v0.1.0`. The workflow rebuilds the plugin and publishes the model and SHA-256 checksum to GitHub Releases.
