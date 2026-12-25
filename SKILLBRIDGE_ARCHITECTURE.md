# SkillBridge — Serverpod 4.2.0 Architecture & Pro Capabilities

SkillBridge is a personalized technology intelligence, learning, project planning, and opportunity growth platform built with **Flutter**, **Serverpod 4.2.0**, **PostgreSQL**, and **Gemini 2.5 Flash**.

## End-to-End Request Flow

```
Flutter UI
  -> Repository (error handling & safe typed calls)
  -> Generated Serverpod Client (`hello_serverpod_client`, 90s timeout for live feeds)
  -> Authenticated Serverpod Endpoint (`requireLogin => true`, server-derived `authUserId`)
  -> Service Layer (validation, ownership checks, transactions, caching, AI guards)
  -> PostgreSQL / Serverpod Cloud Storage / External Public APIs / Gemini 2.5 Flash
```

## Serverpod Role Across Every Capability

| Capability | Module / Endpoint | Role of Serverpod 4.2.0 |
|---|---|---|
| **Auth & Security** | `EmailIdp`, `JwtRefresh`, `SkillBridgeAuth` | Signed JWT sessions, password hashing, `requireLogin`, ownership-scoped DB queries. |
| **Private File Storage** | `attachment` (`lib/src/attachments/`) | `session.storage` (`'private'`, `ServerpodCloudProvider.private` with `DatabaseCloudStorage` local fallback). Direct upload tickets (`createUploadDescription`/`verifyUpload`, up to 10 MB) + inline small uploads (`<= 256 KB`), strict MIME/extension allowlist, FIPS 180-4 SHA-256 checksums, metadata in `attachment_record`, rollback blob cleanup on DB error. |
| **Database Architecture** | `migrations/` (11 additive migrations incl. `20261224150328229-phase18-pro-scaling`) | Typed ORM, transactions (`session.db.transaction`), unique dedup constraints, composite query indexes, append-only audit tables (`growth_evidence_audit`, `notification_delivery_attempt`, `background_job_run`), backward-compatible `limit`/`offset` pagination. |
| **Caching & Performance** | `UserScopedCache`, `DashboardService` | Strictly user-isolated 60s TTL snapshot cache keyed by `authUserId`, explicit invalidation on writes, `Stopwatch` response-time logging, zero Gemini calls on reads. |
| **Real-Time Intelligence** | `SyncNotificationBridge`, `NotificationEndpoint.subscribeNotifications` | Authenticated `session.messages` streams, outbox persistence in `notification_item`, interest-matched alerts only when new items are inserted (never on failed/empty/duplicate syncs), quiet hours & preference enforcement. |
| **Background Automation** | `NotificationScheduler`, `FeedSyncCalls`, `OpportunitySyncCalls`, `NotificationAutomationCalls` | Persisted recurring `FutureCall`s (`sb-process-notifications` 15m, `sb-process-digests` hourly, `sb-sync-tech-feeds` 6h, `sb-sync-opportunities` 12h), retry policies, unique `(jobName, runKey)` idempotency claims, persisted `durationMs`. |
| **Live Tech & Opportunity Feeds** | `technologyUpdate`, `opportunity`, `SourceHealthStore` | 10 official RSS/Atom feeds + 8 public opportunity APIs, URL canonicalization, deduplication, persisted `feed_source_health` diagnostics surviving restarts. |
| **Gemini 2.5 Flash AI** | `lib/src/ai/`, `guidance`, `projectIntelligence`, `roadmap`, `dashboard`, `technologyUpdate`, `opportunity` | Server-side API key only, header-only auth, structured JSON schema validation, bounded retries/timeouts, cooldown guards, explicit provenance labels, no silent fake fallback. |
| **Monitoring & Diagnostics** | `diagnostics.getSystemHealth` | Developer/operator-gated endpoint reporting DB ping latency, AI config/model (never key), cache efficiency, stale running jobs, recent `BackgroundJobRun` durations, and persisted `FeedSourceHealth`. |

## Demo Walkthrough (10 Backend Capabilities)

1. **Auth & Protected APIs:** Sign in via Email IDP; confirm unauthenticated RPC calls are rejected.
2. **PostgreSQL Persistence:** Create a Goal, Skill, Project, or Evidence item and relaunch the app.
3. **Real-Time Notifications:** Open `Updates & Alerts` while authenticated stream `notification.subscribeNotifications` is live.
4. **Scheduled Background Jobs:** Inspect `diagnostics.getSystemHealth` (dev mode) to see `BackgroundJobRun` history and `durationMs`.
5. **Live Technology Feed Ingestion:** Tap `Check for New Trends` on `Latest Tech Updates` to fetch real public feeds with deduplication and persisted `feed_source_health`.
6. **Gemini-Powered Intelligence:** Generate simple article explanations, project analysis/plans, adaptive learning plans, opportunity fit explanations, and growth overview insights.
7. **Secure File Handling:** Open any Project or Evidence item → `Private files` → upload, preview (with SHA-256 verification), and delete a private file.
8. **Database Transactions:** Atomic evidence audit writes, roadmap reordering, attachment rollback cleanup, and `markAllAsRead`.
9. **Monitoring & Diagnostics:** Call `diagnostics.getSystemHealth` in development (or via `diagnosticsAdminUserIds` in production).
10. **Cloud Deployment Readiness:** Review `Dockerfile`, `config/production.yaml`, `config/passwords.example.yaml`, and `scloud.yaml`.

## Pre-Production Cloud Deployment Checklist

- Replace any starter project ID in `scloud.yaml` with **your own** Serverpod Cloud project ID before deploying.
- Set real production secrets via environment variables / Serverpod Cloud secrets (`database`, `jwtRefreshTokenHashPepper`, `jwtHmacSha512PrivateKey`, `emailSecretHashPepper`, `geminiApiKey`, `serviceSecret`, `diagnosticsAdminUserIds`).
- Update `apiServer`/`insightsServer`/`webServer` hostnames in `config/production.yaml` (HTTPS enabled).
- Rebuild Flutter release APK/AAB pointing `--dart-define=SERVER_URL=https://<your-api-host>` with a real release signing keystore.
- Configure a real SMTP/transactional email provider for production registration & password reset codes.
- Run `scloud deploy` only after authorizing billable cloud resources.
