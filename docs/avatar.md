# Avatar

**Catalog** searches Roblox Marketplace. Paid items are selected by default. Toggle Paid to include free items. Pick a category or paste an asset ID. Click an item to try it on, drag the preview to rotate it, and use the heart to bookmark an item for this session. Results and thumbnails depend on Roblox availability. Some bundle types, gear and non-wearable items cannot be applied.

**Players** lists people in the current server. Select a player to copy their applied HumanoidDescription. Enter a username or user ID to load a Roblox account outfit instead. **Wearing** lets you remove individual items. Undo steps back one edit. Reset restores the initial preview.

| Action | Who sees it |
| --- | --- |
| Wear locally · only me | Your own client. A local Roblox rig follows your original character using the selected body, proportions, clothing, accessories and available animation clips. The server character and collision geometry stay unchanged. Custom game animations may differ. The local rig hides in first person. Remove the local outfit, change the preview, respawn or unload to clear it. |
| Wear on server · everyone | Players in an experience whose developer installed the optional server mode. Changes the in-game character, with no transfer of item ownership. |
| Save to Roblox / Create outfit | Opens a Roblox confirmation when supported. Roblox checks ownership. |
| Save look / Load look | A session slot for hosts without access to account prompts. |

## Experience integration

Place the single library in ReplicatedStorage as a ModuleScript named Polymorph. In a server Script in ServerScriptService, call `require(game.ReplicatedStorage.Polymorph).Start()` once to opt in. Keep using the client library for the window. The server resolves asset IDs and player identities independently, applies changes only to the caller, and limits each request to 16 edits.

By default the opt-in server allows wardrobe previews without an ownership check. For restricted games, pass a function taking the player, operation and numeric ID to Start. Return true to allow an operation. Account, Player and Bundle replace an entire outfit, so disable those operations if individual asset approval is required. Start returns a cleanup function.

The client control is `tab:AvatarEditor({Fit = true})`. Its methods include TryItem, CopyAvatar, WearLocal, RemoveLocal, Wear, Undo and Restore.
