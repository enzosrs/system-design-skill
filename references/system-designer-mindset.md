# How a World-Class System Designer Thinks (Staff+ Mindset)

Use these mental models when architecting, reviewing, or teaching system design.

## 1. The 7 Principles of Elite System Designers
1. **Simplicity is a Reliability Feature:** Every new moving part (service, queue, cache, cross-region link) adds operational toil, network hops, and failure modes. Justify every box on the diagram by the bottleneck it removes.
2. **Design Around Data Gravity & Access Patterns:** Compute is cheap and stateless; stateful data migration is hard. Define your primary entities, write rate, read queries, and consistency invariants before choosing databases.
3. **Separate Control Plane from Data Plane:** The path that serves live user traffic (Data Plane) must continue working from local/cached state even if admin dashboards, config services, or billing control planes go offline.
4. **Bounded Everything:** Unbounded queues OOM servers; unbounded retries cause thundering herds; unbounded DB queries lock tables; unbounded payloads crash parsers. Put hard limits on timeouts, concurrency, batch sizes, and payload bytes.
5. **Blast Radius > Prevention Alone:** Assume bugs and outages *will* reach production. Use cells, feature flags, bulkheads, circuit breakers, and progressive canary rollouts so failures affect 1% instead of 100%.
6. **Backward-Compatible Evolution:** Zero-downtime upgrades require N-1 compatibility (`Expand -> Dual-Write -> Backfill -> Cutover -> Contract`) for both DB schemas and API/event schemas.
7. **Economics & Efficiency Matter:** A design that scales technically but costs 10x gross margin is broken. Tier hot/warm/cold storage, compress payloads, cache aggressively at the edge, and batch small writes.

## 2. Trade-Off Cheat Sheet (Never Say "Best"—Say "Best For X")
| Dimension | Option A | Option B | When to Choose |
| :--- | :--- | :--- | :--- |
| **Architecture** | Modular Monolith | Microservices | Start Monolith; split only on independent scaling, security boundary, or multi-team deploy bottlenecks. |
| **Consistency** | Strong (ACID / Raft) | Eventual (AP / Async) | Strong for money, auth, quotas, inventory; Eventual for feeds, counters, analytics, notifications. |
| **Storage Engine** | B+Tree (Postgres) | LSM-Tree (RocksDB/Scylla) | B+Tree for complex relational queries & point updates; LSM for massive append/write throughput. |
| **Fan-Out** | Push (on write) | Pull (on read) | Push for normal users (<10K); Pull for celebrities; Hybrid for social feeds. |
| **Communication** | Sync (REST/gRPC) | Async (Queue/Kafka) | Sync when caller needs immediate decision; Async for side effects, smoothing spikes, and multi-consumer events. |
| **Scaling** | Vertical (bigger box) | Horizontal (sharding) | Vertical + caching/replicas first (cheaper, simpler); Horizontal sharding when single-node write IOPS/storage maxes out. |

## 3. Common System Design Anti-Patterns to Reject
- **Distributed Monolith:** 15 microservices sharing one database or synchronously chaining 8 RPCs per user request (worst latency + worst coupling).
- **Dual-Write Without Outbox:** Writing to Postgres then calling Kafka/Redis/Webhook outside a transaction—guaranteed partial failures and data drift.
- **Unbounded Retry Storms:** Retrying immediately without exponential backoff + jitter + retry budgets amplifies a 10% blip into a 100% outage.
- **Premature Sharding / Multi-Region:** Adopting multi-leader geo-replication at 1,000 DAU creates conflict-resolution bugs for zero user benefit.
- **Security/Quota Only in Client or Cache:** Storing authoritative permissions, prices, or quotas in `localStorage` or unverified caches instead of atomic server state.
