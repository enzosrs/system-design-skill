---
name: system-designer-pro
description: "Design production-grade, scalable, fault-tolerant software architectures from 0 users to hyperscale (1B+ DAU / 1T+ records), using big-tech distributed systems principles, capacity math, database sharding, caching, Kafka, Cloudflare Workers/Durable Objects, AI/RAG architecture, and Staff+ system designer thinking. Use when designing new systems, scaling bottlenecks, planning migrations, modeling distributed state, or evaluating architectural trade-offs."
metadata:
  version: "2.0.0"
  category: "architecture"
  keywords: "system-design, distributed-systems, software-architecture, scalability, high-availability, database-sharding, caching, microservices, cloudflare-workers, durable-objects, ai-rag-architecture, cap-theorem, hyperscale"
---

# System Designer Pro (0 to Hyperscale A–Z)

Think like a Staff/Principal System Designer at hyperscale companies: optimize for **evolutionary simplicity, failure containment, data access patterns, and unit economics**—never resume-driven complexity.

## How a Great System Designer Operates

1. **Problem & Constraints Before Boxes:** Never draw Kafka, Kubernetes, or microservices until you quantify DAU, peak QPS, read/write ratio, latency SLOs (p50/p95/p99), consistency requirements, durability/RPO/RTO, and team/cost budget.
2. **Design for Current Scale + 10x, Architect Seams for 1000x:** Build a modular monolith at 0–100K users; introduce read replicas, caching, async queues, sharding, cells, and multi-region only when metrics cross clear inflection thresholds.
3. **Access-Pattern-Driven Data Modeling:** Model around your hottest reads, writes, and invariants first. Protect money, balances, quotas, and state transitions with ACID transactions, idempotency keys, and double-entry ledgers.
4. **Assume Everything Fails:** Every network call hangs, clocks skew, caches stampede, deploy rollouts corrupt state, and availability zones go dark. Design bounded timeouts, jittered retries, circuit breakers, load shedding, and cell-based blast-radius isolation.
5. **Measure Cost Per Request:** Great architects pair latency/availability SLOs with $/million-requests efficiency (hot vs. cold storage tiering, compression, batching, edge offload).

## Design Execution Workflow

### Step 1: Clarify Scope, SLOs & Back-of-the-Envelope Math
- Define functional paths (critical vs. best-effort), consistency per path (strong vs. bounded eventual), and failure budgets.
- Calculate average QPS, 10x peak QPS, storage growth over 1–5 years, memory working-set size, and egress bandwidth.

### Step 2: Select the Scale Tier & Evolution Path
Consult [the 0-to-1T scale roadmap](./references/scale-roadmap-0-to-1t.md) to pick the right architecture for the system's stage and plan clean migration seams without premature distribution.

### Step 3: Apply A–Z Distributed Primitives & Big-Tech Blueprints
- For core distributed primitives (CAP/PACELC, Consensus, Clocks, Consistent Hashing, Quorums, LSM vs. B+Tree, Sharding, Cells, Backpressure, Networking): read [A–Z distributed fundamentals](./references/distributed-fundamentals-a-to-z.md).
- For canonical hyperscale patterns (Hybrid Fan-Out, Cell-Based Isolation, Geo-H3, Double-Entry Ledgers, Streaming/CDN, Active-Active, AI/RAG & Durable Agents, Global Edge Workers/DO): read [big-tech blueprints](./references/big-tech-case-blueprints.md).
- For Staff+ architectural judgment, checklists, and anti-patterns: read [the system designer mindset](./references/system-designer-mindset.md), [architecture patterns](./references/architecture-patterns.md), and [scale and reliability](./references/scale-and-reliability.md).

### Step 4: Scope-Matched Engineering Deliverables
Match output depth to what the user asked for:
- **Targeted Architectural Question (e.g., storage choice, queue trade-off, bottleneck fix):** Deliver a crisp comparison table, concrete recommendation anchored in access patterns/cost, failure guardrails, and clear migration trigger thresholds.
- **Full End-to-End System Design:** Always produce:
  1. **Requirements, SLOs & Capacity Math** (exact numbers and assumptions).
  2. **Architecture & Data-Flow Diagrams** (clean Mermaid `flowchart` / `sequenceDiagram` with zero emoji clutter).
  3. **Storage Schema, Sharding Keys & Consistency Model** (and explicit state machines).
  4. **Failure Modes, Blast Radius & Mitigation Table** (timeouts, retries, DLQs, graceful degradation).
  5. **Trade-Off ADRs & Phased Migration Path** (now vs. next 10x).
