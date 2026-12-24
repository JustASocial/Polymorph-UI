# Polymorph web tools

Run `npm ci`, `npm run build` and `node serve.mjs` in this folder. Open http://127.0.0.1:5177. Run `npm test` with CHROME pointing to a Chromium executable. The default is the standard Windows Chrome path.

The static Worker serves the library, example and web tools. Rebuilder parses source in a dedicated browser worker using web-tree-sitter and tree-sitter-luau 1.2.0. luau-web compiles both versions without executing either script. Unknown calls, custom wrappers, application-specific themes and callback contracts need manual review. Syntax checks cannot prove equivalent behavior.

Elements uses eight Teal sheets captured from Roblox, with twelve positions per sheet in constructor order. The browser controls have independent local state. Game services require Roblox. The web playground exports its own window configuration. The complete in-game showcase is available as Example.luau.
