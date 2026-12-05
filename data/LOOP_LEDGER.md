# Federated Lab Feedback Loop Ledger (BKM-069 / VIBE-009)

This ledger dynamically tracks, categorizes, and audits active, emerging, and refined feedback loops operating across software, hardware, and cognitive layers in the Federated Lab.

---

## 🔄 Active Feedback Loops

### `[LOOP-001]` Subagent Handover Reflection & Tri-Loop Diagnostic Loop
* **Vibe Driver:** `VIBE-009` (Feedback Loops as Complexity Engines) / `PHL-009` (Handover Reflection)
* **Governing Protocols:** `BKM-049`, `BKM-069`, `FEAT-522`
* **Signal Emitter (Source):** Subagent `[HANDOVER REFLECTION]` markdown block streamed via `delegate.py`.
* **Signal Consumer (Actuator / Gate):** Primary Orchestrator (AGY) Outer Diagnostic Loop & persistent ICM (`topic: delegation_feedback`).
* **Operational Horizon:** Inter-attempt dispatch boundary (Attempt 1a → 1b → 1c).
* **Lifecycle State:** `ACTIVE`
* **Description:** Extracts cognitive feedback from subagents regarding prompt ambiguity, missing context, or harness mismatches, persisting into ICM and informing orchestrator remediation before subsequent retry dispatches.

### `[LOOP-002]` Cognitive Safety & Greenfield In-Memory Contract Loop
* **Vibe Driver:** `VIBE-009` (Feedback Loops as Complexity Engines) / `INS-040` (The Psychological Safety Invariant)
* **Governing Protocols:** `BKM-049`, `BKM-069`, `FEAT-625`
* **Signal Emitter (Source):** Layer 2 (`Atlas`) in-memory typed boilerplate & companion test payload in `task()` dispatch.
* **Signal Consumer (Actuator / Gate):** Layer 3 (`Hephaestus` / `Junior`) Turn 1 file `write` execution & Layer 1 AGY outer reflection audit.
* **Operational Horizon:** Inter-layer dispatch boundary (L1 $\rightarrow$ L2 $\rightarrow$ L3).
* **Lifecycle State:** `ACTIVE`
* **Description:** Cures model exploratory anxiety on greenfield tasks by synthesizing complete typed skeletons in-memory within dispatch payloads, guaranteeing psychological safety, and closing the outer loop via reflection ingestion when AST/schema drift occurs.

### `[LOOP-003]` Pinky HyDE Flywheel & Self-Learning RDNA Exemplar Cache Loop
* **Vibe Driver:** `VIBE-009` (Feedback Loops as Complexity Engines) / `PHL-008` (Self-Learning Memory Accumulation)
* **Governing Protocols:** `BKM-069`, `BKM-060`, `BKM-015`, `FEAT-630`, `FEAT-554`, `FEAT-437`
* **Signal Emitter (Source):** Pinky analytical first conversational turn (`cli_voice_v1` LoRA) on novel / low-confidence query misses.
* **Signal Consumer (Actuator / Gate):** RDNA Bank (`Portfolio_Dev/dna/rdna_questions.json`) & ChromaDB `:8001` `rdna` collection via async flywheel caching.
* **Operational Horizon:** Inter-turn execution boundary (Turn $N \rightarrow N+1$).
* **Lifecycle State:** `STALLED` *(Last RDNA update 2026-09-22; flagged honestly in Sprint 116 Phase 2 rather than reviving out-of-scope.)*
* **Description:** Transforms novel vocal generation turns into permanently indexed RDNA exemplars, converting future $\sim 1.5\text{s}$ dynamic generation turns into $<10\text{ms}$ Tier-1 vector lookups.

