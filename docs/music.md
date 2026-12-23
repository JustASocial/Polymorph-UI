# Music player

**Discover** mixes two live catalog searches. The first uses a liked artist when available. **New mix** rotates the genres. Click a track or press **Play** to start. The **Search** tab searches the [Roblox audio catalog](https://create.roblox.com/docs/reference/engine/classes/AssetService#SearchAudioAsync) and plays audio that the experience is allowed to use. Search by title, paste an audio ID, or paste a Roblox library or Creator Store link. If an asset is private or unavailable, the player reports that it could not load.

```lua
local music = window:Tab({ Title = "Music", Icon = "gravity:circle-play" })
local player = music:MusicPlayer({
    Title = "Music",
    Flag = "music",
    Value = "[]",
    Height = 425,
    Fit = true,
})
```

Keep `Value = "[]"` for a new player so that saved profiles can restore the library before its tab first opens. A window with profile storage enabled saves the player's compact JSON string under its flag. This covers the track list, playlists, likes, and volume. No audio files are stored.

## Controls

- Select a result to play it. The previous and next buttons follow the list as it appeared when playback started. Drag the track or volume bar to adjust it.
- Press **+** to add to the selected playlist. Press **−** to remove a track. **Like** works independently, so removing a track from one playlist keeps it in other playlists and in **Liked**.
- Press the playlist name at the top to switch playlists or create a new one. There are up to 12 playlists and 48 KiB of music data per player.
- Search by name in **Roblox**. **Playlist** and **Liked** filter saved tracks locally, including numeric IDs.
- Use `player:Pause()` and `player:Resume()` to continue from the same position. `player:Seek(seconds)` moves within a loaded track.
- Importing a profile stops playback and clears the previous queue. Older profiles keep Roblox audio, lists, likes and volume. Unsupported tracks are skipped.
