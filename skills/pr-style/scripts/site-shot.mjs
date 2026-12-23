import { chromium } from 'playwright';
const out = process.argv[2];
const browser = await chromium.launch({ channel: 'chrome' });
const page = await browser.newPage({ viewport: { width: 1440, height: 900 } });
for (const [name, sel] of [['ARCHITECTURE-SPINE', 'pre.mermaid'], ['Journey_Map', 'pre.mermaid'], ['Project_Brief', 'pre.mermaid'], ['taiga', 'img']]) {
  await page.goto(`http://127.0.0.1:4300/${name}.html`);
  await page.waitForTimeout(2500);
  const els = await page.locator(sel).all();
  for (let i = 0; i < Math.min(els.length, 3); i++) await els[i].screenshot({ path: `${out}/${name}-${i}.png` });
  const svgs = await page.locator('pre.mermaid svg').count();
  console.log(name, 'diagrams drawn:', svgs);
}
await browser.close();
