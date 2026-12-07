# Scale Evolution Roadmap: 0 Users to 1 Trillion Records / Events

> **Golden Rule:** Every 10x jump in load breaks a different bottleneck (CPU -> DB Connections -> Single DB IOPS -> Single DB Storage -> Network/Egress -> Cross-AZ Latency -> Control-Plane Blast Radius). Never jump to Tier 6 when you are at Tier 1.

---

## Tier 0: 0 → 1,000 Users (Validate Product, Zero Ops Overhead)
- **Architecture:** Single-process Modular Monolith + Managed Postgres/SQLite + Managed Object Storage (S3/R2) + CDN for static assets.
- **Data & Auth:** Single primary DB with strict foreign keys, unique constraints, and automated daily backups.
- **Why:** Fast iteration, ACID transactions across everything, $10–$50/mo cost.
- **What breaks next:** Long-running tasks blocking HTTP request threads; unindexed queries.

## Tier 1: 1,000 → 100,000 Users (Decouple Slow Work & Pool Connections)
- **Bottlenecks:** Connection exhaustion on DB; slow emails/webhooks/image processing blocking API workers.
- **Unlocks:**
  - Stateless app servers behind a Load Balancer (L7 ALB/Cloudflare) + Connection Pooler (PgBouncer / RDS Proxy).
  - Add a **Cache (Redis)** for hot sessions/configs/rate-limiting (`TTL + jitter`).
  - Add a **Background Job Queue** (BullMQ/SQS/Redis Streams) + **Transactional Outbox** for async tasks.
  - Composite DB indexes covering top 95% queries; structured logs + p95 latency alerts.

## Tier 2: 100,000 → 1,000,000 Users (Read Scaling & Edge Offload)
- **Bottlenecks:** Read traffic saturates primary DB CPU/IOPS; static/media egress climbs; cache stampedes during traffic spikes.
- **Unlocks:**
  - **Primary + Read Replicas:** Route analytics, feeds, and search reads to replicas; keep auth, payments, and read-after-write flows on primary.
  - **Edge CDN Caching:** Cache public/semi-static API responses (`stale-while-revalidate`) at edge PoPs.
  - **Singleflight / Request Coalescing:** Prevent thundering herd on cache misses.
  - **Dedicated Search / Analytics Engine:** Offload full-text search (OpenSearch/Typesense) and heavy OLAP queries (ClickHouse/BigQuery) from OLTP Postgres.

## Tier 3: 1M → 10M Users / 100M+ Rows (Partitioning, CQRS & Event Streaming)
- **Bottlenecks:** Single-table index bloat (>100GB tables slow down `VACUUM`/writes); write contention on hot rows; monolithic deployments slowing down multiple squads.
- **Unlocks:**
  - **Time/Range Partitioning:** Partition logs, transactions, and events by month/day for fast retention drops.
  - **CQRS (Command Query Responsibility Segregation):** Separate normalized write models from denormalized read views/materialized projections.
  - **Event Backbone (Kafka / Redpanda / Pulsar):** Partitioned durable log for decoupled consumers (billing, notifications, fraud, analytics).
  - **Hot/Cold Storage Tiering:** Move >90-day cold records from SSD OLTP to Parquet on S3/Iceberg.

## Tier 4: 10M → 100M Users / Billions of Rows (Horizontal Sharding & Multi-AZ)
- **Bottlenecks:** Single primary DB write IOPS hits hardware ceiling; single-region failures take down the entire platform; celebrity/hot-key skew.
- **Unlocks:**
  - **Horizontal Sharding:** Shard by high-cardinality `tenant_id` / `user_id` using consistent hashing or directory-based lookup (Vitess, Citus, CockroachDB, DynamoDB).
  - **Hot-Key Mitigation:** Split celebrity keys (`key#0..N` write sharding), local L1 in-memory caches (`500ms-2s` TTL) in front of Redis.
  - **Multi-AZ Active-Active Compute + Automated Failover:** Zero-downtime schema migrations (expand-and-contract pattern).
  - **Adaptive Load Shedding & Circuit Breakers:** Prioritize critical revenue/auth paths over non-critical feeds when downstream degrades.

## Tier 5: 100M → 1B+ DAU / Multi-Region Global Scale
- **Bottlenecks:** Speed-of-light cross-continent RTT (`150–300ms`); regional fiber cuts/cloud outages; global control-plane bugs wiping all regions simultaneously.
- **Unlocks:**
  - **Geo-Distributed Routing:** Anycast BGP + GeoDNS routing users to nearest regional stack.
  - **Multi-Region Data Strategy:**
    - *Home-Region Pinning:* EU users' primary data lives in `eu-central`, US in `us-east`, APAC in `ap-south` (meets GDPR/DPDP + low write latency).
    - *Active-Active CRDTs / Multi-Leader / Spanner-style Consensus:* Only for truly global shared state (global usernames, inventory locks, global routing tables).
  - **Cell-Based Architecture (AWS/Slack/Stripe Pattern):** Divide users into isolated self-contained **Cells** (e.g., 1M users per cell with its own compute, cache, and DB shards) behind a thin Cell Router, capping blast radius to `1 / N` of users.
  - **Shuffle Sharding:** Assign each tenant to a random subset of `k` workers out of `N`, making noisy-neighbor collisions astronomically rare.

## Tier 6: 1B → 1 Trillion+ Records, Messages & Telemetry (Hyperscale Planet-Scale)
*(Note: "1 Trillion" at big-tech companies refers to rows, telemetry events, graph edges, vectors, or messages per day/year—e.g. Google/Meta/Cloudflare/Kafka/ClickHouse/Cassandra scale.)*
- **Bottlenecks:** Metadata/coordinator nodes become bottlenecks; small random writes destroy disks; network serialization and GC pauses dominate CPU; tail latency (`p99.99`) compounds across fan-out (`1 - 0.99^100 = 63%` slow requests!).
- **Unlocks:**
  - **LSM-Tree Storage Engines (RocksDB/Cassandra/ScyllaDB/Pebble):** Sequential append-only MemTable + SSTable compaction for millions of writes/sec.
  - **Columnar Vectorized Storage (ClickHouse/BigQuery/Iceberg + Zstd/LZ4):** 10x–30x compression for trillion-row analytical scans via dictionary + delta + RLE encoding.
  - **Probabilistic Data Structures:** HyperLogLog (cardinality in KB), Bloom/Cuckoo Filters (skip disk reads), Count-Min Sketch (top-K heavy hitters), T-Digest (streaming percentiles).
  - **Hedged Requests & Tail-Latency Engineering:** Cancel slow replicas via hedged requests after p95, eliminate stop-the-world GC (Rust/C++/Go tuned arenas), zero-copy I/O (`sendfile`, `io_uring`, eBPF/XDP at edge).
  - **Hierarchical Control & Data Plane Separation:** Control plane pushes signed static snapshots/routing tables to data-plane edge nodes so the data plane survives even if the control plane goes offline for hours.
