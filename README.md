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

Wave 1 is currently in progress. Architecture contracts and the Pure-OM-2 executable contract validator are built and locally tested; Milestones 0B and 0C are completing in parallel; Phases 1 through 5 are `NOT_RUN`.

| Component | Status | Notes |
|---|---|---|
| Phase 1-5 & `OMGN01` Architecture Specs | **IMPLEMENTED** | All 6 user amendments + 3-way Meaning-vs-Operator gate anchored in `spec/` |
| Pure-OM-2 Contract Validator (`om/contract_check.om`) | **VERIFIED (Local)** | `omega-inspector --strict CLEAN`; `sh tests/test_contracts.sh` 49/49 PASS (awaiting `@verifier` audit) |
| Milestone 0B (`om-kernel`, `OMCR01`, `rns17_reflect`, Lean 4 proofs) | **IN_PROGRESS** | Owned by `@kernel-author` & `@kernel-prover`; formal proof floor requires `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, and `broken_model_controls` refuted |
| Milestone 0C (6-Step Mechanism Proof, `OMUM01`, `OMIA01`) | **IN_PROGRESS** | Owned by `@cortex-0c` & `@verifier` (Step 6 sealed unseen generalization) |
| Phases 1, 2, 3, 4 (`Omega 1..5`), 5 (`Omega 6`) | **NOT_RUN** | Gated behind Wave 1 audit closure; Phase 2 GPU work `verdict=NOT_RUN` (never touches live `:18091`) |

## Quick Start: Build and Run Contract Validator (`om/contract_check.om`)

```sh
# 1. Verify static safety of Pure-OM-2 validator (must return CLEAN, rc=0)
timeout 60s ~/.local/bin/omega-inspector scan --strict om/contract_check.om --json

# 2. Compile with pinned omc (verified against PIN)
mkdir -p build
timeout 60s /home/drakestapleton/omega-mv/seed/out/omc < om/contract_check.om > build/contract-check
chmod +x build/contract-check

# 3. Run all 49 positive + negative-control contract tests (includes live 1.2 GiB C5 SHA-256 check)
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
| `spec/OMCR01.md` | Frozen `om-kernel` `.omb` certificate and `.oml` crumb ledger protocol |
| `spec/OMUM01.md` | Weight-free Universal Mechanism IR + 4-point Boolean fingerprint + `CXNEUR01` bindings |
| `spec/OMIA01.md` | Explicit 7-dimension Cumulative Interference Atlas + online predictor |
| `spec/PHASE1_SORT.md` | Phase 1 isolated two-branch (`1A_GUIDED` vs `1B_INDEPENDENT`) sorting synthesis contract |
| `spec/PHASE2_ROSETTA.md` | Phase 2 bidirectional `C5 <-> Qwen3.6` causal Rosetta Stone + controls + Meaning-vs-Operator gate |
| `spec/PHASE3_SYNTH.md` | Phase 3 reverse-designed zero-pretraining neural circuits + `.omb` proof contract |
| `spec/OMGN01.md` | Cumulative `Omega 1..6` 256-byte monotonic zero-regression promotion capsule |
| `spec/PHASE5_IMMORTAL.md` | Phase 5 non-destructive isolated reconstruction + open RISC-V RTL replay contract |
| `om/contract_check.om` | Pure Seeded OM-2 executable contract validator (`build/contract-check`) |
| `tests/test_contracts.sh` | 49-check positive + negative-control contract test suite |
| `om/om_kernel.om`, `om/crumb_ledger.om`, `om/rns17_reflect.om` | Milestone 0B frozen logical kernel, ledger, and 17-prime RNS reflector |
| `om/cortex_ir.om`, `om/atlas_omia.om`, `om/p0c_*.om` | Milestone 0C mechanism extraction, reconstruction, composition, transfer, and 3-arm probe |
| `proofs/OmKernelLaw.lean`, `proofs/RnsSoundness.lean` | Milestone 0B independent Lean 4 formal proofs |

## License

Licensed under Apache-2.0 WITH LLVM-exception. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
