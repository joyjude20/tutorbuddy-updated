import { chromium } from 'playwright';
import assert from 'node:assert/strict';

const base = process.env.APP_URL || 'http://127.0.0.1:8080';
const browser = await chromium.launch({ headless: true });
const page = await browser.newPage({ viewport: { width: 1440, height: 1000 } });
const errors = [];
page.on('pageerror', error => errors.push(error.message));
try {
  const home = await page.goto(base, { waitUntil: 'networkidle' });
  assert.equal(home.status(), 200);
  await page.getByRole('heading', { name: /Knowledge is better/i }).waitFor();
  await page.screenshot({ path: 'artifacts/home-desktop.png', fullPage: true });

  await page.setViewportSize({ width: 390, height: 844 });
  await page.reload({ waitUntil: 'networkidle' });
  const overflow = await page.evaluate(() => document.documentElement.scrollWidth > window.innerWidth);
  assert.equal(overflow, false, 'mobile layout must not overflow horizontally');
  await page.screenshot({ path: 'artifacts/home-mobile.png', fullPage: true });

  await page.getByRole('link', { name: /Join us/i }).click();
  await page.getByRole('heading', { name: /Create your account/i }).waitFor();
  await page.locator('input[name="first_name"]').fill('Browser');
  await page.locator('input[name="last_name"]').fill('Test');
  await page.locator('input[name="email"]').fill(`browser-${Date.now()}@example.test`);
  await page.locator('input[name="password"]').fill('Secure-Test-Password-2026!');
  await page.locator('select[name="role"]').selectOption('student');
  await page.getByRole('button', { name: /Create account/i }).click();
  await page.getByRole('heading', { name: /Profile settings/i }).waitFor();
  await page.locator('input[name="city"]').fill('Yaounde');
  await page.getByRole('button', { name: /Save profile/i }).click();
  await page.getByRole('heading', { name: /Profile settings/i }).waitFor();
  await page.getByRole('link', { name: /Dashboard/i }).click();
  await page.getByRole('heading', { name: /Your tutoring requests/i }).waitFor();
  assert.deepEqual(errors, [], 'browser console must have no uncaught page errors');
  console.log('Browser smoke checks passed: home, mobile layout, registration, profile save, dashboard.');
} finally {
  await browser.close();
}
