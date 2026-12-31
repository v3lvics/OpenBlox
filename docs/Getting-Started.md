# Getting started

## Install the plugin

1. Download [OpenBlox.rbxm](https://github.com/v3lvics/OpenBlox/releases/latest/download/OpenBlox.rbxm) from GitHub Releases.
2. In Roblox Studio, open **Plugins → Plugins Folder**.
3. Copy the file into that folder. Replace the previous OpenBlox file when updating.
4. Restart Studio. Look for **Find Unanchored** in the OpenBlox toolbar under Plugins.

To uninstall, remove the file from the same folder and restart Studio.

## Check a model

In a blank place, create two parts and group them into a model. Set Anchored on just one part. Open Output and try these checks in edit mode.

| Selection | Expected result |
| --- | --- |
| Model | The unanchored part becomes selected. Output shows 1. |
| Anchored part alone | The selection stays in place. Output shows 0. |
| Model and its unanchored child | The child appears once. |
| Empty selection | Output asks you to select something first. |

The command replaces the current selection when it finds matches. Reselect the model to scan the entire building again.

## Build locally

From the repository root with Rojo 7.8.1 on PATH, run

```sh
rojo build -o OpenBlox.rbxm
```

Install that file using the same steps above. See [Contributing](../CONTRIBUTING.md) for the test commands.
