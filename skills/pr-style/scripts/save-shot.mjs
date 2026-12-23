import { chromium } from 'playwright';
const [out, email, projectId] = process.argv.slice(2);
const browser = await chromium.launch({ channel: 'chrome' });
const page = await browser.newPage({ viewport: { width: 1440, height: 1000 } });
const errors = [];
page.on('pageerror', e => errors.push(e.message));
if (!projectId) {
  await page.goto('http://localhost:4200/register');
  await page.getByLabel(/name/i).first().fill('Demo Engineer');
  await page.getByLabel(/email/i).fill(email);
  await page.getByLabel(/password/i).first().fill('a-long-enough-password');
  await page.getByRole('button', { name: /create|register|sign up/i }).click();
  await page.waitForURL('**/projects');
  const me = await page.evaluate(async () => (await fetch('/api/v1/account', { credentials: 'same-origin' })).json());
  console.log(me.organisationId);
  await browser.close();
  process.exit(0);
}
await page.goto('http://localhost:4200/sign-in');
await page.getByLabel(/email/i).fill(email);
await page.getByLabel(/password/i).first().fill('a-long-enough-password');
await page.getByRole('button', { name: /sign in/i }).click();
await page.waitForURL('**/projects');
await page.goto(`http://localhost:4200/projects/${projectId}`);
await page.getByRole('link', { name: 'Lay out a run' }).click();
await page.getByRole('button', { name: 'Lay out the run' }).click();
await page.getByRole('region', { name: 'Run result' }).waitFor();
// drop the first save on purpose to show the retry
let dropped = false;
await page.route('**/api/projects/*/runs/*', route => {
  if (!dropped && route.request().method() === 'PUT') { dropped = true; return route.abort(); }
  return route.continue();
});
await page.getByRole('button', { name: 'Save to this project' }).click();
await page.getByText('Not saved').waitFor();
await page.getByRole('region', { name: 'Save', exact: true }).scrollIntoViewIfNeeded();
await page.screenshot({ path: `${out}/2-not-saved.png` });
await page.getByRole('button', { name: 'Retry' }).click();
await page.getByText('● Saved').waitFor();
const url = page.url();
await page.reload();
await page.getByRole('region', { name: 'Run result' }).waitFor();
await page.getByText('● Saved').waitFor();
await page.screenshot({ path: `${out}/1-reopened.png`, fullPage: true });
console.log(JSON.stringify({ errors, url }));
await browser.close();
