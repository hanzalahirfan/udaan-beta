# Udaan beta

Platform for students and professionals. This invitation-only pilot provides career and study assessments, progress tracking, a searchable library, mentor review and an encrypted document vault. Use only fictional details and sample documents during testing. Do not use the pilot to make high-stakes decisions.

## Hosted deployment

Use one free Docker service on Railway or Render with a dedicated Neon PostgreSQL database. React builds in the first stage, then FastAPI serves the API and web interface from the same origin. The supplied render.yaml is only for a fresh Render deployment. On Railway use the root Dockerfile, generate a public domain and set the health check to /api/health. Configure secrets privately before starting the app. Review commits before deploying. Do not create a second service.

Configure UDAAN_BETA=true, DEMO_MODE=false, BACKGROUND_JOBS=true, OPENBLAS_NUM_THREADS=1 and OLLAMA_PARALLEL=3. The host provides PORT and either RAILWAY_PUBLIC_DOMAIN or RENDER_EXTERNAL_URL. Set PUBLIC_URL to the full HTTPS origin if you need to override the default. Provide the following values through the service's private environment settings.

| Setting | Purpose |
| --- | --- |
| DATABASE_URL | PostgreSQL connection string with sslmode=require or stronger |
| SECRET_KEY | Stable random value of at least 40 characters. Back it up separately before collecting data. Losing it makes encrypted fields unreadable. |
| ADMIN_EMAIL and ADMIN_PASSWORD | First admin login. Use a random password of at least 16 characters. Change it in the app after signing in. Changing the environment later does not reset a database account. |
| BETA_INVITE | Random registration code of at least 10 characters. Rotate after intake. |
| CF_ACCOUNT_ID and CF_API_TOKEN | Workers AI account and scoped API token on the Free plan |
| TAVILY_API_KEY | Dedicated free Tavily key with paid usage disabled |

## Testing

Use /api/health for liveness and /api/ready to check database connectivity, the built interface, beta flags and whether provider credentials are present. Run python verify_beta.py with the HTTPS origin. Verify the model with the admin test and a real search before inviting testers. A configured key does not establish that a provider works.

For local development, run npm ci and npm run build in frontend. Install backend/requirements-dev.txt in an isolated Python environment. Run python -m pytest and python pilot_check.py from backend. Never point TEST_DATABASE_URL at an existing live database. The cohort simulation uses a disposable SQLite database, five clients and 105 fictional accounts. It does not measure cloud capacity.

## Pilot limits

- Use small staggered test groups. The free host sleeps after inactivity. Budget for cold starts and watch free limits. Do not enable paid overages. After three minutes without API activity, the worker pauses database checks. Reminders and scheduled account changes may be delayed until activity resumes.
- New file contents are encrypted in PostgreSQL. The beta limits raw uploads to 3 MiB per tester and 320 MiB in total before encryption overhead.
- Only opted-in adults use hosted generative AI. Recent chat and selected guidance facts may be sent to Cloudflare. Redaction cannot guarantee anonymity. Under-18 guidance uses library excerpts and rules with guardian controls. Job letters and mentor briefs use templates in hosted mode.
- Search sends catalog topics and general locations to Tavily. Search excerpts may be incomplete. Verify dates, requirements and fees on the original site. Shared queries are cached for 24 hours and uncached requests are capped at 900 per UTC calendar month. A search can use two queries.
- If credentials are absent, the library and rules remain available. The Finder requires its own key. The platform does not send email or WhatsApp messages unless a separate notification service is configured.
- Before genuine student use, complete privacy and safeguarding reviews, assign staff for safety alerts, validate the scoring and translations, rehearse backup restoration, and verify account recovery and guardian approval workflows. The pilot is not an emergency service.

