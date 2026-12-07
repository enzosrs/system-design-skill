# Architecture Patterns Reference

## 1. Monolith vs. Microservices Decision Gate
Choose a **Modular Monolith** by default when:
- A single team owns the domain, latency between modules matters, or strong ACID transactions span entities.
- Enforce module boundaries via folder/package interfaces and separate schemas before considering network splits.

Split into **Independent Services / Workers** only when:
- Workloads have starkly different resource profiles (e.g., CPU/GPU workers vs. low-latency web APIs).
- Compliance or blast-radius isolation requires separate runtime credentials/VPCs.
- Independent deploy velocity across multiple teams is blocked by a shared release train.

## 2. Transactional Outbox Pattern (Reliable Events & Webhooks)
Never publish to a message broker or external webhook inside a request without pairing it with DB state:
1. Inside one ACID DB transaction, write the business state change AND insert an event row into `outbox_events` (`status = 'PENDING'`).
2. A background relay polls/streams `outbox_events` and dispatches with an `event_id` idempotency key.
3. Consumers record processed `event_id`s in `processed_events` inside their own transaction to guarantee at-least-once delivery with idempotent effect.

## 3. Payment, Quota & Entitlement State Machines
- Always separate **Intent/Order** (`CREATED -> PENDING -> VERIFIED -> CREDITED | FAILED | EXPIRED`) from **Entitlement Ledger** (immutable append-only credits/debits + materialized balance).
- Never accept prices, discounts, durations, or privilege flags from the client; resolve `plan_id -> { amount, currency, quota }` exclusively on the server.
- Protect every balance/quota consumption with a single atomic conditional update (`remaining >= cost`) and a unique per-operation idempotency key.

## 4. API Design Standards
- **Pagination:** Use keyset/cursor pagination `(created_at, id)` for large or live-updating feeds; avoid deep `OFFSET`.
- **Rate Limiting:** Combine token-bucket limits per IP, per authenticated `user_id`, and per expensive operation.
- **Timeouts Everywhere:** Set explicit connect, read, and total request budgets on every upstream HTTP/DB/cache call so slow dependencies fail fast rather than exhausting worker pools.
