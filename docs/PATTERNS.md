# Immortal Omega: Living Cumulative Pattern Atlas (`PATTERNS`)

**Wave Coverage:** Wave 1 Complete (`0A` `omega-mind4d` + `0B` `om-kernel`/`RNS17` + `0C` open-dev + `0C` Step 6 unseen sealed + Astra Cortex `wsp-bind-64`)
**Machine-Readable Twin:** [`docs/evidence/patterns.tsv`](evidence/patterns.tsv), [`docs/evidence/patterns.ompt01`](evidence/patterns.ompt01) (`1,568` bytes, `< 2 KiB`), and self-verifying Pure-OM-2 native data module [`om/patterns_data.om`](../om/patterns_data.om) (spec: [`spec/OMPT01.md`](../spec/OMPT01.md))
**GPU Scope:** `NOT_RUN` (all Wave 1 pattern mining, formal proofs, `OMPT01` packing, and Milestone 0C evaluations executed deterministically on DGX Spark Grace ARMv9 CPU cores `0-5,9-12`).

---

## What This Unlocks

Most AI research repeats the same mistakes across milestones because discoveries stay buried in chat transcripts and one-off notebooks. This atlas turns every verified scientific finding, negative control, and failure mode across Immortal Omega into **live, machine-enforced engineering law**.

Think of it like an aviation black box wired directly into the flight computer: every time an experiment uncovers a hidden trap (such as a naive edit tying the headline score while secretly wiping out a contrast skill, or a `48`-byte prefix buffer silently killing multi-line code reconstruction), our Pure Seeded Omega miner (`om/pattern_miner.om`) extracts the pattern directly from raw TSV telemetry, packs it into a cryptographically sealed `< 2 KiB` binary capsule (`OMPT01`), and exports a zero-dependency Pure-OM-2 native data module (`om/patterns_data.om`). Phase 1 through Phase 5 compilers and verifiers can query active guardrails (like the `1024`-byte Phase 1 prefix floor or mandatory per-arm contrast gates) in O(1) machine instructions with zero text parsing.

### Unifying Wave 1 Cross-Milestone Law (`0A + 0B + 0C + Astra Cortex`)

Every single track in Wave 1 converged independently on the same structural law: **local pairwise validity never implies global compositional or semantic soundness.**

| Wave 1 Track | Local Check That Looks Green | Hidden Global Failure Caught | Mechanical Obstruction Invariant Enforced |
|---|---|---|---|
| **0A (`omega-mind4d`)** | Individual knowledge edges valid pairwise | `221` closed cycles (`14` 2-cycles, `53` 3-cycles, `154` 4-cycles) carry irreconcilable tensions | Gauge-invariant `Z_4` holonomy + 4D causal lightcone (`Mind4DLaw.lean`, `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `broken_model_controls: 7`) |
| **0B (`om-kernel` + `RNS17`)** | Reflector passes exact FIPS 180-4 SHA-256 hash check; `f64` dot looks non-negative | Hash-only kernel derives `Form.bot`; `f64` collapses `+7` near-tie margin to `0` (`near_tie_cancel`) | Amendment #4 `SOUNDNESS_CERT` in `OMCR01` + 17-prime RNS (`M_17 > 2^122.5`, `61` Lean 4.36.0 theorems, `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `broken_model_controls: 14`) |
| **0C Open-Dev & Step 6 Sealed** | Single-mechanism rebuilds hit `24/24`; `c5_comp_naive` ties intact `C5` at `22/28` sealed | Naive composition destroys `Arm3_xor` (`6/6 -> 0/6`); `N1229`/`N3612` collapse `80%` on distributed Arm 2 (`0/6` sealed) | 3-arm Meaning-vs-Op gate + `distinguishing_witness` + `OMIA01` zero-leakage orthogonalization (`MAE 255 -> 65`, `74%`) + per-arm contrast retention gate (`PAT-006`) |
| **Astra Cortex (`wsp-bind-64`)** | Two formulas look different syntactically (`(a^b)&m` vs `(a&m)^(b&m)`) while near-neighbor `a^(b&m)` looks similar | Without formal behavioral IDs and counterexamples, spelling circuits get mislabeled as abstract meaning | Formally proved 4-point Boolean fingerprint (`Cortex.Continuity.split_is_mask`) + concrete `distinguishing_witness` (`a=1, b=0, m=2`) + `CXNEUR01` exact `(in_vec, out_vec)` bindings |

