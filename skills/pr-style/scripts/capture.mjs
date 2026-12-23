#!/usr/bin/env node
// Screenshots and flow recordings for PR media.
//
//   node capture.mjs shot   --url <url> --out <dir> --name <name> [--viewports 1440,390] [--height 900] [--full]
//   node capture.mjs record --url <base> --steps flow.json --out <dir> --name <name> [--viewport 1280x800]
//
// shot   -> <out>/<name>-<width>.png for each viewport
// record -> <out>/<name>.webm (turn into a GIF with to-gif.sh)
import { createRequire } from 'node:module';
import { mkdirSync, readFileSync, renameSync } from 'node:fs';
import { join, resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

function loadPlaywright() {
  const bases = [join(process.cwd(), 'noop.js'), fileURLToPath(import.meta.url)];
  for (const base of bases) {
    try { return createRequire(base)('playwright'); } catch {}
  }
  const here = dirname(fileURLToPath(import.meta.url));
  console.error(`playwright not found. Install once:\n  npm --prefix ${here} install && npx --prefix ${here} playwright install chromium`);
  process.exit(1);
}

const [mode, ...rest] = process.argv.slice(2);
const args = {};
for (let i = 0; i < rest.length; i++) {
  const k = rest[i].replace(/^--/, '');
  const next = rest[i + 1];
  if (next === undefined || next.startsWith('--')) args[k] = true;
  else { args[k] = next; i++; }
}

if (!['shot', 'record'].includes(mode) || !args.url || !args.out || !args.name) {
  console.error('usage: capture.mjs shot|record --url <url> --out <dir> --name <name> [--viewports 1440,390] [--steps flow.json]');
  process.exit(2);
}

const { chromium } = loadPlaywright();
const out = resolve(args.out);
mkdirSync(out, { recursive: true });
// Prefer Playwright's own Chromium; fall back to the installed Chrome.
const browser = await chromium.launch().catch(() => chromium.launch({ channel: 'chrome' }));

try {
  if (mode === 'shot') {
    const widths = String(args.viewports || '1440,390').split(',').map(Number);
    for (const width of widths) {
      const phone = width < 600;
      const context = await browser.newContext({
        viewport: { width, height: Number(args.height) || (phone ? 844 : 900) },
        deviceScaleFactor: 2,
        isMobile: phone,
        hasTouch: phone,
      });
      const page = await context.newPage();
      await page.goto(args.url, { waitUntil: 'networkidle' });
      if (args.wait) await page.waitForTimeout(Number(args.wait));
      const file = join(out, `${args.name}-${width}.png`);
      await page.screenshot({ path: file, fullPage: Boolean(args.full) });
      console.log(file);
      await context.close();
    }
  } else {
    if (!args.steps) throw new Error('record needs --steps flow.json');
    const steps = JSON.parse(readFileSync(resolve(args.steps), 'utf8'));
    const [w, h] = String(args.viewport || '1280x800').split('x').map(Number);
    const context = await browser.newContext({
      viewport: { width: w, height: h },
      recordVideo: { dir: out, size: { width: w, height: h } },
    });
    const page = await context.newPage();
    const base = new URL(args.url);
    await page.goto(base.href, { waitUntil: 'networkidle' });
    for (const step of steps) {
      const [op, val] = Object.entries(step)[0];
      if (op === 'goto') await page.goto(new URL(val, base).href, { waitUntil: 'networkidle' });
      else if (op === 'click') await page.click(val);
      else if (op === 'fill') await page.fill(val[0], val[1]);
      else if (op === 'press') await page.press(val[0], val[1]);
      else if (op === 'hover') await page.hover(val);
      else if (op === 'waitFor') await page.waitForSelector(val, { timeout: 30000 });
      else if (op === 'wait') await page.waitForTimeout(Number(val));
      else if (op === 'scroll') await page.mouse.wheel(0, Number(val));
      else throw new Error(`unknown step: ${op}`);
    }
    const video = page.video();
    await context.close();
    const file = join(out, `${args.name}.webm`);
    renameSync(await video.path(), file);
    console.log(file);
  }
} finally {
  await browser.close();
}
