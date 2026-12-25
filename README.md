# SkillBridge

> **"Growth is natural. Learning is a journey."**

SkillBridge is an intelligent technology learning, discovery, research, and personal growth platform built with **Flutter** and **Serverpod 4.2.0**.

---

## Problem Statement

Developers and learners face constant churn across AI, software engineering, cybersecurity, cloud, data science, and robotics. Conventional course checklists and generic task apps show *what* to tick off — not *what actually changed in the ecosystem*, *why it matters to your specific skills*, or *how your work connects to real projects and opportunities*.

---

## Key Features

- **Living Horizontal Growth Stream** — Nature-inspired Flutter dashboard guiding learners across *Explore → Learn → Practice → Build → Validate → Connect*.
- **Authentication & Guest Mode** — Email + Password (`serverpod_auth_idp` 4.2.0), Google OAuth (`google_sign_in` 7.2.0 with server-side ID-token verification & duplicate-account collision protection), and strictly read-only **Guest Mode** (`queries=0`).
- **Profile, Skills & Learning Goals** — Strictly user-scoped profiles, goals, and skills distinguishing `selfReported` vs. `independentlyEvidenced` work (zero numerical scores or leaderboards).
- **Live Technology Intelligence** — Verified public RSS/Atom feed ingestion across AI, software engineering, cybersecurity, cloud, data science, robotics, and emerging tech, with URL normalization, deduplication, and Gemini summaries.
- **Personalized AI Guidance (Gemini 2.5 Flash)** — Server-side Gemini integration for guidance recommendations, dashboard insights, project analysis, and learning roadmaps — preserving clear separation between facts, assumptions, suggestions, and unknowns.
- **Adaptive Learning Roadmaps** — Multi-step paths linked to goals, supporting reordering, completion evidence, attached learning resources, and immutable step history.
- **Project Intelligence** — Structured workspaces, analyses, and plans that can generate draft learning roadmaps transactionally.
- **Growth & Opportunity Intelligence** — Milestones, immutable evidence audit trails, skill history preservation, and verified public opportunity feeds (hackathons, conferences, open-source issues, early-career remote roles) with alignment checks.
- **Private File Attachments** — Serverpod Cloud Storage (`private` / `public`) with MIME/extension allowlists, SHA-256 checksums, and ownership enforcement.
- **Updates, Alerts & Starter Compatibility** — Persisted notifications, quiet hours, timezone-aware digests, immutable delivery audits, realtime streams, and **authenticated manual sync endpoints** (`refreshMyNotifications`, `generateMyDigestNow`, `syncPublicFeeds`, `syncPublicOpportunities`) so SkillBridge runs cleanly on Serverpod Cloud **Starter** (where `FutureCalls` are disabled) while keeping automatic `FutureCalls` ready for local / Growth+.
- **Observability & Security** — `/livez`, `/readyz`, `/startupz`, Bearer-protected zero-PII Prometheus `/metrics`, sliding-window rate limiting on public routes, and strict release-build HTTPS enforcement.

---

## Architecture

```text
ServerPod-Hackathon/
├── hello_serverpod_flutter/   # Flutter client (nature-inspired UI, secure token storage)
├── hello_serverpod_client/    # Generated type-safe Serverpod 4.2.0 Dart client
├── hello_serverpod_server/    # Serverpod 4.2.0 backend (29 tables, 12 migrations, 19 endpoints)
├── monitoring/                # Optional Prometheus & Grafana provisioning
├── docker-compose.yaml        # Reproducible local stack (isolated pgdata, test, monitoring)
├── INFRASTRUCTURE_RUNBOOK.md  # Cloud, Docker, backup, FCM, and release signing guide
└── SKILLBRIDGE_ARCHITECTURE.md
```

---

## Technologies Used

- **Frontend:** Flutter (Material 3, Dart `^3.12.2`), `google_sign_in` `7.2.0`, `serverpod_auth_core_flutter` `4.2.0`, `serverpod_flutter` `4.2.0`
- **Backend:** Serverpod `4.2.0`, `serverpod_auth_idp_server` `4.2.0`, `serverpod_cloud_storage` `4.2.0`, PostgreSQL 16/17 (TLS)
- **AI:** Google Gemini API (`gemini-2.5-flash`, strictly server-side)
- **Infrastructure:** Serverpod Cloud (`skillbridge-app`), Docker (multi-stage Alpine build), Prometheus & Grafana (optional profile)

---

## Serverpod Integration Highlights

- **ORM & Protocol:** `74` `.spy.yaml` models (`29` PostgreSQL tables, `28` relations, `28` indexed groups), `12` additive migrations, `14` transaction blocks.
- **Auth & Security:** `EmailIdpBaseEndpoint` + `GoogleIdpBaseEndpoint` with session-derived `authUserId` ownership on every private endpoint.
- **Background Automation:** `4` recurring `FutureCalls` with Serverpod 4.2.0 `ExponentialBackoffRetryPolicy`, guarded by `ENABLE_FUTURE_CALLS` for Starter compatibility.
- **Cloud Storage:** `ServerpodCloudProvider.private` & `.public` with `DatabaseCloudStorage` fallback locally.
- **Health & Metrics:** Built-in `/livez`, `/readyz`, `/startupz` plus Bearer-protected `/metrics`.
- **Testing:** `70` pure-Dart server unit tests + `9` Flutter unit tests + `9` Serverpod integration test suites (for Linux CI).

---

## Production API Endpoint

- **API:** `https://skillbridge-app.api.serverpod.space`
- **Insights:** `https://skillbridge-app.insights.serverpod.space`
- **Web:** `https://skillbridge-app.serverpod.space`

*(Deployed on Serverpod Cloud Starter — `ENABLE_FUTURE_CALLS=false`.)*

---

## Local Setup Instructions

### 1. Backend (`hello_serverpod_server`)

```powershell
cd hello_serverpod_server
Copy-Item config\passwords.example.yaml config\passwords.yaml
# Fill strong local secrets in config/passwords.yaml (gitignored — never commit!)
serverpod start
```

Local ports: API `http://localhost:8080`, Insights `http://localhost:8081`, Web/Metrics `http://localhost:8082`, embedded PostgreSQL `localhost:8090`.

### 2. Flutter App (`hello_serverpod_flutter`)

```powershell
cd hello_serverpod_flutter
flutter pub get
flutter run --dart-define=GOOGLE_SERVER_CLIENT_ID=<YOUR_PUBLIC_WEB_CLIENT_ID>.apps.googleusercontent.com
```

Production release build (strict HTTPS + release signing required):

```powershell
$env:REQUIRE_RELEASE_SIGNING="true"
flutter build appbundle --release `
  --dart-define=SERVER_URL=https://skillbridge-app.api.serverpod.space `
  --dart-define=GOOGLE_SERVER_CLIENT_ID=<YOUR_PUBLIC_WEB_CLIENT_ID>.apps.googleusercontent.com
```

### 3. Tests & Static Analysis

```powershell
# Server & Client
cd hello_serverpod_server
dart analyze
dart test test/unit
cd ..\hello_serverpod_client
dart analyze

# Flutter
cd ..\hello_serverpod_flutter
flutter analyze
flutter test
```

### 4. Local Docker Build

```powershell
Copy-Item .env.example .env   # Fill strong local values (gitignored)
docker build -f hello_serverpod_server/Dockerfile -t skillbridge-server:local .
```

See [INFRASTRUCTURE_RUNBOOK.md](INFRASTRUCTURE_RUNBOOK.md) for deployment, backups, and signing details.

---

## Screenshots

*Screenshots are not committed in this repository.*
