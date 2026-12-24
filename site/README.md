# Polymorph web tools

Run `npm ci`, `npm run build` and `node serve.mjs` in this folder. Open http://127.0.0.1:5177. Run `npm test` with CHROME pointing to a Chromium executable. The default is the standard Windows Chrome path.

The static Worker serves the library, example and web tools. Rebuilder parses source in a dedicated browser worker using web-tree-sitter and tree-sitter-luau 1.2.0. luau-web compiles both versions without executing either script. Unknown calls, custom wrappers, application-specific themes and callback contracts need manual review. Syntax checks cannot prove equivalent behavior.

Elements uses eight Teal sheets captured from Roblox, with twelve positions per sheet in constructor order. The browser controls have independent local state. Game services require Roblox. The web playground exports its own window configuration. The complete in-game showcase is available as Example.luau.

## Rebuilder regression suite

Run `npm run build` and `node check-examples.mjs <directory>` from this folder. Save these upstream files under the listed names. The checker compiles the source and converted Luau in a browser worker and writes .result files beside the inputs. It checks family detection, coverage and important rewrites. It never runs the examples.

| File | Upstream | Calls in the tested revision |
| --- | --- | ---: |
| Ray1.lua | [Rayfield example](https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/example.lua) | 4 |
| Ray2.lua | [Rayfield Gen2 page in Markdown](https://docs.sirius.menu/rayfield-gen2.md), using its Stable block | 3 |
| Fluent.lua | [Fluent example](https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Example.lua) | 31 |
| Linoria.lua | [Linoria example](https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Example.lua) | 53 |
| WindUI.lua | [WindUI client](https://raw.githubusercontent.com/Footagesus/WindUI/main/main.client.lua) | 148 |

Counts include API calls handled by the bundled compatibility layer. They measure recognized calls, not runtime equivalence. Rerun the suite and review changes when upstream examples change. See Version history in Rebuilder for layout and storage differences.
