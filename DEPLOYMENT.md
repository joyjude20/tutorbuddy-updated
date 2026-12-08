# Tutor Buddy deployment

## Deployment model

The included Docker Compose stack runs PHP 8.3 with Apache and PDO MySQL, plus MySQL 8.4 with a persistent named volume. Apache serves only `application/public`; the application environment file stays outside the document root. The app is bound to localhost on port 8080 so a TLS reverse proxy can sit in front of it.

## First deployment

1. Install Docker Engine and the Docker Compose plugin on a supported Linux host.
2. Copy `application/.env.example` to `application/.env`.
3. Set `APP_ENV=production`, `SESSION_SECURE=true`, a unique database password, and the matching database credentials. Use a long randomly generated MySQL root password in the host environment as `MYSQL_ROOT_PASSWORD`.
4. Export `DB_PASS` and `MYSQL_ROOT_PASSWORD` in the shell used to start Compose (or define them in the deployment environment; do not commit them).
5. Start with `docker compose up -d --build`.
6. Put a TLS reverse proxy in front of `127.0.0.1:8080`. Configure it to pass the original HTTPS scheme and restrict access to the app port to the proxy.
7. Verify the public HTTPS URL, registration, login, profile update, tutor search and booking workflow before inviting users.

The schema is automatically imported only when the MySQL data volume is first initialized. Existing volumes are not migrated automatically. Back up the database before applying schema changes.

## Operations checklist

- Store `application/.env` and root database credentials in a secrets manager; never commit them.
- Terminate TLS at a maintained reverse proxy and enable automatic certificate renewal.
- Restrict inbound traffic to 80/443 at the firewall; port 8080 is loopback-only by default.
- Schedule encrypted off-host database backups and test restoration.
- Monitor container health, PHP/Apache logs, database storage, disk space and uptime.
- Apply OS, Docker base-image, PHP and MySQL security updates regularly.
- Use a separate least-privilege database user for the app.
- Configure a privacy notice, terms, consent and a support contact before public launch.

## Release limitations — do not skip

This is a deployable technical MVP, not yet a complete public tutoring marketplace. There is no email verification or password reset, payment processing, messaging, video, tutor vetting, reviews, administrative moderation, abuse reporting, formal privacy/retention workflow, or external uptime/error monitoring. Login throttling is session-scoped and is not a substitute for edge/WAF rate limiting. The UI lets users self-select the tutor role. Session dates currently use the PHP server timezone; set the server timezone deliberately and add per-user time-zone support before relying on cross-region scheduling. Booking overlap protection currently checks accepted bookings when a request is submitted; production acceptance-time conflict validation and a dedicated scheduling test should be completed before real bookings are enabled.

## Verification

GitHub Actions runs PHP syntax checks, Composer metadata validation, MySQL schema smoke tests, and Chromium checks for landing-page rendering, mobile overflow, registration, profile persistence and dashboard navigation. A passing CI run is necessary but does not replace a staging deployment and manual browser testing on desktop and mobile.
