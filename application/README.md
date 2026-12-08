## Tutor Buddy — reconstructed PHP/MySQL MVP

This is a new implementation based on the available Tutor Buddy project report and supplied interface pages. It is **not** the recovered original CodeIgniter backend or Flutter client.

### Included
- Responsive interface with a refreshed purple/orange Tutor Buddy visual identity
- Student, tutor, and combined-role registration
- Login/logout with password hashing and password-hash upgrades
- Tutor profile editing, search and detail pages
- Session requests and tutor/student booking status transitions
- CSRF protection, output escaping, parameterized PDO queries, security headers and secure-cookie configuration
- Booking-overlap checks when requests are created and accepted
- GitHub Actions checks for PHP syntax, Composer metadata, MySQL schema and Chromium browser flows

### Requirements
- PHP 8.2+ with PDO MySQL
- MySQL 8+
- Composer for metadata validation
- Node 22 and Playwright/Chromium for browser tests

### Local setup
1. Create a MySQL database/user or use the supplied schema.sql.
2. Copy .env.example to .env and configure DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASS.
3. Set APP_ENV=local and SESSION_SECURE=false for local HTTP development only.
4. Point the web server document root at public/; keep .env outside the document root.
5. Run php -l public/index.php and php tests/smoke.php after configuring MySQL.

### Docker deployment
See the repository-root DEPLOYMENT.md, Dockerfile, and compose.yaml. Production requires HTTPS, APP_ENV=production, SESSION_SECURE=true, strong secrets, a least-privilege DB account, backups, monitoring and a staging verification pass.

### Known release limitations
This is a technically deployable MVP, **not yet ready for an unrestricted public tutoring launch**. It has no email verification/password reset, payments, messaging, video sessions, tutor vetting, reviews, admin moderation, abuse reporting, privacy/retention workflow, or external monitoring. Tutor role selection is self-service. Login throttling is session-scoped and must be supplemented by edge/WAF rate limiting. Session date handling uses the PHP server timezone rather than each user's timezone. Review legal/privacy obligations and operational controls before onboarding real users.

### Test status
The repository includes automated Chromium screenshots and flows for the landing page, mobile overflow, registration, profile persistence and dashboard navigation. A CI workflow is configured; a successful run and a separate staging/browser review must be confirmed before release.
