# Profiles and access

In the example, **Save** writes the active profile. **Profiles** shows the active name and unsaved state. Enter a new name and choose **Save as** to keep a separate copy. Select a saved name and choose **Load** before renaming or deleting it. **Copy profile JSON** uses the clipboard directly. **Import JSON** applies a profile to this session. Use Save to keep the result.

## Shortcuts

![Changing the three window shortcuts in Roblox](shortcuts.png)

Click a key in **Shortcuts**, then press its replacement. Ctrl, Shift, Alt and Meta can be combined with a key or mouse button. Esc cancels, Backspace or Delete clears. The key beside Save also starts capture. Choosing an occupied combination keeps the old binding and shows the conflicting action.

Use `window:GetShortcut("Toggle")` and `window:SetShortcut("Search", "Ctrl+K")` for the two built-in actions. A Keybind with `Action = "Toggle"` or `Action = "Search"` edits the existing shortcut. Assign a unique `Flag` to save it. Additional actions accept `Mode` set to Press, Hold or Toggle. Use `OnPress(key, on)` and `OnRelease` for hold behavior. `Global = false` limits the action to the visible control.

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
    Title = "Preferences", KeySystem = true,
    KeySettings = {
        Title = "Workspace access", Subtitle = "Members",
        Note = "Enter the key linked to your Roblox account.",
        Timeout = 15,
        Providers = {
            {Name = "Membership", Remote = "PolymorphAccess"},
        },
        OnVerified = function() print("Window unlocked") end,
    },
})
```

The prompt masks the input, clears it after each attempt and ignores stale responses. Press Enter or Verify. With multiple providers the provider button cycles through them. Set GetKey to an HTTPS acquisition page or a callback. Give each provider its own verifier. A local verification result opens the window only.

Supported providers

- Pass Remote as a RemoteFunction or its name in ReplicatedStorage. The server receives the actual player and the entered code.
- Pass Name = "Luarmor" and Api = your initialized [Luarmor SDK](https://docs.luarmor.net/luarmor-user-manual-and-f.a.q). Only KEY_VALID succeeds. Keep publisher credentials on your backend.
- Supply Verify = function(value) for your own provider. Return true for success or false and a short public error. Never include a key in the response.
- A static Key string or list remains available for public demos. Anyone with the client can read it. SaveKey no longer writes or loads plaintext keys. Delete old saved code files and rotate any sensitive keys used with earlier versions. Remote lists of valid keys are unsupported.

## Server authority

Server code can install a RemoteFunction with the same library. Keep the verifier implementation in server-only storage. It must check the player ID, expiry and revocation with your issuer and atomically redeem one-use keys when required.

```lua
local UI = require(game.ReplicatedStorage.Polymorph)
local issuer = require(game.ServerScriptService.KeyIssuer)
local access = UI.InstallAccess({
    Name = "PolymorphAccess", SessionSeconds = 900,
    Verify = function(player, key)
        return issuer:Redeem(player.UserId, key)
    end,
})
```

KeyIssuer is your server integration. Return a boolean and optionally the remaining lifetime in seconds. Call `access:Allowed(player)` on the server before every privileged action, alongside ordinary validation. Revoke a session with `access:Revoke(player)`. Destroy the endpoint with `access:Destroy()`. Requests are limited per player and a disconnect invalidates the session. A standalone client cannot enforce server authorization, conceal data already delivered to that client or protect a public script against modification.
