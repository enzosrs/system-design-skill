# Big-Tech Hyperscale Case Blueprints

Canonical architectural patterns proven at Google, Meta, Amazon, Netflix, Uber, Stripe, and Discord.

## 1. Social Feed & Celebrity Fan-Out (X/Twitter, Instagram, Meta)
- **Problem:** A user with 50M followers posts once; fan-out-on-write creates 50M timeline writes (thundering herd). Fan-out-on-read for normal users requires expensive multi-shard joins.
- **Hybrid Fan-Out Solution:**
  - **Normal users (<10K followers):** **Push (Fan-out-on-write)** post IDs asynchronously into followers' precomputed Redis/timeline caches.
  - **Celebrities (>10K followers):** **Pull (Fan-out-on-read)** — write once to the celebrity's author-posts cache; at read time, merge the user's precomputed inbox with the top N followed celebrities' recent posts using a k-way merge.

## 2. Chat & Real-Time Presence at 100M+ Concurrent Connections (Discord, WhatsApp, Slack)
- **Problem:** Stateful WebSockets + hot channels + message ordering + unread sync.
- **Blueprint:**
  - **Gateway Tier:** Stateful WebSocket edge servers holding TLS/connections, grouped by consistent hash of `user_id`/`guild_id`.
  - **Pub/Sub Fan-Out:** Internal lightweight event bus routing messages only to gateway servers hosting online subscribers.
  - **Storage (ScyllaDB / Cassandra LSM):** Partition key `(channel_id, time_bucket)` + clustering key `message_id` (Snowflake ID = `timestamp + worker_id + sequence`) for deterministic chronological ordering without locking.
  - **Presence:** Ephemeral heartbeats in Redis/in-memory ring with TTL; batch presence diffs rather than broadcasting every status change globally.

## 3. Global Financial Ledger & Payment Reliability (Stripe, Razorpay, Adyen)
- **Problem:** Zero lost money, zero double charges, zero race conditions across retries/webhooks.
- **Blueprint:**
  - **Double-Entry Accounting Ledger:** Every movement of money writes balanced immutable debit + credit journal entries (`SUM(debits) == SUM(credits)`), never just mutating a single `balance` column.
  - **Idempotency Layer:** Client generates `Idempotency-Key` (UUIDv4); server stores `{ key, request_hash, state, cached_response }` atomically before calling payment processors.
  - **Asynchronous Webhook Reconciliation:** Verify HMAC signature + timestamp → atomic `credited: false -> true` update → nightly ledger vs. gateway settlement reconciliation job to catch dropped webhooks.

## 4. Geo-Spatial Matching at Scale (Uber, DoorDash)
- **Problem:** Millions of moving drivers sending GPS every 3–5 seconds; riders querying nearest available drivers.
- **Blueprint:**
  - **Hexagonal Spatial Index (H3):** Map `(lat, lng)` to fixed H3 cell IDs; query `kRing(originCell, 1..2)` for uniform neighbor search.
  - **Ephemeral In-Memory Spatial Store:** Driver locations are high-churn ephemeral state kept in sharded RAM/RedisGeo with 15s TTL (not heavy disk SQL); only trip state transitions hit durable ACID storage.

## 5. Planet-Scale Video Streaming & Edge Caching (Netflix, YouTube)
- **Problem:** Petabits/sec of egress bandwidth; device heterogeneity.
- **Blueprint:**
  - **Chunked Adaptive Bitrate (HLS/DASH):** Transcode uploads via DAG workers into 2–4s segments across multiple codecs/resolutions (`AV1`, `H.265`, `H.264`).
  - **Control Plane vs. Open-Connect CDN:** Control plane (AWS/cloud) handles auth, recommendations, playback manifest URLs; Open-Connect appliances inside ISP networks serve 95%+ of actual video bytes locally.

## 6. Cell-Based Blast-Radius Isolation (AWS, Slack, Shopify)
- **Problem:** A single bad config, noisy tenant, or poison-pill query taking down 100% of users.
- **Blueprint:**
  - Partition the global fleet into `N` independent **Cells** (each cell owns its own stateless workers, cache, queue, and DB shard).
  - Thin stateless **Cell Router** at the edge hashes `tenant_id`/`org_id` → `cell_id`.
  - Deployments roll out **Cell-by-Cell (Canary Cell -> 1% -> 10% -> 100%)** with automatic rollback on SLO burn.

## 7. High-Scale AI / LLM, RAG & Durable Agent Systems
- **Problem:** High GPU inference latency, token cost explosion, multi-step tool retries, and stale/hallucinated context.
- **Blueprint:**
  - **LLM Gateway & Resiliency:** Centralize auth, per-tenant token/dollar budgets (token bucket + sliding quotas), prompt-size caps, circuit-broken multi-provider fallback, and structured output validation.
  - **Semantic + Exact Response Cache:** Hash normalized prompts (L1 exact) and high-threshold embeddings (L2 semantic) before hitting GPUs.
  - **Streaming & Queueing:** Stream tokens via SSE/WebSockets with `AbortController` disconnect propagation; isolate batch embedding jobs from real-time inference queues; use continuous batching + KV-cache prefix sharing (vLLM/SGLang).
  - **Hybrid Retrieval:** Combine BM25 lexical search + dense vector HNSW/IVF-PQ index + cross-encoder reranking with strict tenant metadata ACL filtering *inside* the retrieval query (never post-filter!).
  - **Durable Agent Execution:** Run long-running multi-step workflows on durable execution engines (Temporal / Cloudflare Workflows) with deterministic checkpoints and idempotent tool-call keys so crashes never replay paid side effects.

## 8. Global Edge Compute & Stateful Edge Coordination (Cloudflare Workers / Edge-First)
- **Problem:** Serving users globally with `<50ms` TTFB while still needing strong consistency for collaborative docs, rate limiters, locks, or chat rooms without round-tripping to one distant central region.
- **Blueprint:**
  - **Stateless Edge Routing + Read Caching:** Run auth verification, A/B flags, geo-routing, and CDN/KV cached reads at 300+ edge PoPs closest to users.
  - **Single-Writer Stateful Coordination (Durable Objects):** Route each logical room/tenant/document (`idFromName`) to a single strongly consistent stateful actor with embedded SQLite storage and WebSocket hibernation—avoiding distributed locks across regions.
  - **Tiered Edge Storage:** Store hot small configs in edge KV, regional/global relational data in read-replicated D1 / Postgres with Hyperdrive connection pooling, and zero-egress media/blobs/Iceberg analytics in object storage (R2/S3).
