# System Designer Pro — 0 to Hyperscale (1T+ Records) AI Agent Skill

[![Agent Skill](https://img.shields.io/badge/Agent_Skill-SKILL.md-2563EB?style=for-the-badge&logo=github&logoColor=white)](#table-of-contents)
[![Compatibility](https://img.shields.io/badge/Works_With-Antigravity_%7C_Claude_%7C_Codex_%7C_Cursor-0F172A?style=for-the-badge)](#supported-ai-agents)
[![Scale Range](https://img.shields.io/badge/Scale_Tier-0_to_1B%2B_DAU_%2F_1T_Rows-EA580C?style=for-the-badge)](#scale-evolution-tiers)
[![Setup](https://img.shields.io/badge/Dependencies-Zero_Setup_Required-10B981?style=for-the-badge)](#setup-and-prerequisites)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)
[![Telegram Community](https://img.shields.io/badge/Telegram-devcommunityx-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/devcommunityx)

> **Staff-Level Distributed Systems & Production Architecture Skill for AI Coding Agents.**  
> Transform Claude Code, Antigravity, Cursor, and Codex into a Principal System Architect capable of capacity math, 0-to-1T scaling roadmaps, sharding, cell isolation, Cloudflare Edge/Durable Objects, and high-scale AI/RAG blueprints—with zero over-engineering.

---

## 1-Click Install (`npx`)

> **Zero setup required** — works immediately across Antigravity, Claude Code, Codex, Cursor & OpenCode.

```bash
# 1-Click Global Install (All Detected AI Agents)
npx -y skills add enzosrs/system-design-skill -g -y

# Or install into the current project workspace only
npx -y skills add enzosrs/system-design-skill -y
```

---

## Table of Contents

- [1-Click Install (`npx`)](#1-click-install-npx)
- [Why Use System Designer Pro?](#why-use-system-designer-pro)
- [How It Works](#how-it-works)
- [What Can This Skill Do?](#what-can-this-skill-do)
- [Supported AI Agents](#supported-ai-agents)
- [Core Capabilities & Key Features](#core-capabilities-and-key-features)
- [Quick Start & Installation (`add-skill`)](#quick-start-and-installation-add-skill)
- [Setup & Prerequisites](#setup-and-prerequisites)
- [Scale Evolution Tiers (0 to 1 Trillion)](#scale-evolution-tiers-0-to-1-trillion)
- [Usage Guide & Prompt Cookbook](#usage-guide-and-prompt-cookbook)
- [Frequently Asked Questions (FAQ)](#frequently-asked-questions-faq)
- [Repository Structure](#repository-structure)
- [Contributing, Community & License](#contributing-community-and-license)

---

## Why Use System Designer Pro?

Default AI assistants often jump straight to recommending Kafka, 15 microservices, and multi-region Kubernetes for a 500-user app—or conversely give toy single-server answers that collapse at 50K users.

| Dimension | Default AI Agent Answer | With `system-designer-pro` |
| :--- | :--- | :--- |
| **Starting Approach** | Generic buzzword boxes without numbers | **Constraints, DAU/QPS, SLOs & Cost Math First** |
| **Small-to-Mid Scale (0–100K)** | Over-engineered microservices prematurely | **Clean Modular Monolith + Pooler + Redis + Queue** |
| **Database Scaling** | Hand-wavy "just scale Postgres" | **Composite Indexes -> Replicas -> CQRS -> Tenant Sharding** |
| **Modern Edge & AI** | Ignores edge actors and LLM cost bombs | **Cloudflare Workers / Durable Objects + LLM Gateway / RAG** |
| **Failure Handling** | Happy-path diagrams only | **Timeouts, Jittered Retries, Circuit Breakers & Cells** |
| **Output Flexibility** | One-size-fits-all wall of text | **Concise Trade-Off Answer OR Full 5-Part Blueprint** |

---

## How It Works

```text
1. Prompt Agent with a New System, Bottleneck, or Architecture Question
      │
      ▼
2. Skill Quantifies Constraints First (DAU, Peak QPS, Read/Write Ratio, Latency SLO, Budget)
      │
      ▼
3. Selects Exact Scale Tier (Tier 0 Validation -> Tier 1 Production -> ... -> Tier 6 Planet-Scale)
      │
      ▼
4. Applies A–Z Distributed Primitives (CAP/PACELC, Quorums, Sagas, Outbox, H3, Cells, RAG)
      │
      ▼
5. Delivers Mermaid Diagrams, Storage & Sharding Keys, Failure Table, and Phased ADRs
```

### How It Activates & Operates Inside Your Agent
1. **Trigger Detection:** Mention scaling, architecture, database sharding, caching, queues, Edge Workers, or AI/RAG (`"design a system for 100K users"`, `"how do I shard orders?"`) and the agent loads `SKILL.md` automatically.
2. **Dynamic Reference Loading:** Based on your exact problem, it pulls only the relevant deep-dive playbook (`scale-roadmap-0-to-1t.md`, `distributed-fundamentals-a-to-z.md`, `big-tech-case-blueprints.md`, etc.) instead of generic guesswork.
3. **Scope-Matched Output:** Short architectural questions get a concise trade-off table & recommendation; full system prompts generate end-to-end math, diagrams, schemas, failure mitigations, and ADRs.

---

## What Can This Skill Do?

| Real Task You Give It | What This Skill Actually Produces |
| :--- | :--- |
| **Scale Roadmap (`0 -> 1T`)** | Exact bottlenecks & architecture stack for `0-1K`, `1K-100K`, `100K-1M`, `10M-100M`, `1B+ DAU`, and `1T+ events`—without premature microservices. |
| **Back-of-the-Envelope Math** | DAU/MAU to Average & Peak QPS, read/write split, 1–5 year DB storage growth, RAM cache size, and monthly cloud cost estimates. |
| **Visual Diagrams & Data Flows** | Clean Mermaid `flowchart` / `sequenceDiagram` blueprints or interactive HTML architecture explorers showing every hop cleanly. |
| **Database & Consistency Design** | Postgres/MySQL indexing, PgBouncer pooling, composite sharding keys (`tenant_id`), double-entry financial ledgers, Sagas, and Transactional Outbox. |
| **Modern AI / RAG & Edge Compute** | LLM Gateway rate limits, semantic prompt cache, ACL-safe hybrid vector retrieval, Temporal/durable agents, and Cloudflare Workers + Durable Objects. |
| **Failure & Blast-Radius Defense** | Bounded timeouts, jittered backoff retries, circuit breakers, load shedding, DLQs, and multi-region Cell-based isolation plans. |

---

## Supported AI Agents

Compatible with every agent following the open `SKILL.md` standard:

- **Antigravity (Google Antigravity IDE / CLI)**
- **Claude Code (`~/.claude/skills`)**
- **OpenAI Codex CLI (`~/.codex/skills`)**
- **Cursor IDE (`~/.cursor/skills`)**
- **Windsurf / OpenCode / GitHub Copilot CLI**

---

## Core Capabilities & Key Features

- **Scope-Matched Deliverables:** Crisp comparison matrix for targeted questions (*"Kafka vs. BullMQ?"*), or full 5-part production blueprints for end-to-end designs.
- **Zero-to-Hyperscale Capacity Math:** Back-of-the-envelope calculations for QPS, burst multipliers, storage growth, RAM working sets, and $/million-request unit economics.
- **A–Z Distributed Systems Mastery:** CAP/PACELC, Raft/Paxos, Lamport/Vector/TrueTime clocks, Consistent Hashing, Quorum tuning (`W + R > N`), LSM-Tree vs. B+Tree, 2PC vs. Saga + Transactional Outbox, Backpressure, Load Shedding, Shuffle Sharding.
- **Big-Tech Case Blueprints:**
  - Social Feed Hybrid Fan-Out (Push + Pull)
  - 100M+ Concurrent Chat & Presence (Gateway Tier + ScyllaDB LSM + Snowflake IDs)
  - Idempotent Double-Entry Financial Ledgers (Stripe/Razorpay architecture)
  - Geo-Spatial H3 Matching (Uber/DoorDash scale)
  - Global Adaptive Bitrate Video & CDN Offload (Netflix/YouTube)
  - Cell-Based Blast-Radius Isolation (AWS/Slack/Stripe)
  - High-Scale AI / LLM Gateway, Semantic Cache, Hybrid Vector RAG & Durable Agent Workflows
  - Global Edge Stateful Architecture (Cloudflare Workers, Durable Objects, D1/R2)

---

## Quick Start & Installation (`add-skill`)

### Option 1: Install via Skills CLI (Recommended)

```bash
# Add skill to your current project
npx skills add enzosrs/system-design-skill

# Or install globally across all projects and agents
npx skills add enzosrs/system-design-skill --global
```

### Option 2: Manual Git Clone

| Agent / Environment | Installation Path |
| :--- | :--- |
| **Antigravity / Universal (`.agents`)** | `~/.agents/skills/system-designer-pro` (`%USERPROFILE%\.agents\skills\system-designer-pro`) |
| **Claude Code** | `~/.claude/skills/system-designer-pro` |
| **Cursor** | `~/.cursor/skills/system-designer-pro` |
| **OpenAI Codex** | `~/.codex/skills/system-designer-pro` |

```bash
git clone https://github.com/enzosrs/system-design-skill.git ~/.agents/skills/system-designer-pro
```

### Option 3: One-Command Windows Installer (`setup.ps1`)

Clone anywhere and run `setup.ps1` to copy the skill into Antigravity (`~/.agents/skills`) and any detected AI client (`~/.claude`, `~/.cursor`, `~/.codex`):

```powershell
git clone https://github.com/enzosrs/system-design-skill.git
cd system-design-skill
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

---

## Setup & Prerequisites

- **External CLIs / MCP Servers Needed:** **None.** Works 100% out of the box immediately after installing.
- **No REA installation required** for this skill.
- **Optional:** Enable Mermaid preview in your editor or IDE to render generated `flowchart` / `sequenceDiagram` blueprints visually.

---

## Scale Evolution Tiers (0 to 1 Trillion)

| Tier | User / Data Volume | Core Architecture Unlocked | Primary Bottleneck Solved |
| :--- | :--- | :--- | :--- |
| **Tier 0** | `0 – 1K Users` | Modular Monolith + Single Postgres + R2/S3 + CDN | Fast shipping + ACID correctness |
| **Tier 1** | `1K – 100K Users` | L7 LB + 2-4x Stateless Servers + PgBouncer + Redis + Job Queue | DB connection exhaustion & slow sync tasks |
| **Tier 2** | `100K – 1M Users` | Read Replicas + Edge SWR Caching + Singleflight + Search/OLAP | Primary DB read CPU & cache stampedes |
| **Tier 3** | `1M – 10M Users` | Time Partitioning + CQRS + Kafka/Redpanda + Cold Iceberg Tier | Table index bloat & multi-squad coupling |
| **Tier 4** | `10M – 100M Users` | Tenant Horizontal Sharding + Hot-Key Splitting + Load Shedding | Single primary write IOPS ceiling |
| **Tier 5** | `100M – 1B+ DAU` | Geo-Routing + Home-Region Pinning + Cell Architecture | Speed-of-light RTT & control-plane blast radius |
| **Tier 6** | `1B – 1T+ Events` | LSM Engines + Columnar Zstd + Bloom/HLL + Hedged Requests | Tail latency (`p99.99`) & disk I/O limits |

---

## Usage Guide & Prompt Cookbook

Copy-paste these prompts once the skill is installed:

```text
1. End-to-End Architecture (1 to 100K Users):
"Use system-designer-pro to design a SaaS web app from 1 to 100K users with capacity math, exact stack, Mermaid diagram, and what NOT to over-engineer."

2. High-Integrity Wallet & Payments:
"Design a zero-double-spend wallet ledger handling 5M daily payouts using double-entry accounting, idempotency keys, and outbox reconciliation."

3. AI / RAG Production Pipeline:
"Architect a multi-tenant AI chat + RAG backend supporting 50K RPM with semantic caching, token rate limits, ACL vector search, and durable agent workflows."

4. Targeted Architectural Trade-Off:
"Compare Cloudflare Durable Objects + D1 vs. AWS ECS + RDS Postgres + Redis for a real-time collaborative whiteboard."
```

---

## Frequently Asked Questions (FAQ)

#### Q1: Do I need to install Docker, Kafka, or any CLI tool to use this skill?
**No.** This is a pure architecture & engineering knowledge skill. Install it via `npx skills add` and use it immediately.

#### Q2: Will this skill suggest microservices for small MVPs?
**No.** Rule 1 explicitly forbids premature microservices—at 0–100K users it guides you toward a modular monolith with clean seams so you keep velocity high and cloud bills low.

#### Q3: Does it cover Edge / Serverless architectures alongside traditional AWS/GCP?
**Yes.** It includes full blueprints for Cloudflare Workers, Durable Objects, Queues, D1, R2, and global Anycast edge routing alongside AWS/GCP Kubernetes, Vitess, ScyllaDB, and Kafka.

---

## Repository Structure

```text
system-designer-pro/
├── SKILL.md                                     # Core rules, execution loop & deliverable modes
├── README.md                                    # Installation, setup, cookbook & documentation
├── LICENSE                                      # MIT License
├── .gitignore
├── scripts/
│   └── setup.ps1                                # One-command skill installer for all AI clients
└── references/
    ├── architecture-patterns.md                 # Monolith seams, CQRS, Sagas, Outbox, Event Buses
    ├── big-tech-case-blueprints.md              # Feed, Chat, Ledger, H3, Video, Cells, AI/RAG, Edge DO
    ├── distributed-fundamentals-a-to-z.md       # CAP, Consensus, Clocks, Hashing, LSM/B+Tree, Quorums
    ├── scale-and-reliability.md                 # Timeouts, retries, circuit breakers, load shedding, SLOs
    ├── scale-roadmap-0-to-1t.md                 # Complete Tier 0 through Tier 6 scaling roadmap
    └── system-designer-mindset.md               # Staff+ heuristics, checklists & anti-patterns
```

---

## Contributing, Community & License

- **Contribute:** Pull requests with real-world postmortems, new cloud/edge blueprints, or capacity math improvements are welcome!
- **Developer Community:** Join fellow builders & AI engineers on Telegram: [t.me/devcommunityx](https://t.me/devcommunityx)
- **Author:** [enzosrs](https://github.com/enzosrs)
- **License:** [MIT License](LICENSE) — free for personal and commercial use.

### Star the Repository
If **System Designer Pro** improved your architecture reviews or project scaling, please **Star this repository** on GitHub!