Referenced Wave 1 Lean 4 formal receipts (`0A` `Mind4DLaw.lean` and `0B` `M0B-RECEIPT.md`) each verified `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, and `21` combined broken-model negative controls refuted (`broken_model_controls: 21`, `negative_controls: 21`, including `neg_ctrl_hash_without_soundness`, `neg_ctrl_dropped_lightcone_allows_cycle`, and `neg_ctrl_underranged_rns3_flips_sign`).

---

## Wave 1 Pattern Ledger Summary (`PAT-001` through `PAT-009`)

All 9 patterns below are mined mechanically by `build/pattern_miner` from live read-only Milestone 0C artifacts (`meaning_vs_op/*.tsv`, `m0c_atlas_dump.tsv`, and published aggregate counts in `M0C-STEP6-SEALED-RECEIPT.md` via `m0c_step6_summary.tsv`) and graded via `build/pattern_miner grade-ompt` against `m0c_step6_observed.tsv`. Zero sealed prompts, unseen masks, or hidden constants were accessed.

| Pattern ID | Status | Primary Evidence Metric | Active `OMPT01` Guardrail (`code:param`) | Negative Control | Step 6 / Future Prediction Status |
|---|---|---|---|---|---|
| **`PAT-001`** | `OPERATOR_FIRST` | `d19` `cos(A2,A3) - cos(A1,A2) = +85m` (`+74m` C5, `+95m` C3); Arm 1->2 collapse `80%`; Arm 3c leak `3.446` C3 / `0.684` C5 | `1:3` (`GR_REQUIRE_3ARM_AND_SWAP_EXCLUSION`) | `VERIFIED_PASS` (flips to `MEANING_FIRST` on synthetic meaning TSV) | **`CONFIRMED`** on Step 6 (`M1_arm1 6/6` vs `M1_arm2 0/6`, `1000m` collapse); Phase 2 `PRE_REGISTERED` |
| **`PAT-002`** | `DETECTED` | `48`-neuron null wall (`98.8%` survival) vs `68..106` ablated vs `1`-neuron rebuild (`68:1..106:1`) | `2:68` (`GR_MIN_CONTRAST_ABLATE_NEURONS`) | `VERIFIED_PASS` (flat/zero atlas returns `NOT_DETECTED`; rand-68 control `24/24`) | **`CONFIRMED`** on Step 6 (`c5_recon_m1 6/6`, `c5_recon_m2 5/5`, `22/28` exact C5 parity); Phase 1 `PRE_REGISTERED` |
| **`PAT-003`** | `DETECTED` | `100%` (`3/3`) bidirectional collateral-to-reinforcement recovery (`M2<->digits` `2->2`, `C4 M1<->d-15` `1->1`) | `3:2` (`GR_SCAN_SHARED_SPINE_PROBES`) | `VERIFIED_PASS` (flat atlas returns `NOT_DETECTED`) | **`PARTIAL`** on Step 6 (`c5_recon_m1` heals `Arm3_xor 4/6 -> 6/6` `+2`; `digits` outside 28p sealed slice) |
| **`PAT-004`** | `DETECTED` | Naive compose collateral `750m` (`3` flips) vs `OMIA01` `0m` (`0` flips); walk-forward `MAE 255 -> 65` (`74%`), `RMSE 285 -> 137` | `4:1` (`GR_MANDATE_OMIA01_ZERO_LEAK_ORTHOG`) | `VERIFIED_PASS` (flat atlas & broken `MAE_atlas > MAE_cold` both return `NOT_DETECTED`) | **`CONFIRMED`** on Step 6 (`c5_comp_omia` `Arm3_xor 6/6` vs `c5_comp_naive` `0/6`, `+1000m` gain) |
| **`PAT-005`** | `DETECTED` | `C3 M2` saturates at `750m` (`d-11` upstream `ge`/`le`); `48B` prefix silently fails (`0/6`) until `128B` (`6/6`) | `5:1024` (`GR_MIN_PREFIX_HORIZON_BYTES`) | `VERIFIED_PASS` (flat atlas returns `NOT_DETECTED`) | Step 6 transfer saturation `PARTIAL` (`c4_transfer_m1 5/6`, `c3_transfer_m2 5/5` ceiling); Phase 1 `>= 1024B` **`PRE_REGISTERED`** |
| **`PAT-006`** | `DETECTED` | `c5_comp_naive` ties `22/28 == C5 22/28` while collapsing `Arm3_xor` `6/6 -> 0/6` (`-1000m`) and inflating `M1_arm2` `0/6 -> 6/6` | `6:1` (`GR_REQUIRE_PER_ARM_CONTRAST_GATE`) | `VERIFIED_PASS` (clean Step 6 table with preserved `Arm3_xor` returns `NOT_DETECTED`) | **`CONFIRMED`** on Step 6 (`obs=1000m >= 500m`); active hard gate for Phases 1 through 5 |
| **`PAT-007`** | `DETECTED` | `cos(A1, A3) > cos(A1, A2)` across `8/8` deep layers (`C5 d19: 0.735 > 0.681`, `C3 d19: 0.847 > 0.746`, mean `+78m`) | `7:2` (`GR_REQUIRE_DISTRIBUTIVITY_EQUIV_GATE`) | `VERIFIED_PASS` (meaning-clustered TSV returns `NOT_DETECTED`) | Corroborated on Step 6 (`M1_arm2 0/6`); Phase 2 Qwen3.6 residual test **`PRE_REGISTERED`** |
| **`PAT-008`** | `DETECTED` | Dual ablation `c5_dmg_both` collateral exceeds `M1 + M2` sum (`250m > 0 + 111m`, `+139m` dev; `5 > 2 + 0`, `+3` sealed flips) | `8:171` (`GR_BUDGET_DUAL_ABLATION_CLIFF`) | `VERIFIED_PASS` (flat/additive atlas returns `NOT_DETECTED`) | **`CONFIRMED`** on Step 6 (`obs=+3` superadditive `Arm3_xor` flips `>= 1`) |
| **`PAT-009`** | `DETECTED` | `C3 -> C5` phrasing shift drops `6.15x` (`3403 -> 553`) and Arm 3c leak drops `5.04x` (`3446 -> 684`), yet `+74m` operator bias persists | `9:553` (`GR_NO_SCALE_ONLY_MEANING_ASSUMPTION`) | `VERIFIED_PASS` (single-ckpt / meaning-first returns `NOT_DETECTED`) | Corroborated on Step 6 (`C3` phrasing jump `2/6` dev vs `5/5` sealed); Phase 2 Qwen **`PRE_REGISTERED`** |

---

## Detailed Findings: Core Patterns (`PAT-001` through `PAT-006`)

### `PAT-001`: Outermost-Operator Spelling Dominance & Swapped-Variable Leakage

**What this unlocks:** Prevents false claims of abstract semantic transfer. Before calling any single neuron or residual direction a "mathematical meaning circuit", a 3-arm factorial test plus swapped-variable `(b, a)` exclusion cues separates true algebraic invariance from superficial output-operator spelling.

**Concrete mechanism:** Across both Omega `C5` (`N1229`) and `C3` (`N3612`), the residual stream locks into operator-clustered geometry by Depth 9 (`d9`) and holds that separation through Depth 19 (`d19`): Arm 2 `(a AND m) XOR (b AND m)` (same Boolean meaning as Arm 1, outermost `XOR`) clusters closer to Arm 3 `a XOR (b AND m)` (different meaning, outermost `XOR`) than to Arm 1 `(a XOR b) AND m` (same meaning, outermost `AND`). Rebuilt neuron activation collapses `78%` on `C5` (`8.478 -> 1.847`) and `83%` on `C3` (`7.782 -> 1.317`), and both leak onto swapped `(b, a)` Arm 3c prompts (`"Bitwise and a with M and then xor with b"`). Adding swapped `(b, a)` cues to `OMUM01` exclusion probes drove `neg_leak_max` to `0.000` across Steps 3 through 5.

| Checkpoint / Neuron | Arm 1 Mean Act | Arm 2 Mean Act | Arm 1->2 Collapse | Arm 3c Swap Max Leak | `d19` `cos(A1,A2)` Meaning | `d19` `cos(A2,A3)` Op | Deep Layers Op-Dominant | Step 6 Sealed `M1_arm1` vs `M1_arm2` |
|---|---:|---:|---:|---:|---:|---:|---|---|
| `C5` / `N1229` (`c5_n1229.tsv`) | `8.478` | `1.847` | `78%` | `0.684` | `0.681` | `0.755` (`+0.074`) | `4/4` (`d9,d17,d18,d19`) | `6/6` vs `0/6` (`CONFIRMED`) |
| `C3` / `N3612` (`c3_n3612.tsv`) | `7.782` | `1.317` | `83%` | `3.446` | `0.746` | `0.841` (`+0.095`) | `4/4` (`d9,d17,d18,d19`) | `6/6` vs `0/6` (`CONFIRMED`) |

- **Negative control:** Feeding a synthetic meaning-clustered TSV (`cos(A1,A2)=0.920 > cos(A2,A3)=0.640`, Arm 2 `8.100 ~ Arm 1 8.400`, Arm 3c leak `0.000`) mechanically flips `build/pattern_miner` from `OPERATOR_FIRST` to `MEANING_FIRST`.

---

### `PAT-002`: Redundancy-vs-Compression Asymmetry (`68:1` to `106:1`)

**What this unlocks:** Explains why naive small ablations fail silently during interpretability work while weight-free synthetic reconstruction succeeds in a single previously silent neuron. Knowing this asymmetry lets Wave 2 size ablation sweeps above the redundancy wall while budgeting ultra-compact `1`-neuron slots for mechanism synthesis.

**Concrete mechanism:** Standard gradient training smears a single decision circuit across `63` to `106` redundant Layer-11 FFN neurons (`d4_red = 982..994` milli, `98.8%` survival). Removing `48` top neurons hits a flat null wall (`24/24`, `0` drops). Crossing the contrast-selected wall (`68` neurons for `M1`, `106` for `M2`, `63` for `C4 M1`) drops the target cleanly to `0/6` (while matched random `68`-neuron ablation stays `24/24`). Yet reconstructing the exact same mechanism from a weight-free `OMUM01` contract requires only **one** silent neuron (`N2` for `M1`, `N0` for `M2`, `N1` for `C4 M1`), achieving a `68:1` to `106:1` compression ratio and matching intact `C5` `100%` (`22/28`) on unseen Step 6 sealed prompts.

| Mechanism / Host | Null Ablation Wall | Contrast Ablation Needed | Rebuilt Neurons | Compression Ratio | Open-Dev Recovery | Step 6 Sealed Recovery |
|---|---:|---:|---:|---:|---|---|
| `C5` `M1` (`mask_outer_and`) | `48` neurons (`24/24` null) | `68` locked (`0/6`) | `1` (`N2`, no `frozen/A`) | **`68:1`** | `0/6 -> 6/6` (`24/24`) | `0/6 -> 6/6` (`22/28` exact parity) |
| `C5` `M2` (`array_count`) | `48` neurons (`24/24` null) | `106` locked (`0/6`) | `1` (`N0`, no `frozen/A`) | **`106:1`** | `0/6 -> 6/6` (`24/24`) | `0/5 -> 5/5` (`22/28` exact parity) |
| `C4` `M1` (transfer from C5) | n/a | `63` locked (`0/6`) | `1` (`N1`, from C5 `m1`) | **`63:1`** | `0/6 -> 6/6` (`24/24`) | `0/6 -> 5/6` (`21/28`, 1 unseen miss) |

---

### `PAT-003`: Shared-Spine Bidirectional Coupling

**What this unlocks:** Reveals hidden functional linkages between seemingly separate task families. Whenever a targeted ablation knocks out a sibling task family that shares the same output-token spine, rebuilding ONLY the primary mechanism from weight-free probes heals the sibling family automatically with zero sibling probes.

**Concrete mechanism:** In `C5`, ablating `M2` (`array_count`, `106` neurons) caused honest collateral loss on `digits` (`2/2 -> 0/2`, switching `ret s` to `ret xor s 63`). Reconstructing `M2` into silent neuron `N0` using strictly `M2` probes (zero `digits` probes) restored `M2` (`0/6 -> 6/6`) AND rebounded `digits` (`0/2 -> 2/2`, `gains = 8` vs `6` ablated). The exact same bidirectional coupling appeared twice more: on `C4`, `c4_dmg_m1` broke `d-15` (`mask_outer_xor` `4/4 -> 3/4`) and `c4_transfer_m1` healed `d-15` (`3/4 -> 4/4`, `gains = 7`); and on unseen Step 6 sealed prompts, `c5_dmg_m1` dropped `Arm3_xor` (`6/6 -> 4/6`, `-2`) while `c5_recon_m1` healed `Arm3_xor` back to `6/6` (`+2`)!

- **Honest Step 6 grade (`PARTIAL`):** `c5_recon_m1` confirmed `100%` collateral healing on sealed `Arm3_xor` (`4/6 -> 6/6`), while `digits` was not included in the 28-prompt sealed partition.

---

### `PAT-004`: Non-Additive Composition Explosion vs `OMIA01` Zero-Leakage Orthogonalization

**What this unlocks:** Eliminates catastrophic multi-skill interference before writing a single weight. Even when two circuits have tiny weight cosine overlap (`0.159`) and share only `3` of `171` physical neurons (`885, 2369, 3515`, `1.75%` Jaccard), naive joint insertion still explodes through shared residual-stream geometry. Using `OMIA01` strictly disjoint silent slots plus mutual ReLU cross-exclusion drives cross-leakage to exact `0.000`, and `OMIA01`'s walk-forward ridge predictor learns to warn before edits run (`74%` MAE reduction).

| Composition / Calibration Check | Naive (`mode=0`) | `OMIA01` Protected (`mode=1`, `N2+N15`) | Measured Gain |
|---|---:|---:|---|
| Mutual cross-leak (`u1->m2` / `u2->m1` / `ctrl`) | `3.886` / `4.151` / `18.343` | **`0.000`** / **`0.000`** / `10.762` | Eliminates mutual cross-leakage |
| Open-dev `mask_outer_xor` retention | `0/4` (`20/24` total) | **`3/4`** (`23/24`, `0` new regressions vs `dmg_both`) | `+3` dev tasks preserved |
| Step 6 unseen sealed `Arm3_xor` retention | **`0/6` DESTROYED** | **`6/6` PRESERVED** (`22/28`, exact C5 parity) | **`+1000m`** (`CONFIRMED`) |
| `OMIA01` pre-edit warning (`pred_atlas` vs `obs`) | Predicted `1183` (WARN) vs obs `750` | Predicted `0` (SAFE) vs obs `0` | Exact warning discrimination |
| Walk-forward calibration (`split_k=6`, runs `7..18`) | Cold MAE `255` / RMSE `285` | Atlas MAE **`65`** / RMSE **`137`** | **`74%` MAE reduction** (`IMPROVED`) |

- **Negative controls:** Both a flat/zero atlas and a synthetic broken predictor (`MAE_atlas > MAE_cold`) strictly fail `PAT-004` (`NOT_DETECTED`).

---

### `PAT-005`: Upstream Bottleneck Saturation & Prefix-Horizon Truncation Ceiling

**What this unlocks:** Saves weeks of wasted debugging in Wave 2 (Phase 1 sorting synthesis) by flagging two hard physical ceilings up front: (1) a Layer-11 mechanism transfer cannot fix an upstream comparator error in an earlier layer, and (2) fixed short probe prefix buffers silently blind synthesis on multi-line programs.

**Concrete mechanism:**
1. **Upstream Bottleneck Saturation:** Transferring `C5`'s weight-free `m2.omum01` onto unmodified `C3` (`locked=0`) jumped `array_count` from `2/6 -> 5/6` (`750m` of missing tasks recovered, `0` regressions). The sole miss (`d-11`) already emitted the correct `ret s` token at the end, failing earlier inside the loop where `C3` emitted `le` instead of `ge`. Similarly, on Step 6 sealed prompts, `c4_transfer_m1` recovered `5/6` (`833m`) with `1` honest unseen miss, and `c3_transfer_m2` verified `0` regressions at `C3`'s `5/5` phrasing ceiling.
2. **Prefix-Horizon Truncation Ceiling (`48B -> 128B -> >= 1024B`):** During Step 3 `M2` reconstruction, an initial `48`-byte `prefix_bytes` field truncated the `66`-byte loop body before `ret`, causing a silent total failure (`0/6`, run 12 `c5_recon_m2_v1_trunc48`). Expanding the probe prefix buffer to `128` bytes (with fail-closed `rc=65` overflow rejection) immediately turned `M2` from `0/6` to `6/6` (`24/24`). Because Phase 1 Pure-OM-2 sorting functions span nested loops exceeding `128` bytes (`200..900+` bytes), `OMPT01` encodes `guardrail_code=5, guardrail_param=1024` (`GR_MIN_PREFIX_HORIZON_BYTES`) as a hard Wave 2 requirement.

---

### `PAT-006`: Total-Score Masking of Operator Collapse (Step 6 Sealed Discovery)

**What this unlocks:** Closes a dangerous evaluation loophole that would otherwise let broken models slip past automated promotion gates. Never trust a headline accuracy total alone: a destructive edit can score the exact same aggregate total as an intact baseline by breaking a contrast task while accidentally flipping a failure-mode task through brute-force token over-firing.

**Concrete mechanism:** On the independent 28-prompt Step 6 unseen sealed partition (`M0C-STEP6-SEALED-RECEIPT.md`), three models posted the **exact same headline score of `22/28`**, yet one of them suffered catastrophic contrast collapse:

| Step 6 Sealed Model | Headline Total /28 | `M1_arm1` /6 | `M1_arm2` /6 | `Arm3_xor` /6 (Contrast) | `M2_cnt` /5 | `Ret_cut` /5 | Honest Mechanistic Verdict |
|---|---:|---:|---:|---:|---:|---:|---|
| `c5_frozen_A` (Intact Baseline) | **`22/28`** | `6/6` | `0/6` | **`6/6`** | `5/5` | `5/5` | Baseline reference |
| `c5_comp_naive` (`mode=0`) | **`22/28`** (TIE!) | `6/6` | **`6/6`** (+6 false!) | **`0/6` DESTROYED** (-6!) | `5/5` | `5/5` | **MASKED COLLAPSE** (brute-force `AND` overwrote `XOR`) |
| `c5_comp_omia` (`mode=1`) | **`22/28`** | `6/6` | `0/6` | **`6/6` PRESERVED** | `5/5` | `5/5` | **CLEAN RECOVERY** (exact bit-for-bit verdict parity with `c5_recon_m1` & `c5_recon_m2`) |

- **Active `OMPT01` Guardrail (`gr_code=6, gr_param=1`):** Every `OMGN01` generation promotion and Phase 1/2/5 evaluation gate MUST require per-arm contrast retention (`Arm3_xor` and near-neighbor witness controls `>=` baseline), rejecting aggregate-only total score passes.
- **Negative control:** When `build/pattern_miner` parses a clean Step 6 summary where `Arm3_xor` is preserved (`6/6`), `PAT-006` mechanically returns `NOT_DETECTED`.

---

## Additional Novel Patterns Uncovered Directly From Raw Data (`PAT-007` through `PAT-009` + Lineage Findings)

### `PAT-007`: Distributivity Blindness / Syntactic-AST Distance Dominance

**What this unlocks:** Reveals *why* neural code models fail algebraic equivalence (`PAT-001`): the residual stream organizes prompts primarily by AST/token complexity rather than mathematical equivalence.

**Concrete mechanism:** Across **all `8/8` deep layers** (`d9, d17, d18, d19`) in both `C5` and `C3` (and even at `d1`, `10/10` total), `cos(A1, A3)` is strictly HIGHER than `cos(A1, A2)` (`C5 d19`: `0.735 > 0.681`, `+0.054`; `C3 d19`: `0.847 > 0.746`, `+0.101`). Arm 1 `(a XOR b) AND m` and Arm 3 `a XOR (b AND m)` disagree on **both** mathematical meaning AND outermost operator, yet share a 2-operator AST shape (1 `XOR`, 1 `AND`, 1 literal `m`), whereas Arm 2 `(a AND m) XOR (b AND m)` has identical meaning across all `2^128` inputs but requires a 3-operator distributed AST (2 `AND`s, 1 `XOR`, 2 literals `m`). Syntactic AST distance dominates residual geometry over algebraic distributivity.

---

### `PAT-008`: Superadditive Dual-Ablation Margin-Wall Cliff

**What this unlocks:** Explains why safe single-mechanism edits can unexpectedly crack an unrelated retention control when combined, proving that multi-mechanism ablation collateral is nonlinear and must be budgeted conservatively.

**Concrete mechanism:** Individual ablations stayed near the safe side of `mask_outer_xor`'s redundancy cliff, but taking their union pushed residual margins over the cliff:
- **Open-dev (`m0c_atlas_dump.tsv`):** `c5_dmg_m1` (`d2=0, flips=0`) + `c5_dmg_m2` (`d2=111, flips=2`) predict additive sum `d2=111, flips=2`, yet `c5_dmg_both` (`171` locked = union sharing only `3` neurons `885, 2369, 3515`) jumped to `d2=250, flips=3` (`+139m` superadditive excess, breaking `d-14` `ret xor xor a and b 79 85`).
- **Step 6 unseen sealed (`CONFIRMED`, `+3` excess flips):** `c5_dmg_m1` dropped `Arm3_xor` by `2` (`6 -> 4`), `c5_dmg_m2` dropped `Arm3_xor` by `0` (`6 -> 6`), yet `c5_dmg_both` dropped `Arm3_xor` by **`5`** (`6 -> 1`), exceeding the additive sum `2 + 0 = 2` by **`+3` superadditive collateral flips**.

---

### `PAT-009`: Training-Stage Phrasing Stabilization Without Meaning Invariance (`C3 -> C5`)

**What this unlocks:** Warns against assuming that scaling training from smaller/earlier checkpoints to larger models automatically yields semantic meaning representations.

**Concrete mechanism:** Comparing `C3` (`N3612`) to `C5` (`N1229`) shows massive surface stabilization: `phrase_shift_milli` collapses **`6.15x`** (`3403 -> 553`), and Arm 3c swap leakage drops **`5.04x`** (`3.446 -> 0.684`, and native `C3` phrasing volatility explains why `C3` scored `2/6` on short dev `array_count` vs `5/5` on sealed `view ulong 8` phrasings). Yet `C5` STILL exhibits `+0.074` operator-over-meaning residual clustering at `d19`, `swap_shift_milli` slightly rises (`772 -> 920`), and `M1_arm2` remains `0/6` on Step 6 sealed. Training cured surface phrasing noise without creating algebraic equivalence.

---

### Companion Cross-Checkpoint Lineage Finding (Baseline & Physical Support Audit)

Direct read-only inspection of `0c/exp/omum/{m1_locked.txt,c4_m1_locked.txt}` and `0c/baseline_probe/{c3,c4,c5}/score.txt` surfaced two additional structural facts anchoring Phases 1 through 5:

1. **Physical Neuron-Slot Conservation (`C4 -> C5`):** `47` of `63` (`74.6%`) causal `M1` neurons in `C4` are the **exact same physical neuron indices** in `C5` (`47/68 = 69.1%` of `C5`, Jaccard `0.5595`, with identical top-2 neurons `N17` and `N1486`). By contrast, `C5 M1` vs `C5 M2` share only `3` of `171` neurons (`885, 2369, 3515`, Jaccard `0.0175`).
2. **Unconstrained Training Causes Silent Regression (`C4 -> C5` `p-11 offset`):** In `baseline_probe`, advancing from `C4` (`12/16`: `12/12` atomic, `0/4` chained) to `C5` (`15/16`: `11/12` atomic, `4/4` chained) unlocked `0/4 -> 4/4` chained composition while silently breaking `p-11 offset` (`C4`: `ret add mul a 31 19` PASS -> `C5`: `ret add mul a 11 19` WRONG). This empirically proves why `OMGN01`'s monotonic zero-regression ratchet is necessary even on clean training runs.
3. **IEEE-754 `f64` Single-Neuron Bit-Change Fingerprint (`44.0%` to `44.5%`):** Across all six verified 1-neuron writes (`Z5P` `58,140`, `Z3P` `58,302`, `recon_m1` `57,861`, `recon_m2` `58,115`, `transfer_c4_m1` `57,790`, `transfer_c3_m2` `57,723` out of `131,072` catalogued bits), every single write flips `44.04%` to `44.48%` of bits (`~28.3` bits per `64`-bit float: `~26` mantissa + `0.5` sign + `~1.8` clustered exponent bits).

---

## Causal Pattern Graph Packed in `OMPT01` (`10` Directed Edges)

`docs/evidence/patterns.ompt01` encodes `10` verified causal edges (`kind`: `1=CAUSES`, `2=MITIGATED_BY`, `3=PREDICTS`, `4=CONSTRAINS_PHASE`):

| Src | Edge Kind | Dst | Weight (`milli`) | Mechanistic Link |
|---|---|---|---:|---|
| `PAT-001` | `CAUSES` | `PAT-007` | `85` | Operator-first residual geometry induces distributivity blindness across AST-distinct equivalents |
| `PAT-007` | `PREDICTS` | `PAT-001` | `78` | Syntactic AST distance dominance predicts Arm 1 -> Arm 2 collapse on new models |
| `PAT-009` | `PREDICTS` | `PAT-001` | `6153` | Training phrasing stabilization (`6.15x`) does not predict meaning-first convergence |
| `PAT-002` | `CAUSES` | `PAT-008` | `988` | High local redundancy (`98.8%`) masks margin depletion until dual ablation crosses the cliff |
| `PAT-003` | `CAUSES` | `PAT-004` | `842` | Shared-spine residual coupling drives non-additive collision during naive composition |
| `PAT-004` | `MITIGATED_BY` | `PAT-003` | `740` | `OMIA01` zero-leakage orthogonalization (`74%` MAE drop) isolates cross-talk while preserving spine reinforcement |
| `PAT-005` | `CONSTRAINS_PHASE` | `PAT-002` | `1024` | `>= 1024 B` prefix horizon floor constrains Phase 1 multi-line synthesis & compact neuron compression |
| `PAT-001` | `CAUSES` | `PAT-006` | `1000` | Outermost-operator over-firing drives Step 6 `c5_comp_naive` total-score masking (`Arm3_xor 0/6`, `M1_arm2 6/6`) |
| `PAT-004` | `MITIGATED_BY` | `PAT-006` | `740` | `OMIA01` zero-leakage orthogonalization (`c5_comp_omia`) eliminates masked operator collapse (`Arm3_xor 6/6`) |
| `PAT-008` | `MITIGATED_BY` | `PAT-004` | `139` | `OMIA01` atlas tracking & orthogonal composition guard against superadditive dual-ablation collateral |

---

## Pre-Registered Falsifiable Predictions for Wave 2 (Phase 1) & Wave 3 (Phase 2)

These predictions remain strictly `PRED_STATUS=PRE_REGISTERED` in `docs/evidence/patterns.ompt01` and `docs/evidence/patterns.tsv`, ready to grade mechanically via `build/pattern_miner check-pred` and `build/pattern_miner grade-ompt`:

1. **Phase 1 Sorting Synthesis (`Branch 1A_GUIDED` vs `Branch 1B_INDEPENDENT`):**
   - **`PAT-005` (`PHASE1:pat005_prefix_horizon_bytes >= 1024`):** Any multi-line Pure-OM-2 sorting synthesis using a `128`-byte probe prefix buffer will truncate before loop completion and fail closed; successful synthesis requires `>= 1024`-byte prefix horizons (`ompt_guardrail_param(5) == 1024`).
   - **`PAT-002` (Compression Bound):** Verified Phase 1 sorting candidates synthesized via weight-free contracts will compress into `<= 4` active decision neurons rather than requiring dense fine-tuning.
   - **`PAT-006` (Per-Case Contrast Retention):** No Phase 1 sorting candidate may pass on aggregate array score alone; every sealed edge class (empty, 1-element, reverse, duplicates, `uint64` boundaries, multiset permutation, tail-sentinel) must pass individually without trading one class against another.
2. **Phase 2 Bidirectional Causal Rosetta Stone (`C5 <-> Qwen3.6`, currently `verdict=NOT_RUN`):**
   - **`PAT-007` (`PHASE2:pat007_ast_over_meaning_milli > 0`):** In early-to-mid `Qwen3.6` layers, `cos(A1, A3)` will exceed `cos(A1, A2)` until higher algebraic-normalization layers separate distributive Boolean equivalence from 2-op vs 3-op AST complexity.
   - **`PAT-009` (`PHASE2:pat009_qwen_phrase_lt_c3 < 3403`):** Larger `Qwen3.6` will show strictly lower surface phrasing shift than `C3` (`3403m`), yet phrasing stability alone will not certify `MEANING_FIRST` without passing the 3-arm factorial gate (`Arm1 ~ Arm2 != Arm3`).
   - **`PAT-004` & `PAT-006`:** Naive multi-mechanism projection onto `Qwen3.6` or `C5` without `OMIA01` orthogonalization will cause contrast collapse; `OMIA01` calibration must beat both magnitude-matched random and channel-shuffled controls.

---

## Concrete Wave 2 Engineering Guardrails (Wired into `om/patterns_data.om`)

Phase 1 and Phase 2 tools link or query [`om/patterns_data.om`](../om/patterns_data.om) directly (zero parsing, zero heap, FIPS 180-4 SHA-256 self-verified):

1. **Enforce `ompt_guardrail_param(5) == 1024`:** Allocate `>= 1024 B` probe prefix buffers in Phase 1 multi-line synthesis; fail closed (`rc=65`) on any truncation.
2. **Enforce `ompt_guardrail_param(6) == 1` (`PAT-006` Gate):** Reject any benchmark, transfer, or `OMGN01` promotion verdict that checks only aggregate total score without per-arm contrast retention (`Arm3_xor` / near-neighbor witness parity `>=` baseline).
3. **Enforce `ompt_guardrail_param(4) == 1` (`PAT-004` Gate):** Disallow `mode=0` naive composition in production runs; mandate `OMIA01` disjoint silent slots + mutual ReLU cross-exclusion (`leak=0.000`) and walk-forward calibration tracking.
4. **Enforce `ompt_guardrail_param(1) == 3` (`PAT-001` Gate):** Include all 3 factorial arms plus swapped `(b, a)` Arm 3c exclusion cues in every semantic transfer probe.
5. **Enforce `ompt_guardrail_param(2) == 68` & `ompt_guardrail_param(8) == 171`:** Size single-mechanism ablation sweeps above `68` contrast neurons to clear the `>98%` redundancy wall, and flag cumulative multi-mechanism ablations against the superadditive margin cliff.

---

## Reproducible Verification Commands

```sh
# 1. Static strict audit on miner + exported native data module (CLEAN, rc=0)
timeout 60s ~/.local/bin/omega-inspector scan --strict om/pattern_miner.om --json
timeout 60s ~/.local/bin/omega-inspector scan --strict om/patterns_data.om --json

# 2. Full end-to-end test suite, negative controls, OMPT01 tamper & bit-exact parity
timeout 120s sh tests/test_patterns.sh

# 3. Receipt & Markdown lint (0 errors, 0 warnings, zero em/en dashes)
node ~/workspace/omega-harness/cli/dist/receipt-lint-cli.js all spec/OMPT01.md docs/PATTERNS.md
```
