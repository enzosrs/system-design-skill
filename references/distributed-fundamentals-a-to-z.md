# A–Z Distributed Systems & Hyperscale Concepts

A complete reference of core primitives used across Google, Meta, Amazon, Netflix, Uber, Stripe, and Cloudflare.

## A–C: Availability, Clocks, Consensus & Consistency
- **CAP Theorem:** Under a Network Partition (`P`), a distributed store must choose between Linearizable Consistency (`C`) and 100% Availability (`A`).
- **PACELC Theorem:** Even when there is NO partition (`E`), systems trade off Latency (`L`) vs. Consistency (`C`) (e.g., Dynamo/Cassandra: `PA/EL`; Spanner/CockroachDB: `PC/EC`).
- **Consistency Spectrum (Strongest → Weakest):** Linearizability → Sequential → Causal → Read-Your-Own-Writes → Monotonic Reads → Eventual.
- **Consensus Protocols:**
  - **Raft / Multi-Paxos / ZAB:** Leader-based log replication requiring `(N/2)+1` majority quorum; tolerates `f` failures with `2f+1` nodes (e.g. `etcd`, Consul, CockroachDB, TiKV).
  - **Split-Brain & Fencing Tokens:** Old zombie leaders pausing on GC can corrupt storage; issue monotonically increasing **fencing tokens** checked by the storage layer on every write.
- **Time & Clocks:**
  - **NTP Drift:** Wall clocks (`Date.now()`) jump backward/forward—never use wall-clock timestamps alone to order distributed writes.
  - **Lamport / Vector Clocks:** Logical causality ordering (`A -> B`).
  - **HLC (Hybrid Logical Clocks) & TrueTime:** Combine physical clock + logical counter (CockroachDB/Yugabyte) or GPS+atomic-clock bounded uncertainty windows `[earliest, latest]` (Google Spanner) for external consistency.
- **Consistent Hashing & Virtual Nodes:** Maps keys and nodes onto a `0..2^32-1` ring so adding/removing a node moves only `K/N` keys. **Virtual nodes (vnodes)** prevent uneven load distribution; **Bounded-Load Consistent Hashing** caps max load per node at `(1 + ε) * avg`.

## D–H: Data Structures, Storage Engines & Hashing
- **B+Tree vs. LSM-Tree:**
  - *B+Tree (Postgres, MySQL InnoDB):* Optimized for point/range reads and in-place page updates; random write amplification under heavy ingestion.
  - *LSM-Tree (RocksDB, Cassandra, ScyllaDB, Pebble):* Buffers writes in memory (`MemTable` + WAL), flushes immutable sorted `SSTables`, compacts in background; extreme write throughput.
- **Bloom Filters & Cuckoo Filters:** Probabilistic set membership in RAM (`~10 bits/key` for 1% false positive) to avoid wasted disk seeks on non-existent keys.
- **HyperLogLog (HLL):** Estimates unique counts (`COUNT(DISTINCT)`) of billions of items in ~1.5–12 KB with <1% error.
- **Count-Min Sketch:** Estimates frequencies / top-K trending items in sub-linear memory.
- **Merkle Trees (Anti-Entropy):** Hash trees used by Dynamo/Cassandra/Git/S3 to detect exact key-range divergences between replicas in `O(log N)` comparisons.
- **Geospatial Indexing:** **Geohash** (base32 Z-order curve), **Quadtree** (adaptive density split), **Google S2 / Uber H3** (hierarchical spherical/hexagonal cells with uniform neighbor distance).

## I–P: Isolation, Messaging, Networking & Partitioning
- **Database Isolation Levels (ANSI + MVCC):**
  - Read Uncommitted → Read Committed → Repeatable Read (Snapshot Isolation, prevents dirty/non-repeatable reads via MVCC) → Serializable / SSI (prevents write skew).
- **Distributed Transactions:**
  - **2PC (Two-Phase Commit):** Blocking coordinator protocol (`Prepare` -> `Commit`); avoid across external APIs or microservices.
  - **Saga Pattern:** Sequence of local ACID transactions paired with compensating actions (`ReserveInventory -> ChargeCard -> CancelReservation` on failure), orchestrated or choreographed.
- **Quorum Math (`R + W > N`):** With `N` replicas, write quorum `W`, read quorum `R`: overlapping quorums guarantee reading at least one latest replica (pair with Read Repair + Hinted Handoff for sloppy quorums).
- **Network & Edge Acceleration:**
  - **Anycast BGP + GeoDNS:** Routes user IP to closest healthy PoP.
  - **HTTP/2 & HTTP/3 (QUIC):** Eliminates TCP head-of-line blocking, 0-RTT/1-RTT TLS resumption, connection migration on mobile networks.
  - **Zero-Copy & Kernel Bypass:** `epoll`, `io_uring`, `sendfile()`, and eBPF/XDP drop DDoS packets at NIC driver before user-space allocation.
- **Partitioning Strategies:** Range sharding (great for range scans, risks hot-tail on timestamps) vs. Hash sharding (uniform distribution, scatters range scans) vs. Directory/Lookup sharding (flexible rebalancing, lookup service becomes hot dependency).

## Q–Z: Queues, Rate Limiting, Reliability & Zero-Trust
- **Queue Semantics:** At-Most-Once (fire-and-forget) vs. At-Least-Once (requires **idempotent consumers**) vs. Effectively-Once (idempotent sink + transactional offset).
- **Rate Limiting Algorithms:**
  - *Token Bucket* (allows controlled bursts), *Leaky Bucket* (smooths output rate), *Fixed Window* (2x boundary spike flaw), *Sliding Window Log / Counter* (accurate without boundary spikes).
- **Little's Law (`L = λ * W`):** Concurrency in flight (`L`) equals arrival rate (`λ`) × average processing time (`W`). When downstream latency (`W`) spikes 10x, concurrency spikes 10x and exhausts thread/connection pools unless timeouts and load shedding bound `L`.
- **Adaptive Concurrency / AIMD:** Dynamically adjust concurrency limits (Additive Increase, Multiplicative Decrease) based on RTT/error gradients (Netflix `concurrency-limits`).
- **Backpressure & Load Shedding:** Return `429`/`503` early at the edge using priority tiers (shed analytics/recommendations before auth/checkout).
- **Zero-Downtime Migrations (Expand-and-Contract):** Add new column/dual-write → backfill historical rows → switch reads → stop old writes → drop old column.
