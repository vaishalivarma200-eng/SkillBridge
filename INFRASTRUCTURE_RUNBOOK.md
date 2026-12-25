# SkillBridge — Infrastructure, Serverpod Pro & DevOps Runbook

## 1. Serverpod Pro Cloud Deployment (Existing Subscription)

`serverpod_cli 4.2.0` includes native `serverpod cloud` commands — no separate `scloud` install is required.

```powershell
# 1. Authenticate with your existing Serverpod Pro account (opens browser)
serverpod cloud login

# 2. List existing projects and verify subscription entitlements
serverpod cloud project list

# 3. Create a NEW dedicated SkillBridge project (NEVER deploy to starter ID harshabcd9)
cd C:\Users\Vaishali\ServerPod-Hackathon\hello_serverpod_server
serverpod cloud project create

# 4. Provision/verify managed PostgreSQL and private Cloud Storage
serverpod cloud db list
serverpod cloud storage list

# 5. Set all required server-side secrets (never commit these!)
serverpod cloud password set geminiApiKey "<YOUR_KEY>"
serverpod cloud password set geminiModel "gemini-2.5-flash"
serverpod cloud password set resendApiKey "<YOUR_RESEND_KEY>"
serverpod cloud password set emailFromAddress "SkillBridge <no-reply@your-domain.com>"
serverpod cloud password set serviceSecret "<STRONG_RANDOM_SECRET>"
serverpod cloud password set metricsBearerToken "<STRONG_RANDOM_SECRET>"
serverpod cloud password set diagnosticsAdminUserIds "<OPERATOR_AUTH_USER_ID>"
# Optional FCM HTTP v1 push notifications:
serverpod cloud password set firebaseProjectId "<FIREBASE_PROJECT_ID>"
serverpod cloud password set firebaseAccessToken "<ROTATED_OAUTH_TOKEN>"

# 6. Deploy (explicit user approval required before creating billable resources)
serverpod cloud deploy
```

## 2. Local Reproducible Docker Stack (Separate Named Volume)

Uses `skillbridge_pgdata` — **never touches** Serverpod's embedded `.serverpod/development/pgdata`.

```powershell
Copy-Item .env.example .env   # Fill strong passwords before running
docker compose up --build -d
# With Prometheus (127.0.0.1:9090) + Grafana (127.0.0.1:3000, auth required):
docker compose --profile monitoring up -d
# Isolated test PostgreSQL (127.0.0.1:5433, tmpfs):
docker compose --profile test up -d postgres_test
```

Before starting `--profile monitoring`, place your `METRICS_BEARER_TOKEN` in a local ignored secret file mounted at `/etc/prometheus/secrets/metrics_token` inside Prometheus.

## 3. Private File Storage (Serverpod Cloud Storage / S3)

- Local dev uses `ServerpodCloudProvider.private(fallback: () => DatabaseCloudStorage('private'))`.
- Production on Serverpod Cloud automatically upgrades `'private'` storage to managed private object storage (S3-compatible boundary).
- Every file is validated against strict MIME/extension allowlists, max sizes (`10 MB` direct upload, `256 KB` inline RPC), path-traversal guards, FIPS 180-4 SHA-256 checksums, and `authUserId` ownership.

## 4. Database Backup & Recovery

```powershell
# Backup (Docker PostgreSQL)
docker compose exec -T postgres pg_dump -U postgres -Fc skillbridge > skillbridge_backup.dump

# Restore into a NEW/empty database (never overwrite production blindly)
docker compose exec -T postgres pg_restore -U postgres -d skillbridge_restore --clean --if-exists < skillbridge_backup.dump
```

Rollback strategy:
1. All migrations (`migrations/`) are strictly additive — previous server images can safely run against newly added nullable columns/tables.
2. Restore the prior Serverpod Cloud deployment revision or Docker image tag.
3. Verify `/livez` and `/readyz` return HTTP 200.

## 5. Firebase Cloud Messaging (Android Push)

- Server-side `FcmDeliveryProvider` implements `NotificationDeliveryProvider` (`NotificationChannel.push`) alongside `InAppDeliveryProvider` (in-app realtime streams stay active even if FCM is unconfigured).
- Device tokens are registered/deactivated via authenticated `notification.registerDeviceToken` and `notification.removeDeviceToken`.
- Expired/unregistered tokens (`UNREGISTERED` / `HTTP 404`) are deactivated automatically.
- To enable Android client push reception, run `flutterfire configure` locally with your own Firebase project (do NOT commit `google-services.json` or service account keys).

## 6. Automated Testing & Windows Test-Runner Note

- All **58+ pure-Dart unit tests** run cleanly on Windows via `dart test test/unit`.
- `test/integration/` tests require an isolated PostgreSQL instance (`docker compose --profile test up -d postgres_test` on port `5433`) and run reliably on Linux/CI. On Windows, the Serverpod `serverpod_test_tools.dart` runner currently exits early after `Running build hooks...` (tracked upstream Windows runner limitation).

## 7. Android Production Release Signing

- Copy `hello_serverpod_flutter/android/key.properties.example` to `hello_serverpod_flutter/android/key.properties` (gitignored) or set `SKILLBRIDGE_STORE_FILE`, `SKILLBRIDGE_STORE_PASSWORD`, `SKILLBRIDGE_KEY_ALIAS`, `SKILLBRIDGE_KEY_PASSWORD`.
- Build with production HTTPS backend URL and strict signing check:
  ```powershell
  $env:REQUIRE_RELEASE_SIGNING="true"
  flutter build appbundle --release --dart-define=SERVER_URL=https://<your-api-host>
  ```
