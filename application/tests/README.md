# Test coverage

- `smoke.php`: MySQL schema and password-hashing smoke test.
- `browser-smoke.mjs`: real Chromium checks for HTTP response, landing-page rendering, mobile horizontal overflow, registration, profile persistence, and dashboard navigation. Screenshots are emitted to the CI artifact directory.

Run the browser test with Playwright installed and the app served at `APP_URL`. The GitHub Actions workflow installs Chromium and uploads the screenshots for review.
