import { chromium } from "../site/node_modules/playwright-core/index.mjs";
import { randomUUID } from "node:crypto";
import assert from "node:assert/strict";
const browser = await chromium.launch({
  executablePath:
    process.env.CHROME ||
    "C:/Program Files/Google/Chrome/Application/chrome.exe",
});
try {
  const page = await browser.newPage({
    viewport: { width: 1250, height: 800 },
  });
  page.setDefaultTimeout(5000);
  page.on("pageerror", (e) => console.log(e.message));
  await page.goto("http://127.0.0.1:5188/");
  await page.screenshot({ path: "../tools/cloud-home.png" });
  await page.click('a[href="#register"]');
  await page.fill("[name=name]", "QA" + randomUUID().slice(0, 7));
  await page.fill("[name=password]", "Z3!" + randomUUID());
  await page.click("#submit");
  await page.click("#new");
  await page.fill("[name=title]", "Test");
  await page.fill("[name=source]", 'print("Hello")');
  await page.click("#modal .primary");
  await page.waitForSelector("#launch");
  await page.click("#launch");
  await page.waitForSelector("#install");
  await page.waitForSelector("pre:text('loadstring')");
  await page.click("#cancel");
  await page.click("#list button:text('Analytics')");
  await page.waitForSelector(".chart");
  await page.click("nav button:text('Settings')");
  await page.click("[data-theme='2']");
  await page.click("#save");
  await page.waitForSelector("#notice:text('Settings saved')");
  await page.setViewportSize({ width: 375, height: 790 });
  for (const tab of ["Settings", "Scripts", "Analytics", "Control"]) {
    await page.click("nav button:text('" + tab + "')");
    if (tab === "Analytics") await page.waitForSelector(".chart");
    assert.ok(
      await page.evaluate(() => document.documentElement.scrollWidth <= 375),
      tab,
    );
  }
  await page.click("#connect");
  const download = page.waitForEvent("download");
  await page.click("#modal .primary");
  const file = await download;
  const { execFileSync } = await import("node:child_process");
  execFileSync("luau-compile", ["--null", await file.path()]);
  await page.click("#cancel");
  await page.click("#logout");
  await page.waitForSelector("#landing:visible, #auth:visible");
  console.log("Browser flow passed");
} finally {
  await browser.close();
}
