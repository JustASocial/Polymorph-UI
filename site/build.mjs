import { build } from "esbuild";
import {
  copyFileSync as cp,
  readFileSync as read,
  writeFileSync as write,
  mkdirSync,
  rmSync,
} from "node:fs";
mkdirSync("public", { recursive: true });
for (let i = 1; i <= 8; i++)
  rmSync("public/teal" + i + ".png", { force: true });
rmSync("public/gallery.js", { force: true });
cp("wordmark.png", "public/wordmark.png");
const catalog = [
  ...read("../Polymorph.luau", "utf8").matchAll(
    /modules\["Components\.(\w+)"\]/g,
  ),
]
  .map((m) => m[1])
  .sort();
const palettes = [
  ...read("../Polymorph.luau", "utf8").matchAll(
    /\{ "(\w+)", "([\dA-F]{6})", "([\dA-F]{6})", "([\dA-F]{6})" \}/g,
  ),
].map((m) => m.slice(1));
write("public/catalog.json", JSON.stringify({ catalog, palettes }));
for (const [src, dest] of Object.entries({
  "node_modules/web-tree-sitter/tree-sitter.wasm": "tree-sitter.wasm",
  "node_modules/web-tree-sitter/LICENSE": "tree-sitter.txt",
  "node_modules/luau-web/LICENSE": "luau-web.txt",
  "package/tree-sitter-luau.wasm": "tree-sitter-luau.wasm",
  "package/LICENSE": "luau-grammar.txt",
  "../Example.luau": "Example.luau",
  "../Polymorph.luau": "Polymorph.luau",
  "../docs/minis-settings.png": "minis.png",
  "../docs/minis-session.png": "session.png",
  "snake.png": "snake.png",
  "node_modules/simple-icons/icons/github.svg": "github.svg",
  "../docs/published.png": "published.png",
  "../docs/buttons.png": "buttons.png",
  "../docs/backgrounds.png": "backgrounds.png",
  "dropdown.js": "dropdown.js",
  "project.js": "project.js",
  "font.css": "font.css",
  "OFL.txt": "OFL.txt",
  "index.html": "index.html",
  "styles.css": "styles.css",
  "app.js": "app.js",
  "motion.js": "motion.js",
}))
  cp(src, "public/" + dest);
await build({
  entryPoints: ["worker.js"],
  bundle: true,
  format: "esm",
  target: "es2022",
  minify: true,
  loader: { ".luau": "text" },
  outfile: "public/worker.js",
  external: ["fs", "path", "module", "node:*"],
});
console.log(catalog.length, "components", palettes.length, "palettes");
