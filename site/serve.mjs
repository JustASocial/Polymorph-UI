import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
createServer(async (req, res) => {
  try {
    const filename =
      req.url === "/" ? "index.html" : req.url.slice(1).split("?")[0];
    if (!/^[a-zA-Z0-9._-]+$/.test(filename)) throw Error();
    const contents = await readFile(
      new URL("./public/" + filename, import.meta.url),
    );
    res.setHeader(
      "Content-Type",
      {
        wasm: "application/wasm",
        js: "text/javascript",
        css: "text/css",
        html: "text/html",
        png: "image/png",
        svg: "image/svg+xml",
        json: "application/json",
      }[filename.split(".").pop()] || "text/plain",
    );
    res.end(contents);
  } catch {
    res.writeHead(404).end();
  }
}).listen(5177, "127.0.0.1");
