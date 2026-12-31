# Plugin architecture

Rojo maps `src/init.server.luau` to the root Script of the plugin. Its subfolders contain ModuleScripts. The Studio entry point owns selection changes and messages in Output.

| File | Responsibility |
| --- | --- |
| [Toolbar](../src/UI/Toolbar.luau) | Creates the native toolbar and binds buttons to callbacks. |
| [FindUnanchored](../src/Modules/FindUnanchored.luau) | Defines which parts match the command. |
| [CollectParts](../src/Core/CollectParts.luau) | Visits roots and descendants, filters BaseParts and removes duplicate matches. |

## Add a command

For example, to find parts with collision disabled, create `src/Modules/FindNonCollidable.luau` alongside FindUnanchored.

```luau
local collectParts = require(script.Parent.Parent.Core.CollectParts)

return function(roots)
    return collectParts(roots, function(part)
        return not part.CanCollide
    end)
end
```

Then append this registration to [the entry point](../src/init.server.luau).

```luau
local findNonCollidable = require(script.Modules.FindNonCollidable)
toolbar:add("OpenBloxFindNonCollidable", "Find Non-Collidable", "Select parts with collision disabled", function()
    local results = findNonCollidable(Selection:Get())
    if #results > 0 then
        Selection:Set(results)
    end
    print("[OpenBlox] Parts with collision disabled", #results)
end)
```

Use a unique button ID. Rebuild, reinstall, and test with a model containing both collision states. Keep property edits in explicit actions with Studio undo support.
