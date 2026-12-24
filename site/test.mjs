import { chromium } from "playwright-core";
import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import assert from "node:assert/strict";
const server = createServer(async (req, res) => {
  try {
    const filename = req.url === "/" ? "index.html" : req.url.slice(1);
    if (!/^[a-zA-Z0-9._-]+$/.test(filename)) throw Error();
    const contents = await readFile("public/" + filename);
    res.setHeader(
      "Content-Type",
      {
        wasm: "application/wasm",
        png: "image/png",
        svg: "image/svg+xml",
        js: "text/javascript",
        css: "text/css",
        html: "text/html",
      }[filename.split(".").pop()] || "text/plain",
    );
    res.end(contents);
  } catch {
    res.writeHead(404).end();
  }
});
await new Promise((r) => server.listen(0, "127.0.0.1", r));
const browser = await chromium.launch({
  executablePath:
    process.env.CHROME ||
    "C:/Program Files/Google/Chrome/Application/chrome.exe",
  headless: true,
});
try {
  const page = await browser.newPage({
    viewport: { width: 1360, height: 814 },
  });
  page.setDefaultTimeout(12500);
  page.on("pageerror", (e) => console.error(e.message.slice(0, 200)));
  page.on("console", (m) => {
    if (m.type() === "error") console.log(m.text().slice(0, 230));
  });
  await page.goto(
    process.env.URL || "http://127.0.0.1:" + server.address().port,
  );
  async function run(input) {
    const x = await page.evaluate(
      (input) =>
        new Promise((resolve, reject) => {
          const worker = new Worker("/worker.js", { type: "module" });
          worker.onmessage = (e) => {
            worker.terminate();
            resolve(e.data);
          };
          worker.onerror = (e) => reject(Error(e.message));
          worker.postMessage({ input, mode: "Auto" });
          setTimeout(() => reject(Error("Timeout")), 10000);
        }),
      input,
    );
    console.log(x.error || [x.types, x.count, x.notes, x.out.slice(-175)]);
    return x;
  }
  const prefix =
    'local R=loadstring(game:HttpGet("https://sirius.menu/rayfield"))()\n';
  const x = await run(
    prefix +
      `local w=R:CreateWindow({Name="Тест"})
local tab=w:CreateTab("Home",42)
local other="tab:CreateButton()" -- tab:CreateButton()
tab:CreateToggle({Name="Enabled",CurrentValue=false,Callback=function(v)
 R:Notify({Title=tostring(v)})
end})
local function untouched(tab) tab:CreateButton({}) end`,
  );
  assert.equal(x.count, 4);
  assert.ok(x.out.includes("function untouched(tab) tab:CreateButton({})"));
  assert.ok(x.out.includes('local other="tab:CreateButton()"'));
  assert.equal(
    (
      await run(
        prefix.replace("rayfield", "gen2") +
          `local win=R:CreateWindow({name="Hi"})
local t=win:CreateTab({name="Test"})
t:CreateSlider{min=0,max=50,callback=function(x)print(x)end}`,
      )
    ).count,
    3,
  );
  assert.equal(
    (
      await run(`local WindUI=require(script.WindUI)
local w=WindUI:CreateWindow({Title="Example"})
local t=w:Tab({Title="Home"})
local s=t:Section({Title="More"})
s:Toggle({Title="Show",Value=true})
t:UnknownWidget({})`)
    ).count,
    4,
  );
  for (const [family, url, tab] of [
    [
      "Fluent",
      "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua",
      'w:AddTab({Title="Main"})',
    ],
    [
      "Linoria",
      "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua",
      'w:AddTab("Main"):AddLeftGroupbox("View")',
    ],
  ]) {
    const result = await run(`local Library=loadstring(game:HttpGet("${url}"))()
local w=Library:CreateWindow({Title="Camera"})
local panel=${tab}
local opt=panel:AddToggle("Test",{Default=false})
opt:OnChanged(function() print(opt.Value) end)`);
    assert.deepEqual(result.types, [family]);
    assert.ok(
      result.out.includes("opt:OnChanged(function() print(opt.Value) end)"),
    );
    assert.ok(!result.out.includes(url));
    assert.ok(result.out.includes("Library.Options") || family === "Fluent");
  }
  const wind = await run(`local WindUI=require(script.WindUI)
local w=WindUI:CreateWindow({Title="Test"})
local t=w:Section({Title="Views"}):Tab({Title="Main"})
t:Toggle({Flag="test"})
t:Toggle({Flag="test"})
t:UnknownWidget({})`);
  assert.ok(wind.notes.some((s) => s.includes("Duplicate flag")));
  assert.ok(wind.notes.some((s) => s.includes("UnknownWidget")));
  for (const [url, window, tab, control] of [
    ["https://sirius.menu/gen2", "name", "CreateTab", "CreateToggle"],
    ["https://sirius.menu/rayfield", "Name", "CreateTab", "CreateToggle"],
    [
      "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
      "Title",
      "Tab",
      "Toggle",
    ],
  ]) {
    const sample = `local UI=loadstring(game:HttpGet("${url}"))()
local w=UI:CreateWindow({${window}="Tools"})
local tab=w:${tab}({${window}="Main"})
local toggle=tab:${control}({${window}="Enabled",Callback=function(v) print(v) end})`;
    assert.ok((await run(sample)).minis?.out.includes("Polymorph-Minis"));
    assert.equal(
      (await run(sample.replace('"Tools"', '"Tools",KeySystem=true'))).minis,
      null,
    );
  }
  assert.ok((await run("local = ")).error);
  if (!process.env.PARSER_ONLY) {
    await page.evaluate(() => document.fonts.ready);
    await page.screenshot({ path: "desktop.png" });
    await page.evaluate(async () => document.fonts.ready);
    await page
      .context()
      .grantPermissions(["clipboard-write", "clipboard-read"]);
    await page.click("#copy");
    const output = await page.evaluate(() => navigator.clipboard.readText());
    assert.ok(output.includes('Title = "Inputs"'));
    await (
      await import("node:fs/promises")
    ).writeFile("../tools/preview-check.luau", output);
    await page.click('.navbtn:text("Appearance")');
    await page.click(".swatches button:nth-child(4)");
    await page.click(".ui .drop");
    await page.click('.picklist button:text-is("Teal")');
    await page.click('button:text-is("Top")');
    await page.click('a[href="#example"]');
    await page.click('#wide .navbtn:text("Profiles")');
    await page.click('a[href="#elements"]');
    await page.screenshot({ path: "elements.png" });
    const thumb = page.locator("body > .snake-scroll:visible").first();
    const rect = await thumb.boundingBox();
    await page.mouse.move(rect.x + 7, rect.y + 9);
    await page.mouse.down();
    await page.mouse.move(rect.x + 7, rect.y + 100);
    await page.mouse.up();
    assert.ok(await page.evaluate(() => scrollY > 0));
    const { catalog } = JSON.parse(
      await readFile("public/catalog.json", "utf8"),
    );
    assert.deepEqual(
      await page.locator("#element-list li").allTextContents(),
      catalog,
    );
    assert.equal(
      await page.locator("#elements :is(img,button,input)").count(),
      0,
    );
    await page.setViewportSize({ width: 390, height: 854 });
    assert.ok(
      await page
        .locator("#element-list")
        .evaluate((n) => n.scrollWidth <= n.clientWidth),
    );
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.click('a[href="#rebuilder"]');
    await page.click(".history summary");
    assert.equal(await page.locator(".history a:visible").count(), 5);
    await page.click(".history summary");
    await page.click("#sample");
    await page.click("#convert");
    await page.waitForFunction(
      () => document.querySelector("#output").value.length > 0,
    );
    const full = await page.inputValue("#output");
    assert.ok(
      await page.locator("#miniOffer").isVisible(),
      await page.textContent("#notes"),
    );
    await page.click("#swapTarget");
    assert.match(
      await page.inputValue("#output"),
      /Polymorph-Minis\/main\/Minis.luau/,
    );
    await page.click("#swapTarget");
    assert.equal(await page.inputValue("#output"), full);
    assert.ok(await page.locator(".snake-scroll:visible").count());
    await page.screenshot({ path: "editor.png" });
    await page.setViewportSize({ width: 390, height: 854 });
    await page.click(".brand");
    await page.click("#reset");
    await page.evaluate(() => window.scrollTo(0, 0));
    await page.screenshot({ path: "small.png", fullPage: false });
    assert.equal(
      await page.evaluate(() => document.documentElement.scrollWidth),
      390,
    );
  }
} finally {
  await browser.close();
  server.close();
}
