# Story Bank — Master STAR+R Stories

This file accumulates your best interview stories over time. Each evaluation (Block F) adds new stories here. Instead of memorizing 100 answers, maintain 5-10 deep stories that you can bend to answer almost any behavioral question.

## How it works

1. Every time `/career-ops oferta` generates Block F (Interview Plan), new STAR+R stories get appended here
2. Before your next interview, review this file — your stories are already organized by theme
3. The "Big Three" questions can be answered with stories from this bank:
   - "Tell me about yourself" → combine 2-3 stories into a narrative
   - "Tell me about your most impactful project" → pick your highest-impact story
   - "Tell me about a conflict you resolved" → find a story with a Reflection

## Stories

<!-- Format:
### [Theme] Story Title
**Source:** Report #NNN — Company — Role
...
-->

---

### [Ownership] SRE Automation Initiative — Capital One
**Source:** Report #161 — Stripe — Software Engineer, Bridge
**S (Situation):** Capital One's runbook-driven incidents consumed engineering hours daily across multiple teams.
**T (Task):** Own and ship a strategic SRE automation service from design to production with no dedicated PM.
**A (Action):** Built Java/AWS SDK Application Support Utility Service; defined scope, architecture, and delivery timeline independently.
**R (Result):** 50% reduction in manual operational tasks; faster MTTR across runbook-driven incidents.
**Reflection:** Would instrument with observability from day 1 — retro-fit observability costs more than building it in.
**Best for questions about:** Ownership without PM support, independent delivery, technical leadership, SRE/ops mindset

---

### [Scale + Impact] Gen AI Credit Collections Migration — Capital One
**Source:** Report #161 — Stripe — Software Engineer, Bridge
**S (Situation):** 10M+ DFS customer accounts on a delinquency system that needed AI-driven modernization.
**T (Task):** Own the architecture and deliver a zero-downtime migration preserving all customer financial health metrics.
**A (Action):** Designed Gen AI decision model integration; staged migration preserving existing offers and metrics; coordinated with compliance and ops.
**R (Result):** Zero downtime; 10M+ accounts migrated; financial health metrics intact.
**Reflection:** Canary rollout from the start would have been lower stress — same outcome, safer rollback path.
**Best for questions about:** Large-scale migrations, AI/ML in production, zero-downtime delivery, financial systems, cross-functional coordination

---

### [API Products] Workflow Services — Capital One
**Source:** Report #161 — Stripe — Software Engineer, Bridge
**S (Situation):** Contract creation and payment enrollment required a scalable automated API layer for bulk customer cohorts.
**T (Task):** Design and own Python services exposing APIs for downstream partner consumption.
**A (Action):** Built RESTful Workflow Services; designed data model, API contracts, and async processing for large cohort workloads.
**R (Result):** Automated processing at scale; eliminated manual error surface for bulk enrollments.
**Reflection:** Would invest in contract testing (Pact) earlier to catch downstream integration breaks before staging.
**Best for questions about:** API design, product ownership, async processing, partner-facing systems, bulk data handling

---

### [Compliance] Regulated Financial Delivery — Capital One
**Source:** Report #161 — Stripe — Software Engineer, Bridge
**S (Situation):** Collections features must comply with FCRA, CFPB, and internal data governance — legal review is embedded in delivery.
**T (Task):** Deliver new capabilities without violating regulatory constraints or slowing sprint velocity.
**A (Action):** Embedded legal review into design phase; built compliance checkpoints into SDLC rather than bolting on at QA.
**R (Result):** Zero compliance findings on post-release audits; delivery cadence maintained.
**Reflection:** Legal partnership is fastest when it starts at design time — late-stage compliance is the slowest path.
**Best for questions about:** Regulated environments, cross-functional collaboration, compliance, legal/ops liaising

---

### [Tradeoffs] Dell Legacy Replatform
**Source:** Report #161 — Stripe — Software Engineer, Bridge
**S (Situation):** Legacy synchronous workflows were bottlenecking enterprise client SLAs; replatform needed without disrupting global operations.
**T (Task):** Migrate to async processing while preserving business continuity for 25% of global operational volume.
**A (Action):** Phased migration to Kafka + multi-threaded Java; iterative per-service cutover.
**R (Result):** 50% efficiency improvement; zero client-facing downtime across the migration.
**Reflection:** Time-boxed architectural decisions more aggressively on later projects — chasing perfect design delayed delivery by 3 weeks.
**Best for questions about:** Technical tradeoffs, migration strategy, distributed systems, pragmatic delivery, balancing priorities

---

### [Performance] Async Throughput — Capital One Bulk Processing
**Source:** Report #162 — Spotify — Backend Engineer, Bonfire
**S (Situation):** Bulk request processing for credit collections was bottlenecked at 10M-account scale; synchronous handling couldn't keep up with volume.
**T (Task):** Improve throughput without adding infra cost or introducing data integrity risks.
**A (Action):** Implemented multi-threading, concurrency controls, and app-level caching for bulk request handling.
**R (Result):** 30% throughput increase; operational stability restored; no additional infra spend.
**Reflection:** App-layer caching was the right first move — I'd have jumped to infra scaling earlier in my career. Software-layer optimization should always be exhausted before throwing hardware at the problem.
**Best for questions about:** Performance tuning, scalability, distributed processing, doing more with less, engineering judgment

---

### [Technical Leadership] LLD Sessions — Capital One DDD Microservices
**Source:** Report #162 — Spotify — Backend Engineer, Bonfire
**S (Situation):** A 6-engineer team building new DDD microservices had no shared design language; architecture decisions were inconsistent across services.
**T (Task):** Establish a low-level design process that aligned the team without becoming a bottleneck.
**A (Action):** Ran structured LLD sessions mapped to business domains; created reusable design templates; paired with engineers on their first service designs.
**R (Result):** Cohesive delivery across all microservices; team built independently within the framework after 4 sessions.
**Reflection:** Design docs need to live with the code — learned this when Confluence docs fell out of sync within weeks. Moved to ADRs in the repo for subsequent projects.
**Best for questions about:** Technical leadership, mentoring, DDD, architecture consistency, team scaling, staff-level work

---

### [Code Quality] TDD-Led Banking Migration — Softqlud
**Source:** Report #161 — Stripe — Software Engineer, Bridge
**S (Situation):** Legacy-to-microservices migration for a banking client where post-release defects were historically high.
**T (Task):** Own backend migration with strict quality bar: TDD-first, modular services, team adoption.
**A (Action):** Applied TDD across all migration workstreams; trained the team on test-first patterns; designed modular Spring Boot services.
**R (Result):** Reduced post-release defects significantly; critical downtime below 2%; QA cycles accelerated.
**Reflection:** The hardest part was culture, not code — getting legacy-trained engineers to write tests first requires demonstration, not instruction.
**Best for questions about:** Code quality, TDD, mentorship, team enablement, legacy modernization, microservices
