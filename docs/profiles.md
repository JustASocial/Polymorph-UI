# Profiles and access

## File storage

```lua
local window = UI:CreateWindow({
    Title = "Preferences",
    configuration = {
        enabled = true, autoLoad = true, autoSave = true,
        customFolder = "Workspace", fileName = "Default",
    },
})
```

The equivalent options are `ConfigurationSaving.Enabled`, `FolderName`, `FileName`, `AutoSave` and `AutoLoad`. A filesystem host needs writefile, readfile, isfile, isfolder and makefolder. This example writes the named profiles into `PolymorphUI/Workspace.json`. A profile name selects one entry in that file. Autosave waits five seconds after the last flagged change. Call `window:Save()` before unloading if you need to commit immediately.

Give each value control a unique, stable `Flag`. With automatic flags enabled, supported controls fall back to their title. Use `forgetState = true` to opt out. Password fields, segmented keys and key dialogs are excluded. Avoid entering sensitive information in saved text fields.

| Method | Result |
| --- | --- |
| `window:Save("Travel")` | Write current values and layout |
| `window:Load("Travel")` | Restore values, theme and active tab |
| `window:ListConfigs()` | Get a sorted array of names |
| `window:DeleteConfig("Travel")` | Remove the named profile |
| `window.ConfigManager:Rename("A", "B")` | Move an existing entry |
| `window.ConfigManager:Export()` | Get a JSON string |
| `window.ConfigManager:Import(json)` | Validate and apply a document |
| `window.ConfigManager:Reset()` | Reset registered controls to initial values |

Save, load, delete and rename return a success flag followed by a result or error. Load an existing profile before overwriting or deleting it. A revision check detects stale writes. The store accepts 16 profiles per file and 96 KiB per profile. JSON import and export remain available without a filesystem.

## Key prompt

```lua
local window = UI:CreateWindow({
    Title = "Preferences",
    KeySystem = true,
    KeySettings = {
        Title = "Workspace access",
        Subtitle = "Shared preview",
        Note = "Enter the preview code",
        FileName = "Demo",
        SaveKey = false,
        Key = { "POLY" },
    },
})
```

This example uses a public test code. The built-in form accepts a compact key or a segmented entry. `SaveKey = true` stores a local static code in plaintext and checks it against the current list on the next launch. Only use it with non-sensitive codes.

Client-side checks can hide the interface but cannot grant trusted permissions. To validate access with your own service, supply `KeySettings.Verify(value)` returning a boolean and a message. Enforce protected actions on the server. Custom verification does not persist the submitted key. `GetKey` and `OnVerified` accept callbacks. Remote key-list downloads are unsupported.
