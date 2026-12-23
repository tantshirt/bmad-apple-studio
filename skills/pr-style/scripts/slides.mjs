import { chromium } from 'playwright';
const browser = await chromium.launch({ channel: 'chrome' });
const page = await browser.newPage({ viewport: { width: 1920, height: 1080 } });
for (const n of ['title','problem','complex','ours','close','sprint1','sprint2','sprint3','sprint4']) { await page.goto(`http://127.0.0.1:4300/${n}.html`); await page.screenshot({ path: `${process.argv[2]}/slide-${n}.png` }); }
await browser.close();
