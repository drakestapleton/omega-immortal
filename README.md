# Immortal Omega (`omega-immortal`)

`omega-immortal` builds a verifiable, non-destructive, self-exceeding sovereign intelligence lineage (`Omega 1..6`) anchored to a tiny frozen mathematical kernel (`< 1,500 LOC`), weight-free mechanism contracts (`OMUM01`), a 7-dimension interference memory (`OMIA01`), and a tamper-evident zero-regression promotion ratchet (`OMGN01`).

Everything in the kernel, ledger, mechanism tools, interference atlas, and contract validator is written in **Pure Seeded Omega (`OM-2`)** compiled by the pinned `omc` binary (`6ac2b1e7...`), with zero C, zero `gcc`, and zero Python or shell hot-path logic.

## What This Unlocks

Think of a normal trained model like a single fragile hard drive: if the weights drift or disappear, its skills vanish and you cannot prove why. `omega-immortal` separates *what a capability means* from *one fragile copy of weights*:

- **Tiny Auditable Trust Boundary (`om-kernel` + `OMCR01`):** A static-arena, zero-heap logical kernel verifies `.omb` proof certificates and requires every static-arena reflector (including the 17-prime RNS exact near-tie margin checker, `M > 2^122`) to hold both a matching SHA-256 identity AND a separately verified `SOUNDNESS_CERT` in the crumb ledger (Amendment #4).
- **Portable Mechanisms Without Copying Weights (`OMUM01` + `OMIA01`):** Behavioral-equivalence semantic IDs, concrete near-neighbor `distinguishing_witness` counterexamples, 3-arm Meaning-vs-Operator-vs-Syntax factorial probes, and a 7-dimension cumulative interference atlas record every success, partial, null, and failure so later generations predict and avoid collateral damage (Amendment #5).
- **Zero-Leakage Scientific Discipline (Amendments #1, #2, #3):** Anchor parent `C5` (`frozen/A`) stays read-only and SHA-256 pinned; unseen evaluation panels stay under exclusive `@verifier` custody; Phase 1 strictly separates Branch `1A_GUIDED` from zero-hint Branch `1B_INDEPENDENT` synthesis.
- **Non-Destructive Immortality (Amendment #6):** Immutable checkpoints are NEVER deleted. Phase 5 keeps originals intact in inaccessible archival storage and proves reconstruction, full retention, a self-exceeding successor, and bit-exact open RISC-V RTL replay of `om-kernel` inside a zero-checkpoint sandbox.

## Honest Status Summary

Waves 1 and 2 are verified on DGX Spark ARMv9 CPU (`CPU_ISOLATED`, `342/342` automated tests plus Lean 4.36.0 and `OSC1IR` collider PASS); Phases 3, 4, and 5 remain `NOT_RUN`. Two key sealed realities are highlighted up front with zero spin: (1) in Phase 1, Branch `1A_GUIDED` clears `4/4` unseen sealed sorting prompts on both `u8` and `u32` (`omega-inspector --strict CLEAN`) with zero gradients, while sealed Panel A caught `1` unseen `Ret_cut` regression (`4/5`, blocking `OMGN01` promotion until Wave 3 norm tightening) and zero-hint Branch `1B_INDEPENDENT` hit an honest `0/4` boundary across 3 structural walls; (2) in Phase 2, independent 52-overlay unseen sealed evaluation classifies strict top-1 cross-architecture Rosetta transfer as `UNIDIRECTIONAL_ONLY` (Forward `C5 -> Qwen3.6` `5/6` PASS vs Reverse `Qwen3.6 -> C5` `0/6` and Round-Trip `1/6`), even though bidirectional continuous causal margin beats all `40/40` matched random and channel-shuffled controls by `21.9x..79.1x` with `0.000` collateral drift and `52/52` `Arm2 0/6` confirming `OUTERMOST_OPERATOR_SPELLING`.

| Component | Status | Verified Metrics & Honest Boundaries |
|---|---|---|
| Phase 1-5 & `OMGN01` Architecture Specs + Validator (`om/contract_check.om`) | **VERIFIED** | `tests/test_contracts.sh` `49/49 PASS`; all 6 amendments + 3-way Meaning-vs-Operator gate anchored in `spec/` |
| Milestone 0B (`om-kernel`, `OMCR01`, `rns17_reflect`, Lean 4.36.0, `OSC1IR`) | **VERIFIED** | `tests/test_0b.sh` **`51/51 PASS`** (`om_kernel.om` `1,450 LOC < 1,500`); `scripts/lift_0b.sh` PASS (`61` Lean theorems, `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `broken_model_controls: 14`; binary IR collider `41/45` raw / `100%` of non-equivalent mutants killed) |
| Astra Cortex Read-Only MCP (`om/astra_cortex_mcp.om`) | **VERIFIED** | `tests/test_cortex_mcp.sh` `34/34 PASS`; live `52/52` library manifest + `1.2 GiB` `C5 frozen/A` SHA-256 parity |
| Milestone 0C (6-Step Mechanism Proof, `OMUM01`, `OMIA01`, Step 6 Sealed) | **VERIFIED** | `tests/test_0c.sh` `48/48 PASS`; Step 6 unseen sealed **`22/28`** parity (`c5_comp_omia` with `0` `Arm3_xor` collateral vs `c5_comp_naive` `Arm3_xor` collapse `6/6 -> 0/6`); `OMIA01` `74%` MAE reduction |
| Phase 1 (Two-Branch Zero-Gradient Sorting + Panel B/A Sealed) | **VERIFIED (Honest Delta)** | `tests/test_phase1.sh` `58/58 PASS`; **`1A 4/4 u8/u32 CLEAN`** (`14` silent L11 neurons, `0.018%` of `C5`, zero gradients, `+2/4` cross-`1B`), sealed Panel A **`Ret_cut 4/5`** (`21/28` vs `22/28` baseline, `PAT-013`/`PAT-014` flagged before `OMGN01`), zero-hint **`1B 0/4`** sealed (`0/6` dev across 3 walls), unprotected `1A_NAIVE` `0/4` sort / `0/28` retention |
| Phase 2 (`C5 <-> Qwen3.6-35B-A3B` Rosetta + 52-Overlay Sealed) | **VERIFIED (`UNIDIRECTIONAL_ONLY`)** | `tests/test_phase2.sh` `39/39 PASS`; sealed top-1 **`UNIDIRECTIONAL_ONLY`** (Fwd `5/6`, Rev `0/6`, RT `1/6`) with **`21.9x..79.1x`** bidirectional causal margin over `40` matched random/shuffled controls (`0/6`), `0.000` collateral, and **`52/52` `Arm2 0/6`**; `OMIA01` 40-run MAE `87%`/`94%` drop; GPU Scope `verdict=NOT_RUN` (`gpu_state=BLOCKED_HARDWARE`, `XID_DELTA=NOT_RUN`, runs `CPU_ISOLATED`, live `:18090` untouched) |
| Living Cumulative Pattern Engine (`OMPT01`, `docs/PATTERNS.md`) | **VERIFIED** | `tests/test_patterns.sh` **`63/63 PASS`**; **`19`** patterns, `22` causal edges, **`3,232 B`** self-verifying `OMPT01` capsule (`12` confirmed, `1` partial, `2` honestly refuted, `4` pre-registered for Phases 3-4) |
| Phases 3, 4 (`Omega 1..5`), 5 (`Omega 6`) | **`NOT_RUN`** | Gated behind Wave 3+ using active Wave 2 `OMPT01` guardrails (`gr5..gr19`) |

## Quick Start: Run Unified Wave 2 Gate (`342/342` Tests + Lean 4.36.0 + `OSC1IR`)

```sh
# 1. Run all 7 Pure-OM-2 test suites (342/342 checks) + Lean 4.36.0 & binary IR mutant collider
sh scripts/gate_wave2.sh

# 2. Verify repo-root SHA256SUMS manifest and audit/URL/dash linter
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
node ~/workspace/omega-harness/cli/dist/receipt-lint-cli.js all README.md docs/MASTER-PLAN.md docs/PATTERNS.md spec/*.md docs/evidence/*.md

# 3. Standalone contract validator build & 49-check run
timeout 60s ~/.local/bin/omega-inspector scan --strict om/contract_check.om --json
mkdir -p build && timeout 60s /home/drakestapleton/omega-mv/seed/out/omc < om/contract_check.om > build/contract-check && chmod +x build/contract-check
timeout 60s sh tests/test_contracts.sh
```

## Contract Validator CLI (`build/contract-check`)

| Subcommand | Purpose | Key Negative Controls Enforced |
|---|---|---|
| `sha256 <file>` | Pure-OM-2 streaming FIPS 180-4 SHA-256 | Bit-exact parity with `sha256sum` & NIST empty vector |
| `verify-pin <PIN> [PREFIX]` | Verify pinned read-only files against `PIN` | Rejects 1-bit hash mismatch (`rc=3`), missing file (`rc=4`), orphan SHA-256 or unknown key (`rc=5`) |
| `pack-omgn01 <in.kv> <out.omgn01>` | Pack exact 256-byte little-endian `OMGN01` capsule + SHA-256 | Rejects malformed schema or hex (`rc=21`) |
| `check-omgn01 <cap> [parent]` | Verify `OMGN01` integrity, monotonic promotion, and parent chain | Rejects truncated (`rc=20`), 1-byte tamper (`rc=22`), delete flag `0x20` (`rc=26`), missing archive bit (`rc=27`), missing Amendment #4 reflector cert (`rc=28`), retention/capability regression (`rc=29`/`30`), zero gain (`rc=31`), non-promoted parent (`rc=35`), hash/score chain break (`rc=37`/`38`) |
| `check-phase1 <manifest.kv> [PIN]` | Enforce Phase 1 Branch `1A_GUIDED` vs `1B_INDEPENDENT` rules | Rejects 28 algorithmic/gradient/example leak tokens in Branch 1B (`rc=18`), `examples_count > 0` in 1B (`rc=17`), `gradients_used=1` (`rc=15`), sealed custody leak (`rc=16`), PIN drift (`rc=12`/`13`) |
| `check-phase5 <manifest.kv> [PIN]` | Enforce Phase 5 non-destructive isolated reconstruction | Rejects `delete_checkpoints=1` (`rc=41`), archive compromised (`rc=42`), sandbox checkpoint visibility (`rc=44`), RISC-V RTL digest mismatch (`rc=50`), destructive tokens (`rm -rf`/`unlink`/`shred`, `rc=51`) |

## Repository Layout

| Path | Role |
|---|---|
| `PIN` | Immutable SHA-256 pins for `omc`, `C5` (`frozen/A`), `rsi-raw`, `merges4096.bin`, `C3`, `C4`, `C6` |
| `docs/MASTER-PLAN.md` | Full Immortal Omega architecture, all 6 amendments, 4-layer stack, and wave roadmap |
| `docs/PATTERNS.md` | Living Cumulative Pattern Atlas (`PAT-001..PAT-019`) + honest pre-registered prediction scorecard |
| `docs/evidence/` | Verified Wave 1 and Wave 2 open-dev & unseen sealed receipts, TSV tables, `patterns.ompt01` (`3,232 B`), and `SHA256SUMS.txt` |
| `spec/OMCR01.md` | Frozen `om-kernel` `.omb` certificate and `.oml` crumb ledger protocol |
| `spec/OMUM01.md` | Weight-free Universal Mechanism IR + 4-point Boolean fingerprint + `CXNEUR01` bindings |
| `spec/OMIA01.md` | Explicit 7-dimension Cumulative Interference Atlas + online predictor |
| `spec/OMPT01.md` | Self-verifying binary pattern table & executable guardrail contract (`OMPT01`) |
| `spec/PHASE1_SORT.md` | Phase 1 isolated two-branch (`1A_GUIDED` vs `1B_INDEPENDENT`) sorting synthesis contract |
| `spec/PHASE2_ROSETTA.md` | Phase 2 bidirectional `C5 <-> Qwen3.6` causal Rosetta Stone + controls + Meaning-vs-Operator gate |
| `spec/PHASE3_SYNTH.md` | Phase 3 reverse-designed zero-pretraining neural circuits + `.omb` proof contract |
| `spec/OMGN01.md` | Cumulative `Omega 1..6` 256-byte monotonic zero-regression promotion capsule |
| `spec/PHASE5_IMMORTAL.md` | Phase 5 non-destructive isolated reconstruction + open RISC-V RTL replay contract |
| `om/contract_check.om` | Pure Seeded OM-2 executable contract validator (`build/contract-check`) |
| `om/om_kernel.om`, `om/crumb_ledger.om`, `om/rns17_reflect.om` | Milestone 0B frozen logical kernel (`1,450 LOC`), ledger, and 17-prime RNS reflector |
| `om/astra_cortex_mcp.om` | Read-only Pure-OM-2 Astra Cortex MCP server |
| `om/cortex_ir.om`, `om/atlas_omia.om`, `om/p0c_*.om` | Milestone 0C mechanism extraction (`OMUM01` v1/v2), reconstruction, composition, transfer, and 3-arm probe |
| `om/p1_primitives.om`, `om/p1_sort_synth.om` | Phase 1 zero-gradient 14-neuron sorting synthesizer, 5 non-sorting primitives, and `OMDL01` delta engine |
| `om/p2_qwen_probe.om`, `om/p2_rosetta.om` | Phase 2 exact-FP8 40-layer Qwen3.6 probe and bidirectional `C5 <-> Qwen3.6` Rosetta overlay engine |
| `om/pattern_miner.om`, `om/patterns_data.om` | Living `OMPT01` pattern miner and zero-dependency Pure-OM-2 native guardrail data module |
| `proofs/OmKernelLaw.lean`, `proofs/RnsSoundness.lean` | Milestone 0B independent Lean 4.36.0 formal proofs (`0 sorry`, `0 native_decide`, `14` negative controls) |
| `scripts/gate_wave1.sh`, `scripts/gate_wave2.sh`, `scripts/lift_0b.sh` | Unified Wave 1 (`222/222`) and Wave 2 (`342/342`) gates plus `OSC1IR -> Lean 4` lift & mutant collider |
| `tests/test_*.sh` | All 7 Pure-OM-2 test suites (`contracts`, `0b`, `cortex_mcp`, `0c`, `phase1`, `phase2`, `patterns`: `342/342`) |

## License

Licensed under Apache-2.0 WITH LLVM-exception. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
