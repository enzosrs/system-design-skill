# Scale, Caching & Reliability Reference

## 1. Back-of-the-Envelope Estimation Template
- **Peak QPS:** `(Daily Active Users * Actions/User/Day) / 86,400 * PeakMultiplier (3x-10x)`
- **Storage (1 Year):** `Records/Day * AvgRecordBytes * 365 * ReplicationAndIndexOverhead (~2x-3x)`
- **Bandwidth:** `Peak QPS * AvgPayloadBytes`

## 2. Caching & Stampede Prevention
- **Cache-Aside (Read-Through):** Check cache -> on miss, acquire per-key singleflight/mutex -> read DB -> populate cache with jittered TTL (`baseTTL + random(0, 15%)`) to prevent synchronized expiry spikes.
- **Write Invalidation:** Prefer short TTLs + explicit key deletion after DB commit (never update cache before DB commit).
- **Never cache auth/entitlement negatives blindly:** Keep auth/session checks authoritative or use short-lived revocation-checked tokens.

## 3. Database Scaling Path
1. **Indexing & Query Hygiene:** Composite indexes matching `WHERE` + `ORDER BY`, covering indexes for hot reads, zero `SELECT *` on wide rows.
2. **Read Replicas:** Route read-heavy analytics/feeds to replicas; keep read-after-write critical paths (auth, checkout, quota) on primary.
3. **Partitioning / Sharding:** Partition append-only logs/events by time (`created_at`); shard multi-tenant data by `tenant_id` only after vertical scaling and indexing are exhausted.

## 4. Resilience & Graceful Degradation
- **Circuit Breaker:** Trip open when upstream error rate/latency exceeds threshold; serve cached fallback or clean `503` instead of piling up blocked sockets.
- **Backpressure:** Bound queue depths and worker concurrency; shed non-critical load (`429`) before memory or DB connections saturate.
- **Observability:** Emit structured JSON logs with `request_id` / `trace_id`, RED metrics (Rate, Errors, Duration) per route, and DB/queue saturation alerts.