### `[LOOP-004]` Multi-Pass Epistemic Refinement & Rotational Connection Loop
* **Vibe Driver:** `VIBE-009` (Feedback Loops as Complexity Engines) / `VIBE-008` (Living Metabolism & Continuous Pruning)
* **Governing Protocols:** `BKM-069`, `FEAT-067`, `FEAT-101`, `FEAT-127`, `BKM-085`
* **Signal Emitter (Source):** Nightly focused connection pass in `dream_cycle.py` acting on candidate gems in active rotation.
* **Signal Consumer (Actuator / Gate):** Active Gem Rotation Ledger (`refinement_rotation_queue.json`) & Knowledge Graph Linker (`graph_relations.json`).
* **Operational Horizon:** Multi-night epoch rotation (Gems stay on active rotation until consensus saturation).
* **Lifecycle State:** `ACTIVE`
* **Description:** Eliminates the monolithic single-pass refinement trap by decomposing consolidation into iterative, focused connection passes. Unrefined gems remain on rotation across nightly cycles; each pass increments refinement level, evaluates cross-references, updates topological edge density, and gates promotion into Level 3 (quiescent saturation) based on loop consensus.
* **Operational Hardening (Epoch 170 / Nov 10, 2026):** Resolved 32-epoch deadlock caused by orphaned pre-Sprint 109 monthly file pointers in `refinement_rotation_queue.json`. Implemented self-healing auto-eviction (`ORPHAN_PURGED`) and automatic queue replenishment from canonical annual lakehouse files (`len(queue) < 15`). Verified live convergence at Epoch 170 (`delta: 24`, `status: CONVERGING`).
* **Graduation & Non-Starvation Hardening (Story 116.20 / Dec 4, 2026):** Resolved the L0 graduation deadlock (`4,779` untouched backlog gems blocked behind repeating L0 items) by adding `MAX_ROTATION_PASSES = 6` and 3-condition graduation in `field_notes/refine_gem.py`: `mastery_convergence` (`refinement_level >= 2` and `consecutive_zero_deltas >= 2`), `diminishing_returns_l0` (`consecutive_zero_deltas >= 3` at L0/L1), and `rotation_pass_cap` (`passes >= 6`). Graduated items persist `is_saturated: true` + `saturation_reason` without deleting archive provenance, vacate active queue slots immediately, and emit honest `STALLED` status after `>= 2` consecutive zero-progress epochs.

### `[LOOP-005]` Post-Turn Scorecard & Step-Trace Telemetry Loop
* **Vibe Driver:** `VIBE-009` (Feedback Loops as Complexity Engines) / `PHL-008` (Self-Learning Memory Accumulation)
* **Governing Protocols:** `BKM-069`, `BKM-035`, `BKM-084`, `FEAT-470`, `FEAT-645`
* **Signal Emitter (Source):** Deep Thought out-of-band post-turn evaluation pass (`.round_table_evals.json`) and User Fourth Wall / Downvote interaction (`validation_ledger.jsonl`).
* **Signal Consumer (Actuator / Gate):** Stage Step-Trace Auditor (traces turn failures back to Stage 2 Retrieval, Stage 3 Brain Gatekeeper, Stage 4 Deep Thought, or Stage 5 Pinky Summary) and Negative Exemplar Cache (`negative_exemplars.json`).
* **Operational Horizon:** Post-turn execution boundary (non-blocking async) & interactive feedback event.
* **Lifecycle State:** `STAGED`
* **Description:** Closes the quality loop after Pinky's voice delivery without blocking streaming TTS. Deep Thought evaluates the turn using Chain-of-Evaluation (reasoning prose before scalar scoring), isolates stage failure origins via Step-Trace attribution, and auto-populates negative exemplars to permanently prevent recurrent hallucinations across turns.

### `[LOOP-006]` Nibbler Prompt Sanitization Tripwire & Self-Hardening Feedback Loop
* **Vibe Driver:** `VIBE-009` (Feedback Loops as Complexity Engines) / `INS-052` (Machine-Log Boundary / Calibrated Confidentiality)
* **Governing Protocols:** `BKM-069`, `BKM-015`, `INS-051`, `INS-052`, `VIBE-009`, `FEAT-416`
* **Signal Emitter (Source):** `audit_focal_coaching_tripwire` in `Portfolio_Dev/field_notes/nibble_v2.py` (scheduled every 30 min via `~/.config/systemd/user/field-notes-nibbler.timer`, `Type=oneshot`, native `limit=2` default, quiet `02:00–05:59`, Foyer WS preemption via `should_yield()`).
* **Signal Consumer (Actuator / Gate):** `standalone_accountability_watchdog.py` and few-shot demonstration generator.
* **Operational Horizon:** Per-extraction tripwire and daily accountability audit.
* **Lifecycle State:** `ACTIVE`
* **Description:** Converts silent regex sanitization into an active tripwire that logs forensic leak traces, flags unearned pass verdicts in watchdog, and auto-generates contrastive few-shot negative demonstrations for prompt self-hardening.

---
