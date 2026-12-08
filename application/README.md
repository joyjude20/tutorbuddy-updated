## Tutor Buddy — reconstructed PHP/MySQL MVP

This application is a new implementation based on the available Tutor Buddy project report and supplied interface pages. It is **not** the recovered original CodeIgniter backend or Flutter client and should not be represented as proof that every feature existed in the original undergraduate submission.

### Features
- Responsive interface using a refreshed version of the original Tutor Buddy purple/orange visual palette
- Student, tutor, and combined-role registration
- Login/logout with password hashing
- Tutor profile editing
- Tutor search and detail pages
- Session booking requests and booking status management
- CSRF protection, output escaping, and parameterized PDO queries

### Requirements
- PHP 8.2+ with PDO MySQL
- MySQL 8+
- Composer (for dependency validation; runtime uses PHP PDO)

### Setup
1. Create a MySQL user with permission to create/use the `tutorbuddy` database, or create that database yourself.
2. Import `database/schema.sql` (it creates and selects the `tutorbuddy` database).
3. Copy `.env.example` to `.env` and set `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, and `DB_PASS` to match your MySQL setup.
4. Set `SESSION_SECURE=true` when serving the app over HTTPS.
5. Configure your web server document root to `public/` so `.env` remains outside the public web root.
6. Ensure PHP can read the environment configuration used by your deployment.

The app reads `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, and `DB_PASS`. Do not commit `.env`, secrets, or production credentials.

### Important limitations
This is an MVP, not a production-ready tutoring service. It currently does not provide email-based password reset, payments, messaging, video sessions, tutor verification, reviews, an admin console, a Flutter client, automated scheduling-conflict detection, or robust time-zone handling. Tutor role selection is self-service and is not a verification process. Add rate limiting, operational monitoring, backups, secure cookie settings, and deployment hardening before production use.

### Validation
Run `php -l public/index.php` and, after configuring MySQL, `php tests/smoke.php`. GitHub Actions runs syntax, Composer validation, schema import, and DB smoke checks for pushes and pull requests.
