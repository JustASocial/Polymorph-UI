# Music player

The **Roblox** tab searches the [Roblox audio catalog](https://create.roblox.com/docs/reference/engine/classes/AssetService#SearchAudioAsync) and plays audio that the experience is allowed to use. Search by title, paste an audio ID, or paste a Roblox library or Creator Store link. If an asset is private or unavailable, the player reports that it could not load.

```lua
local music = window:Tab({ Title = "Music", Icon = "gravity:circle-play" })
local player = music:MusicPlayer({
    Title = "Music",
    Flag = "music",
    Value = "[]",
    Height = 425,
    CopyText = function(text) return Polymorph:Copy(text) end,
})
```

Keep `Value = "[]"` for a new player so that saved profiles can restore the library before its tab first opens. A window with profile storage enabled saves the player's compact JSON string under its flag. This covers the track list, playlists, likes, and volume. No audio files are stored.

## Controls

- Select a result to play it. The previous and next buttons follow the list as it appeared when playback started. Drag the track or volume bar to adjust it.
- Press **+** to add to the selected playlist. Press **−** to remove a track. **Like** works independently, so removing a track from one playlist keeps it in other playlists and in **Liked**.
- Press the playlist name at the top to switch playlists or create a new one. There are up to 12 playlists and 48 KiB of music data per player.
- Paste a YouTube watch, short, live, or Music link and press **Add**. On the YouTube tab you can also enter an 11-character video ID. You can import links programmatically with `player:Import(url)`.
- Without a companion, YouTube search and play copy a browser URL. If copying is unavailable, the field shows the URL for manual use. Roblox playback does not need the companion.

## YouTube companion

The optional [Python companion](../tools/music.py) uses the [official YouTube iframe player](https://developers.google.com/youtube/iframe_api_reference). Playback takes place in a visible browser window. The Luau controls send search terms and playback commands to that player over the loopback interface. The companion does not extract audio, download video files, or need a YouTube login.

1. Run `python tools/music.py` with Python 3.10 or later on the same machine. The script uses the standard library. If the browser does not open, visit [the local player](http://127.0.0.1:8765/).
2. Keep the player page open and select **YouTube** in Polymorph. Choose **Connect** and confirm. Connection is opt-in. The button appears only if you provided a host HTTP callback.
3. Import a YouTube link, open **Playlist**, then select its title. If the browser blocks autoplay, press play in the browser. Some videos do not allow embedding.
4. To stop the companion, disconnect in the player and press Ctrl+C in the terminal.

For in-panel YouTube search results, configure the companion process's `YOUTUBE_API_KEY` environment variable with a [YouTube Data API](https://developers.google.com/youtube/v3/docs/search/list) key. Keep it out of Luau and the repository. Without a key, the search control copies a YouTube search URL. Link imports and embedded playback still work.

To integrate the companion, supply `Request` to `MusicPlayer`. It must be a host-provided HTTP callback accepting a table with `Url`, `Method`, `Headers`, and `Body` and returning a table with a string `Body`. The library always targets `http://127.0.0.1:8765/api`. A standard Roblox LocalScript cannot contact a local browser directly. Avoid proxying this request through a game server, where loopback would refer to the server.

Run `python tools/music.py --test` for offline HTTP and command checks. This test never opens a browser or contacts YouTube.
