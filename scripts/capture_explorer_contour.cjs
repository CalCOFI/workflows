#!/usr/bin/env node
// capture_explorer_contour.cjs — the files the CalCOFI Explorer's Contour view gives a person for a link.
//
// Opens each link in Chrome, waits for the surface, then clicks the page's own GeoTIFF button (and Zip, where asked) and
// keeps what the browser downloads. Nothing is read out of the page: these are the files anyone gets from the same link.
// verify_contour-parity.qmd compares them with calcofi4r and calcofi4py.
//
//   NODE_PATH=<explore checkout>/node_modules node scripts/capture_explorer_contour.cjs <views.json> <out_dir>
//
// views.json: [{key, url, tif, zip, png}, …] → <key>.tif, <key>.zip, <key>.png. EXPLORE_BASE swaps
// https://calcofi.io/explore/ for another build of the Explorer (a preview). Exits 1 if any view fails.
const fs = require("fs"), os = require("os"), path = require("path"), puppeteer = require("puppeteer-core");
const CHROME = process.env.CHROME_PATH || "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
const LIVE = "https://calcofi.io/explore/", BASE = process.env.EXPLORE_BASE || LIVE;
const [views_json, out] = process.argv.slice(2);
if (!views_json || !out) { console.error("usage: capture_explorer_contour.cjs <views.json> <out_dir>"); process.exit(2); }
const views = JSON.parse(fs.readFileSync(views_json, "utf8")), sleep = (ms) => new Promise((r) => setTimeout(r, ms));
fs.mkdirSync(out, { recursive: true });

(async () => {
  // no --disable-gpu: the map is WebGL and renders blank without it
  const browser = await puppeteer.launch({ executablePath: CHROME, headless: "new", args: ["--no-sandbox", "--hide-scrollbars"] });
  const one = async (v) => {
    const ctx = await browser.createBrowserContext(), dir = fs.mkdtempSync(path.join(os.tmpdir(), "explore-"));
    try {
      const page = await ctx.newPage(), cdp = await page.createCDPSession();
      await cdp.send("Browser.setDownloadBehavior", { behavior: "allow", downloadPath: dir, browserContextId: ctx.id });
      await page.setViewport({ width: 1440, height: 900, deviceScaleFactor: 1.5 });
      const u = new URL(v.url.replace(LIVE, BASE)); u.searchParams.set("tour", "off"); u.searchParams.set("theme", "light");
      const hide = u.searchParams.get("hide"); if (hide) u.searchParams.set("hide", hide.split(",").filter((x) => x !== "select").join(",")); // the buttons live in this panel
      await page.goto(u.href, { waitUntil: "load", timeout: 90000 });
      const get = async (sel, ext) => {
        await page.waitForSelector(`${sel}:not([disabled])`, { visible: true, timeout: 90000 });
        await page.$eval(sel, (b) => b.click());
        const t = Date.now(); let f;
        while (!(f = fs.readdirSync(dir).find((x) => x.endsWith(ext)))) { if (Date.now() - t > 60000) throw new Error(`no ${ext} came down`); await sleep(200); }
        fs.copyFileSync(path.join(dir, f), path.join(out, `${v.key}${ext}`)); return f;
      };
      // the panel can open on its What step: "Filters" goes to the one with the download bar
      await page.waitForFunction(() => {
        const b = document.querySelector("[data-tif]"); if (b && !b.disabled) return true;
        if (!b) [...document.querySelectorAll("button")].find((x) => x.textContent.trim() === "Filters")?.click();
        return false;
      }, { polling: 500, timeout: 90000 });
      await sleep(4000); // the first answer can be superseded while the page settles
      const got = [];
      if (v.tif) got.push(await get("[data-tif]", ".tif"));
      if (v.zip) got.push(await get(".dl-zip", ".zip"));
      if (v.png) { await page.screenshot({ path: path.join(out, `${v.key}.png`) }); got.push("picture"); }
      console.log(`${v.key}: ${got.join(", ")}`);
    } catch (e) { process.exitCode = 1; console.error(`${v.key} FAILED: ${e.message}`); }
    fs.rmSync(dir, { recursive: true, force: true }); await ctx.close();
  };
  await Promise.all(views.map(one));
  await browser.close();
})();
