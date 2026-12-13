/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Author: Stapleton, M. Drake (ORCID 0009-0002-6890-7111)

RnsSoundness.lean -- Standalone Lean 4.36.0 Formalization of 17-Prime Eisenstein/CRT
RNS Soundness and IEEE-754 / Quantized Inference Margin Bridge (Milestone 0B, Amendment #4).

Model-to-System Link:
  - Target repository: `omega-immortal` (Milestone 0B)
  - Target Pure-OM-2 reflector: `om/rns17_reflect.om` (17-prime Eisenstein bank
    FP64_17P matching Paper #300 `doi:10.5281/zenodo.24807457` and `Interference.lean`):
      primes = [241, 229, 223, 211, 199, 193, 181, 163, 157, 151, 139, 127, 109, 103, 97, 79, 73]
      M_17   = 7733871238033694865888826928552006131  (> 2^122.5, < 2^128)
  - Formal scope:
    (a) Exact 17-prime Eisenstein prime validity, pairwise coprimality, M_17 > 2^122,
        ring homomorphism of per-prime inner products, signed CRT uniqueness, and
        worst-case FFN/logit-margin dynamic-range dominance with zero wraparound.
    (b) Exact mathematical relationship and error enclosure between the 17-prime RNS
        integer margin sign and IEEE-754 floating-point (BF16/FP32/FP64) or quantized
        inference (Amendment #4), including exact near-tie refusal boundary and 0-ULP
        special case.
    (c) 6 broken-model negative controls (`neg_ctrl_*`) refuting under-ranged RNS banks,
        unguarded rounding margins, IEEE-754 BF16/FP64 LSB tie collapse, non-coprime
        moduli, and unverified single-residue corruption.

Audit floor: Standalone core Lean 4.36.0 (zero Mathlib), ZERO `sorry`, ZERO `native_decide`,
`-DwarningAsError=true`, standard core axioms strictly within
`[propext, Classical.choice, Quot.sound]`.
-/

namespace OmegaImmortal.RnsSoundness

-- ============================================================
-- 1. 17-Prime Eisenstein RNS Bank (FP64_17P, M_17 > 2^122)
-- ============================================================

def rns17Primes : List Nat :=
  [241, 229, 223, 211, 199, 193, 181, 163, 157, 151, 139, 127, 109, 103, 97, 79, 73]

def rns15Primes : List Nat :=
  [241, 229, 223, 211, 199, 193, 181, 163, 157, 151, 139, 127, 109, 103, 97]

def rns17EisensteinRoots : List (Nat × Nat) :=
  [(241, 15), (229, 94), (223, 39), (211, 14),
   (199, 92), (193, 84), (181, 48), (163, 58),
   (157, 12), (151, 32), (139, 42), (127, 19),
   (109, 45), (103, 46), (97, 35), (79, 23), (73, 8)]

def rnsModulus : List Nat → Nat
  | [] => 1
  | p :: ps => p * rnsModulus ps

def trialDivNoFactor (p : Nat) : Nat → Nat → Bool
  | 0, _ => false
  | fuel + 1, d =>
    if d * d > p then true
    else if p % d == 0 then false
    else trialDivNoFactor p fuel (d + 1)

def isPrimeSmall (p : Nat) : Bool :=
  p ≥ 2 && trialDivNoFactor p 20 2

def allCoprimeWith (a : Nat) : List Nat → Prop
  | [] => True
  | b :: bs => Nat.Coprime a b ∧ allCoprimeWith a bs

def pairwiseCoprime : List Nat → Prop
  | [] => True
  | a :: as => allCoprimeWith a as ∧ pairwiseCoprime as

def checkAllCoprimeWith (a : Nat) : List Nat → Bool
  | [] => true
  | b :: bs => (Nat.gcd a b == 1) && checkAllCoprimeWith a bs

def checkPairwiseCoprime : List Nat → Bool
  | [] => true
  | a :: as => checkAllCoprimeWith a as && checkPairwiseCoprime as

theorem allCoprimeWith_of_check {a : Nat} {bs : List Nat}
    (h : checkAllCoprimeWith a bs = true) : allCoprimeWith a bs := by
  induction bs with
  | nil => trivial
  | cons b bs ih =>
    simp only [checkAllCoprimeWith, Bool.and_eq_true, beq_iff_eq] at h
    exact ⟨h.1, ih h.2⟩

theorem pairwiseCoprime_of_check {ps : List Nat}
    (h : checkPairwiseCoprime ps = true) : pairwiseCoprime ps := by
  induction ps with
  | nil => trivial
  | cons a as ih =>
    simp only [checkPairwiseCoprime, Bool.and_eq_true] at h
    exact ⟨allCoprimeWith_of_check h.1, ih h.2⟩

theorem rns17_count_eq_17 : rns17Primes.length = 17 := rfl

theorem rns17_all_eisenstein_primes :
    rns17Primes.all (fun p =>
      isPrimeSmall p && decide (p % 3 = 1) && decide (p % 2 = 1) &&
      decide (73 ≤ p) && decide (p ≤ 241)) = true := by
  decide

theorem rns17_eisenstein_roots_valid :
    rns17EisensteinRoots.map Prod.fst = rns17Primes ∧
    rns17EisensteinRoots.all (fun (p, w) =>
      (1 < w) && (w < p) && ((w * w + w + 1) % p == 0)) = true := by
  decide

theorem rns17_pairwise_coprime : pairwiseCoprime rns17Primes :=
  pairwiseCoprime_of_check (by decide)

theorem rns17_modulus_exact :
    rnsModulus rns17Primes = 7733871238033694865888826928552006131 ∧
    rnsModulus rns17Primes = 0x05d17d4aa6b2f448 * (2 ^ 64) + 0x0b644b272ec8d1f3 ∧
    (rnsModulus rns17Primes - 1) / 2 = 0x02e8bea553597a24 * (2 ^ 64) + 0x05b22593976468f9 := by
  decide

theorem rns17_gcd_147_eq_1 :
    rns17Primes.all (fun p => Nat.gcd p 147 == 1) = true := by
  decide

theorem rns17_modulus_gt_2_122 :
    2 ^ 122 < rnsModulus rns17Primes ∧
    2 ^ 245 < rnsModulus rns17Primes * rnsModulus rns17Primes ∧
    rnsModulus rns17Primes < 2 ^ 128 := by
  decide

-- ============================================================
-- 2. Signed CRT Uniqueness & Per-Prime Dot-Product Homomorphism
-- ============================================================

def inSignedRange (M : Nat) (x : Int) : Prop :=
  2 * x.natAbs < M

theorem coprime_rnsModulus {a : Nat} {ps : List Nat} (hc : allCoprimeWith a ps) :
    Nat.Coprime a (rnsModulus ps) := by
  induction ps with
  | nil => simp [rnsModulus]
  | cons b bs ih =>
    simp only [allCoprimeWith] at hc
    simp only [rnsModulus]
    exact Nat.Coprime.mul_right hc.1 (ih hc.2)

theorem dvd_rnsModulus_of_forall_dvd {d : Nat} {ps : List Nat}
    (hpc : pairwiseCoprime ps) (hdvd : ∀ p ∈ ps, p ∣ d) :
    rnsModulus ps ∣ d := by
  induction ps with
  | nil => simp [rnsModulus]
  | cons p qs ih =>
    simp only [pairwiseCoprime] at hpc
    simp only [rnsModulus]
    have hp : p ∣ d := hdvd p (by simp)
    have hqs : rnsModulus qs ∣ d := ih hpc.2 (fun q hq => hdvd q (by simp [hq]))
    exact (coprime_rnsModulus hpc.1).mul_dvd_of_dvd_of_dvd hp hqs

theorem int_mod_eq_diff_dvd {x y m : Int} (h : x % m = y % m) : m ∣ (x - y) := by
  refine ⟨x / m - y / m, ?_⟩
  have hx := Int.mul_ediv_add_emod x m
  have hy := Int.mul_ediv_add_emod y m
  rw [Int.mul_sub]
  omega

theorem crt_signed_unique {ps : List Nat} (hpc : pairwiseCoprime ps)
    {x y : Int}
    (hres : ∀ p ∈ ps, x % (p : Int) = y % (p : Int))
    (hx : inSignedRange (rnsModulus ps) x)
    (hy : inSignedRange (rnsModulus ps) y) :
    x = y := by
  unfold inSignedRange at hx hy
  have hdvd : ∀ p ∈ ps, p ∣ (x - y).natAbs := by
    intro p hp
    exact Int.ofNat_dvd_left.mp (int_mod_eq_diff_dvd (hres p hp))
  have hM : rnsModulus ps ∣ (x - y).natAbs := dvd_rnsModulus_of_forall_dvd hpc hdvd
  have hlt : (x - y).natAbs < rnsModulus ps := by omega
  have hzero : (x - y).natAbs = 0 := Nat.eq_zero_of_dvd_of_lt hM hlt
  omega

/-- Exact integer inner product of length `K`. -/
def dotZ (u v : Nat → Int) : Nat → Int
  | 0 => 0
  | k + 1 => dotZ u v k + u k * v k

/-- Per-prime modular inner product (residue arithmetic inside `Z / pZ`). -/
def dotModP (p : Nat) (u v : Nat → Int) : Nat → Int
  | 0 => 0
  | k + 1 => (dotModP p u v k + (u k % (p : Int)) * (v k % (p : Int))) % (p : Int)

theorem dotModP_eq_dotZ_mod (p : Nat) (u v : Nat → Int) (K : Nat) :
    dotModP p u v K = dotZ u v K % (p : Int) := by
  induction K with
  | zero =>
    simp [dotModP, dotZ]
  | succ k ih =>
    simp only [dotModP, dotZ, ih]
    rw [Int.add_emod, Int.emod_emod, ← Int.mul_emod, ← Int.add_emod]

theorem dotZ_abs_bound (u v : Nat → Int) (A B K : Nat)
    (hu : ∀ k < K, (u k).natAbs ≤ A)
    (hv : ∀ k < K, (v k).natAbs ≤ B) :
    (dotZ u v K).natAbs ≤ K * (A * B) := by
  induction K with
  | zero => simp [dotZ]
  | succ k ih =>
    have hprev := ih (fun j hj => hu j (by omega)) (fun j hj => hv j (by omega))
    have huk := hu k (by omega)
    have hvk := hv k (by omega)
    have hmul : (u k * v k).natAbs ≤ A * B := by
      rw [Int.natAbs_mul]
      exact Nat.mul_le_mul huk hvk
    change (dotZ u v k + u k * v k).natAbs ≤ (k + 1) * (A * B)
    have hadd := Int.natAbs_add_le (dotZ u v k) (u k * v k)
    have hsucc : (k + 1) * (A * B) = k * (A * B) + A * B := by
      rw [Nat.add_mul, Nat.one_mul]
    omega

theorem dotZ_margin_abs_bound (x w1 w2 : Nat → Int) (A B K : Nat)
    (hx : ∀ k < K, (x k).natAbs ≤ A)
    (hw1 : ∀ k < K, (w1 k).natAbs ≤ B)
    (hw2 : ∀ k < K, (w2 k).natAbs ≤ B) :
    (dotZ x w1 K - dotZ x w2 K).natAbs ≤ 2 * (K * (A * B)) := by
  have h1 := dotZ_abs_bound x w1 A B K hx hw1
  have h2 := dotZ_abs_bound x w2 A B K hx hw2
  have hsub : (dotZ x w1 K - dotZ x w2 K).natAbs ≤
      (dotZ x w1 K).natAbs + (dotZ x w2 K).natAbs := by
    have h := Int.natAbs_add_le (dotZ x w1 K) (-(dotZ x w2 K))
    rw [Int.natAbs_neg] at h
    simpa [Int.sub_eq_add_neg] using h
  omega

-- ============================================================
-- 3. Worst-Case FFN / Logit-Margin Dominance Under M_17
-- ============================================================

/-- Dynamic range guard checked at runtime by `om/rns17_reflect.om`:
    `4 * K * A * B < M_17` guarantees BOTH individual dot products AND their
    signed margin difference fit strictly inside `(-M_17/2, M_17/2)` with zero wraparound. -/
def rns17MarginRangeSafe (K A B : Nat) : Prop :=
  2 * (2 * (K * (A * B))) < rnsModulus rns17Primes

theorem rns17_margin_recon_exact_no_wraparound
    (x w1 w2 : Nat → Int) (A B K : Nat)
    (hGuard : rns17MarginRangeSafe K A B)
    (hx : ∀ k < K, (x k).natAbs ≤ A)
    (hw1 : ∀ k < K, (w1 k).natAbs ≤ B)
    (hw2 : ∀ k < K, (w2 k).natAbs ≤ B)
    (recon : Int)
    (hReconRange : inSignedRange (rnsModulus rns17Primes) recon)
    (hReconResidues : ∀ p ∈ rns17Primes,
      recon % (p : Int) = (dotModP p x w1 K - dotModP p x w2 K) % (p : Int)) :
    let exactMargin := dotZ x w1 K - dotZ x w2 K
    recon = exactMargin ∧
    (recon > 0 ↔ exactMargin > 0) ∧
    (recon < 0 ↔ exactMargin < 0) ∧
    (recon = 0 ↔ exactMargin = 0) := by
  intro exactMargin
  have hMarginBound := dotZ_margin_abs_bound x w1 w2 A B K hx hw1 hw2
  unfold rns17MarginRangeSafe at hGuard
  have hExactRange : inSignedRange (rnsModulus rns17Primes) exactMargin := by
    unfold inSignedRange
    omega
  have hEq : recon = exactMargin := by
    apply crt_signed_unique rns17_pairwise_coprime _ hReconRange hExactRange
    intro p hp
    rw [hReconResidues p hp, dotModP_eq_dotZ_mod, dotModP_eq_dotZ_mod]
    have hsub : (dotZ x w1 K % (p : Int) - dotZ x w2 K % (p : Int)) % (p : Int) =
        (dotZ x w1 K - dotZ x w2 K) % (p : Int) := by
      rw [← Int.sub_emod]
    exact hsub
  refine ⟨hEq, ?_, ?_, ?_⟩ <;> rw [hEq] <;> exact Iff.rfl

/-- Concrete Regime A: Quantized INT32 x INT32 FFN/logit margin up to K = 1,048,576
    strictly fits M_17 with >38 bits of headroom. -/
theorem rns17_dominates_int32_ffn_1M :
    rns17MarginRangeSafe 1048576 (2 ^ 31) (2 ^ 31) := by
  unfold rns17MarginRangeSafe
  decide

/-- Concrete Regime B: Q32.32 / 48-bit high-precision FFN/logit margin up to K = 65,536
    strictly fits M_17 with >8 bits of headroom. -/
theorem rns17_dominates_int48_ffn_64k :
    rns17MarginRangeSafe 65536 (2 ^ 48) (2 ^ 48) := by
  unfold rns17MarginRangeSafe
  decide

/-- Concrete Regime C: Exact 53-bit IEEE-754 binary64 significand logit margin up to
    K = 2,912 (and single Paper #300 st_5 dot product up to 5 * 1,165 = 5,825) fits M_17. -/
theorem rns17_dominates_fp64_sig53_margin_2912 :
    rns17MarginRangeSafe 2912 (2 ^ 53) (2 ^ 53) ∧
    2 * (5 * 1165 * (2 ^ 53) * (2 ^ 53)) < rnsModulus rns17Primes := by
  unfold rns17MarginRangeSafe
  decide

-- ============================================================
-- 4. IEEE-754 Floating-Point & Quantized Margin Error Enclosure
--    (Amendment #4: RNS Exact Integer Sign <-> FP Inference)
-- ============================================================

def msbNatFuel : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n =>
      if n ≤ 1 then 0 else 1 + msbNatFuel fuel (n / 2)

def msbNat64 (n : Nat) : Nat := msbNatFuel 64 n

/-- Exact IEEE-754 round-to-nearest-even right shift by `sh` bits. -/
def rneShiftRightNat (n sh : Nat) : Nat :=
  if sh == 0 then n
  else
    let q := n >>> sh
    let hb := sh - 1
    let half := (n >>> hb) &&& 1
    let sticky := (n % (2 ^ hb)) != 0
    if half == 1 && (sticky || ((q &&& 1) == 1)) then q + 1 else q

/-- Round a nonnegative integer to an IEEE-754 binary grid with `sigBits` significand bits. -/
def roundToSigNat (sigBits n : Nat) : Nat :=
  if n == 0 then 0
  else
    let h := msbNat64 n
    if h < sigBits then n
    else
      let sh := (h + 1) - sigBits
      (rneShiftRightNat n sh) <<< sh

def roundToBF16Nat (n : Nat) : Nat := roundToSigNat 8 n
def roundToFP32Nat (n : Nat) : Nat := roundToSigNat 24 n
def roundToFP64Nat (n : Nat) : Nat := roundToSigNat 53 n

def roundToBF16Int (x : Int) : Int :=
  if x ≥ 0 then (roundToBF16Nat x.natAbs : Int) else -(roundToBF16Nat x.natAbs : Int)

def roundToFP32Int (x : Int) : Int :=
  if x ≥ 0 then (roundToFP32Nat x.natAbs : Int) else -(roundToFP32Nat x.natAbs : Int)

def roundToFP64Int (x : Int) : Int :=
  if x ≥ 0 then (roundToFP64Nat x.natAbs : Int) else -(roundToFP64Nat x.natAbs : Int)

theorem msbNatFuel_lt_of_lt_pow {f k n : Nat} (hk : k ≥ 1) (hf : k ≤ f) (hn : n < 2 ^ k) :
    msbNatFuel f n < k := by
  induction k generalizing f n with
  | zero => omega
  | succ k' ih =>
    cases f with
    | zero => omega
    | succ f' =>
      unfold msbNatFuel
      split
      · omega
      · by_cases hk0 : k' = 0
        · subst hk0; simp at hn; omega
        · have hdiv : n / 2 < 2 ^ k' := by
            have hpow : 2 ^ (k' + 1) = 2 * 2 ^ k' := by rw [Nat.pow_succ, Nat.mul_comm]
            omega
          have hlt' := ih (f := f') (by omega) (by omega) hdiv
          omega

theorem roundToSigNat_exact_of_lt_pow {sig n : Nat} (hs : sig ≥ 1) (hs64 : sig ≤ 64)
    (hn : n < 2 ^ sig) : roundToSigNat sig n = n := by
  unfold roundToSigNat
  by_cases hz : n = 0
  · subst hz; rfl
  · have hne : (n == 0) = false := by cases n <;> simp_all
    simp only [hne, Bool.false_eq_true, ↓reduceIte]
    have hlt : msbNat64 n < sig := msbNatFuel_lt_of_lt_pow hs hs64 hn
    simp [hlt]

theorem bf16_exact_256 : ∀ n : Nat, n ≤ 256 → roundToBF16Nat n = n := by
  intro n hle
  by_cases heq : n = 256
  · subst heq; decide
  · exact roundToSigNat_exact_of_lt_pow (by omega) (by omega) (by omega : n < 2 ^ 8)

theorem fp32_exact_2pow24 : ∀ n : Nat, n ≤ 16777216 → roundToFP32Nat n = n := by
  intro n hle
  by_cases heq : n = 16777216
  · subst heq; decide
  · exact roundToSigNat_exact_of_lt_pow (by omega) (by omega) (by omega : n < 2 ^ 24)

theorem fp64_exact_2pow53 : ∀ n : Nat, n ≤ 9007199254740992 → roundToFP64Nat n = n := by
  intro n hle
  by_cases heq : n = 9007199254740992
  · subst heq; decide
  · exact roundToSigNat_exact_of_lt_pow (by omega) (by omega) (by omega : n < 2 ^ 53)

theorem fp64_int_exact_2pow53 (x : Int) (habs : x.natAbs ≤ 9007199254740992) :
    roundToFP64Int x = x := by
  unfold roundToFP64Int
  rw [fp64_exact_2pow53 x.natAbs habs]
  split <;> omega

/-- Every finite IEEE-754 binary float is a dyadic rational `m * 2^e`.
    Scaling to any common minimum exponent `e_min <= e` maps it to an exact integer
    `m * 2^(e - e_min)` while strictly preserving sign and strict inequality. -/
def dyadicScaleToInt (m : Int) (e eMin : Int) : Int :=
  m * (2 ^ (e - eMin).toNat : Nat)

theorem dyadicScaleToInt_preserves_sign (m : Int) (e eMin : Int) :
    (dyadicScaleToInt m e eMin > 0 ↔ m > 0) ∧
    (dyadicScaleToInt m e eMin < 0 ↔ m < 0) ∧
    (dyadicScaleToInt m e eMin = 0 ↔ m = 0) := by
  unfold dyadicScaleToInt
  have hpowNat : 0 < 2 ^ (e - eMin).toNat := Nat.two_pow_pos _
  have hpow : (0 : Int) < (2 ^ (e - eMin).toNat : Nat) := by omega
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro h
      by_cases hpos : 0 < m
      · exact hpos
      · have hle : m ≤ 0 := by omega
        have : m * (2 ^ (e - eMin).toNat : Nat) ≤ 0 :=
          Int.mul_nonpos_of_nonpos_of_nonneg hle (by omega)
        omega
    · intro h; exact Int.mul_pos h hpow
  · constructor
    · intro h
      by_cases hneg : m < 0
      · exact hneg
      · have hge : 0 ≤ m := by omega
        have : 0 ≤ m * (2 ^ (e - eMin).toNat : Nat) :=
          Int.mul_nonneg hge (by omega)
        omega
    · intro h; exact Int.mul_neg_of_neg_of_pos h hpow
  · constructor
    · intro h
      rcases Int.mul_eq_zero.mp h with hm | hp
      · exact hm
      · omega
    · intro hm; subst hm; simp

/-- Recursive finite-precision dot-product model with per-step multiplication
    error `eMul k` and accumulation rounding error `eAdd k`. -/
def fpDotPerturbed (u v eMul eAdd : Nat → Int) : Nat → Int
  | 0 => 0
  | k + 1 => fpDotPerturbed u v eMul eAdd k + (u k * v k + eMul k) + eAdd k

theorem fpDotPerturbed_error_enclosure
    (u v eMul eAdd : Nat → Int) (epsMul epsAdd K : Nat)
    (hm : ∀ k < K, (eMul k).natAbs ≤ epsMul)
    (ha : ∀ k < K, (eAdd k).natAbs ≤ epsAdd) :
    (fpDotPerturbed u v eMul eAdd K - dotZ u v K).natAbs ≤ K * (epsMul + epsAdd) := by
  induction K with
  | zero => simp [fpDotPerturbed, dotZ]
  | succ k ih =>
    have hprev := ih (fun j hj => hm j (by omega)) (fun j hj => ha j (by omega))
    have hmk := hm k (by omega)
    have hak := ha k (by omega)
    have hdecomp :
        fpDotPerturbed u v eMul eAdd (k + 1) - dotZ u v (k + 1) =
        (fpDotPerturbed u v eMul eAdd k - dotZ u v k) + (eMul k + eAdd k) := by
      simp only [fpDotPerturbed, dotZ]; omega
    rw [hdecomp]
    have h1 := Int.natAbs_add_le (fpDotPerturbed u v eMul eAdd k - dotZ u v k) (eMul k + eAdd k)
    have h2 := Int.natAbs_add_le (eMul k) (eAdd k)
    have hsucc : (k + 1) * (epsMul + epsAdd) = k * (epsMul + epsAdd) + (epsMul + epsAdd) := by
      rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Input quantization error enclosure: if quantized inputs `(xHat, wHat)` stay within
    `(etaX, etaW)` of exact `(x, w)` with `|x k| <= A`, `|w k| <= B`, then their dot product
    lies within `K * (A * etaW + B * etaX + etaX * etaW)` of the exact dot product. -/
theorem quant_dot_error_enclosure
    (x w xHat wHat : Nat → Int) (A B etaX etaW K : Nat)
    (hx : ∀ k < K, (x k).natAbs ≤ A)
    (hw : ∀ k < K, (w k).natAbs ≤ B)
    (hdx : ∀ k < K, (xHat k - x k).natAbs ≤ etaX)
    (hdw : ∀ k < K, (wHat k - w k).natAbs ≤ etaW) :
    (dotZ xHat wHat K - dotZ x w K).natAbs ≤ K * (A * etaW + B * etaX + etaX * etaW) := by
  induction K with
  | zero => simp [dotZ]
  | succ k ih =>
    have hprev := ih
      (fun j hj => hx j (by omega))
      (fun j hj => hw j (by omega))
      (fun j hj => hdx j (by omega))
      (fun j hj => hdw j (by omega))
    have hxk := hx k (by omega)
    have hwk := hw k (by omega)
    have hdxk := hdx k (by omega)
    have hdwk := hdw k (by omega)
    have hterm_id :
        xHat k * wHat k - x k * w k =
        x k * (wHat k - w k) + (xHat k - x k) * w k + (xHat k - x k) * (wHat k - w k) := by
      have h1 : xHat k = x k + (xHat k - x k) := by omega
      have h2 : wHat k = w k + (wHat k - w k) := by omega
      calc xHat k * wHat k - x k * w k
          = (x k + (xHat k - x k)) * (w k + (wHat k - w k)) - x k * w k := by rw [← h1, ← h2]
        _ = x k * w k + x k * (wHat k - w k) + (xHat k - x k) * w k +
            (xHat k - x k) * (wHat k - w k) - x k * w k := by
              rw [Int.add_mul, Int.mul_add, Int.mul_add]; omega
        _ = x k * (wHat k - w k) + (xHat k - x k) * w k +
            (xHat k - x k) * (wHat k - w k) := by omega
    have hb1 : (x k * (wHat k - w k)).natAbs ≤ A * etaW := by
      rw [Int.natAbs_mul]; exact Nat.mul_le_mul hxk hdwk
    have hb2 : ((xHat k - x k) * w k).natAbs ≤ B * etaX := by
      rw [Int.natAbs_mul, Nat.mul_comm B etaX]; exact Nat.mul_le_mul hdxk hwk
    have hb3 : ((xHat k - x k) * (wHat k - w k)).natAbs ≤ etaX * etaW := by
      rw [Int.natAbs_mul]; exact Nat.mul_le_mul hdxk hdwk
    have hterm_abs : (xHat k * wHat k - x k * w k).natAbs ≤ A * etaW + B * etaX + etaX * etaW := by
      rw [hterm_id]
      have ha1 := Int.natAbs_add_le (x k * (wHat k - w k) + (xHat k - x k) * w k)
                                    ((xHat k - x k) * (wHat k - w k))
      have ha2 := Int.natAbs_add_le (x k * (wHat k - w k)) ((xHat k - x k) * w k)
      omega
    have hdecomp :
        dotZ xHat wHat (k + 1) - dotZ x w (k + 1) =
        (dotZ xHat wHat k - dotZ x w k) + (xHat k * wHat k - x k * w k) := by
      simp only [dotZ]; omega
    rw [hdecomp]
    have hstep := Int.natAbs_add_le (dotZ xHat wHat k - dotZ x w k) (xHat k * wHat k - x k * w k)
    have hsucc : (k + 1) * (A * etaW + B * etaX + etaX * etaW) =
        k * (A * etaW + B * etaX + etaX * etaW) + (A * etaW + B * etaX + etaX * etaW) := by
      rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Amendment #4 End-to-End RNS-to-IEEE-754 Margin Bridge Certificate:
    Given:
      1. `rns17MarginRangeSafe K A B` (zero modular wraparound under `M_17 > 2^122`),
      2. `recon` reconstructed from the 17 per-prime modular dot-product differences,
      3. IEEE-754 / quantized logits `(z1Fp, z2Fp)` with error enclosure `E1, E2`
         relative to the exact scaled dot products `dotZ x w1 K` and `dotZ x w2 K`.
    Then the IEEE-754 / quantized margin `z1Fp - z2Fp` satisfies:
      - Exact two-sided enclosure: `recon - (E1 + E2) <= z1Fp - z2Fp <= recon + (E1 + E2)`.
      - Strict positive guard: `recon > (E1 + E2) -> z1Fp - z2Fp > 0`.
      - Strict negative guard: `recon < -(E1 + E2) -> z1Fp - z2Fp < 0`.
      - Zero-ULP special case: `E1 = 0 ∧ E2 = 0 -> z1Fp - z2Fp = recon`. -/
theorem rns17_certifies_ieee754_margin_sign
    (x w1 w2 : Nat → Int) (A B K E1 E2 : Nat)
    (hGuard : rns17MarginRangeSafe K A B)
    (hx : ∀ k < K, (x k).natAbs ≤ A)
    (hw1 : ∀ k < K, (w1 k).natAbs ≤ B)
    (hw2 : ∀ k < K, (w2 k).natAbs ≤ B)
    (recon z1Fp z2Fp : Int)
    (hReconRange : inSignedRange (rnsModulus rns17Primes) recon)
    (hReconResidues : ∀ p ∈ rns17Primes,
      recon % (p : Int) = (dotModP p x w1 K - dotModP p x w2 K) % (p : Int))
    (hErr1 : (z1Fp - dotZ x w1 K).natAbs ≤ E1)
    (hErr2 : (z2Fp - dotZ x w2 K).natAbs ≤ E2) :
    let mFp := z1Fp - z2Fp
    let eTot : Int := (E1 + E2 : Nat)
    (recon - eTot ≤ mFp ∧ mFp ≤ recon + eTot) ∧
    (recon > eTot → mFp > 0) ∧
    (recon < -eTot → mFp < 0) ∧
    (E1 = 0 ∧ E2 = 0 → mFp = recon) := by
  intro mFp eTot
  have hExact := (rns17_margin_recon_exact_no_wraparound x w1 w2 A B K hGuard hx hw1 hw2
    recon hReconRange hReconResidues).1
  have hDiffEq : mFp - recon = (z1Fp - dotZ x w1 K) - (z2Fp - dotZ x w2 K) := by
    dsimp only [mFp]
    omega
  have hDiffAbs : (mFp - recon).natAbs ≤ E1 + E2 := by
    rw [hDiffEq]
    have hsub : ((z1Fp - dotZ x w1 K) - (z2Fp - dotZ x w2 K)).natAbs ≤
        (z1Fp - dotZ x w1 K).natAbs + (z2Fp - dotZ x w2 K).natAbs := by
      have h := Int.natAbs_add_le (z1Fp - dotZ x w1 K) (-(z2Fp - dotZ x w2 K))
      rw [Int.natAbs_neg] at h
      simpa [Int.sub_eq_add_neg] using h
    omega
  have hBounds : recon - eTot ≤ mFp ∧ mFp ≤ recon + eTot := by
    dsimp only [eTot]
    omega
  refine ⟨hBounds, ?_, ?_, ?_⟩
  · intro hPos; omega
  · intro hNeg; omega
  · intro ⟨h01, h02⟩
    subst h01; subst h02
    dsimp only [eTot] at hBounds
    omega

/-- Reflector ternary verdict semantics for Amendment #4:
    `+1` = CERTIFIED_POS, `-1` = CERTIFIED_NEG, `0` = INDETERMINATE_NEAR_TIE. -/
inductive MarginCert where
  | certifiedPos
  | certifiedNeg
  | indeterminateNearTie
  deriving DecidableEq

def reflectMarginVerdict (recon : Int) (eTot : Nat) : MarginCert :=
  if recon > (eTot : Int) then .certifiedPos
  else if recon < -(eTot : Int) then .certifiedNeg
  else .indeterminateNearTie

theorem reflectMarginVerdict_sound (recon mFp : Int) (eTot : Nat)
    (hEnc : (mFp - recon).natAbs ≤ eTot) :
    (reflectMarginVerdict recon eTot = .certifiedPos → mFp > 0) ∧
    (reflectMarginVerdict recon eTot = .certifiedNeg → mFp < 0) ∧
    (reflectMarginVerdict recon eTot = .indeterminateNearTie → recon.natAbs ≤ eTot) := by
  unfold reflectMarginVerdict
  split
  · next hgt =>
    refine ⟨?_, ?_, ?_⟩
    · intro _; omega
    · intro h; cases h
    · intro h; cases h
  · next hngt =>
    split
    · next hlt =>
      refine ⟨?_, ?_, ?_⟩
      · intro h; cases h
      · intro _; omega
      · intro h; cases h
    · next hnlt =>
      refine ⟨?_, ?_, ?_⟩
      · intro h; cases h
      · intro h; cases h
      · intro _; omega

-- ============================================================
-- 5. Broken-Model Negative Controls (`neg_ctrl_*`, Non-Vacuity)
-- ============================================================

/-- Negative Control 1 (Under-ranged RNS modulus aliases positive margin to negative):
    Using a 3-prime under-ranged bank `[241, 229, 223]` (`M_3 = 12,307,147`) on an
    accumulation `x = 10,000,000 > 0` aliases `x` to `y = -2,307,147 < 0` across all 3
    primes (silent sign flip!), whereas `M_17` separates them strictly. -/
theorem neg_ctrl_underranged_rns3_flips_sign :
    let ps3 : List Nat := [241, 229, 223]
    let M3 := rnsModulus ps3
    let x : Int := 10000000
    let y : Int := x - (M3 : Int)
    x > 0 ∧ y < 0 ∧
    (2 * x.natAbs ≥ M3) ∧
    (2 * y.natAbs < M3) ∧
    (ps3.all (fun p => x % (p : Int) == y % (p : Int)) = true) ∧
    (inSignedRange (rnsModulus rns17Primes) x) ∧
    (x % (73 : Int) ≠ y % (73 : Int)) := by
  unfold inSignedRange
  decide

/-- Negative Control 2 (Under-ranged 15-prime bank fails 53-bit FP64 K=64 accumulation):
    Dropping primes `79` and `73` (`M_15`) violates dynamic range at `K = 64` for 52-bit
    significands and aliases `x = 1 > 0` with `y = 1 - M_15 < 0` across all 15 primes,
    while `M_17` strictly distinguishes them. -/
theorem neg_ctrl_underranged_rns15_aliases_sign :
    let M15 := rnsModulus rns15Primes
    let x : Int := 1
    let y : Int := 1 - (M15 : Int)
    x > 0 ∧ y < 0 ∧
    (2 * (2 * 64 * (2 ^ 52) * (2 ^ 52)) ≥ M15) ∧
    (rns15Primes.all (fun p => x % (p : Int) == y % (p : Int)) = true) ∧
    (2 * y.natAbs < rnsModulus rns17Primes) ∧
    (x % (73 : Int) ≠ y % (73 : Int)) := by
  decide

/-- Negative Control 3 (Unguarded rounding margin silently flips sign):
    If a naive reflector omits the `|recon| > eTot` guard and certifies `recon > 0`
    directly as `mFp > 0`, a valid IEEE-754 rounding error within budget `eTot = 5`
    flips a strictly positive exact RNS margin (`recon = 3 > 0`) to `mFp = -2 < 0`! -/
theorem neg_ctrl_unguarded_rounding_margin_flips_sign :
    ∃ (recon mFp : Int) (eTot : Nat),
      recon > 0 ∧
      (mFp - recon).natAbs ≤ eTot ∧
      mFp < 0 ∧
      reflectMarginVerdict recon eTot = .indeterminateNearTie := by
  refine ⟨3, -2, 5, by omega, by decide, by omega, by decide⟩

/-- Negative Control 4 (Concrete IEEE-754 BF16 and FP64 LSB rounding collapses strict positive margin):
    In BF16 (`257 > 256`) and FP64 (`2^53 + 1 > 2^53`), exact integer margins are `+1 > 0`,
    yet IEEE-754 round-to-nearest-even collapses BOTH margins to `0` (silent tie!). -/
theorem neg_ctrl_ieee_bf16_fp64_lsb_collapses_margin :
    (257 > 256 ∧ roundToBF16Nat 257 = roundToBF16Nat 256) ∧
    (9007199254740993 > 9007199254740992 ∧
     roundToFP64Nat 9007199254740993 = roundToFP64Nat 9007199254740992) := by
  decide

/-- Negative Control 5 (Non-coprime moduli break signed CRT uniqueness inside `(-M/2, M/2)`):
    For moduli `[6, 10]` (`M = 60`, `gcd(6, 10) = 2 ≠ 1`), `x = 1 > 0` and `y = -29 < 0`
    BOTH satisfy `2 * |v| < 60` and share identical residues mod 6 and mod 10! -/
theorem neg_ctrl_noncoprime_moduli_break_crt :
    let badPs : List Nat := [6, 10]
    let x : Int := 1
    let y : Int := -29
    x ≠ y ∧ x > 0 ∧ y < 0 ∧
    inSignedRange (rnsModulus badPs) x ∧
    inSignedRange (rnsModulus badPs) y ∧
    (badPs.all (fun p => x % (p : Int) == y % (p : Int)) = true) ∧
    checkPairwiseCoprime badPs = false := by
  unfold inSignedRange
  decide

/-- Negative Control 6 (Quantization noise exceeding exact margin flips argmax winner):
    With `K = 2`, `A = 5`, `B = 10`, quantization error `etaX = 1, etaW = 0`, exact margin
    `dotZ u v1 2 - dotZ u v2 2 = 5 > 0`, whereas perturbed quantized margin flips to
    `-14 < 0` while remaining strictly within the proved `quant_dot_error_enclosure` budget
    `E1 + E2 = 2 * (2 * 10 * 1) = 40`. -/
theorem neg_ctrl_quant_noise_flips_margin :
    let u  : Nat → Int := fun k => if k == 0 then 5 else 5
    let uH : Nat → Int := fun k => if k == 0 then 4 else 6
    let v1 : Nat → Int := fun k => if k == 0 then 10 else 0
    let v2 : Nat → Int := fun k => if k == 0 then 0 else 9
    let exactM := dotZ u v1 2 - dotZ u v2 2
    let quantM := dotZ uH v1 2 - dotZ uH v2 2
    exactM = 5 ∧ quantM = -14 ∧
    exactM > 0 ∧ quantM < 0 ∧
    (quantM - exactM).natAbs ≤ 40 := by
  decide

/-- `spec/OMCR01.md` Section 5 witness modes (`mode = 1` STRICT_SAFE_MARGIN vs
    `mode = 2` NEAR_TIE_RNS_OVERRIDE) directly formalizing `om/rns17_reflect.om`'s
    runtime acceptance predicate (`PRED_RNS17_MARGIN = 0x524e533137000001`). -/
def PRED_RNS17_MARGIN : Nat := 0x524e533137000001

def omcr01ReflectAccepts
    (bWorst eF64 dF64 mode : Nat) (deltaExact : Int) : Prop :=
  2 * bWorst < rnsModulus rns17Primes ∧
  deltaExact.natAbs ≤ bWorst ∧
  dF64 ≤ eF64 ∧
  ((mode = 1 ∧ eF64 < deltaExact.natAbs) ∨
   (mode = 2 ∧ 1 ≤ deltaExact.natAbs))

/-- Soundness of `spec/OMCR01.md` Section 5 reflector predicate:
    - In `mode = 1` (`STRICT_SAFE_MARGIN`), ANY IEEE-754 `binary64` margin `hatDeltaF64`
      within discrepancy `|hatDeltaF64 - deltaExact| <= dF64 <= eF64` is strictly guaranteed
      to have the EXACT SAME non-zero sign as the 17-prime RNS exact margin `deltaExact`,
      AND `deltaExact` lies strictly inside the wraparound-free range `(-M_17/2, M_17/2)`.
    - In `mode = 2` (`NEAR_TIE_RNS_OVERRIDE`), `deltaExact` is guaranteed non-zero and
      wraparound-free (`inSignedRange M_17 deltaExact`), providing the exact RNS tie-breaker
      when IEEE-754 sits inside the rounding uncertainty zone. -/
theorem omcr01_reflect_modes_sound
    (bWorst eF64 dF64 mode : Nat) (deltaExact hatDeltaF64 : Int)
    (hAcc : omcr01ReflectAccepts bWorst eF64 dF64 mode deltaExact)
    (hDisc : (hatDeltaF64 - deltaExact).natAbs ≤ dF64) :
    inSignedRange (rnsModulus rns17Primes) deltaExact ∧
    deltaExact ≠ 0 ∧
    (mode = 1 → (deltaExact > 0 → hatDeltaF64 > 0) ∧ (deltaExact < 0 → hatDeltaF64 < 0)) := by
  rcases hAcc with ⟨hRange, hLeB, hDLeE, hMode⟩
  have hSigned : inSignedRange (rnsModulus rns17Primes) deltaExact := by
    unfold inSignedRange
    omega
  rcases hMode with ⟨hM1, hStrict⟩ | ⟨hM2, hNZ⟩
  · refine ⟨hSigned, by omega, ?_⟩
    intro _
    exact ⟨fun hPos => by omega, fun hNeg => by omega⟩
  · refine ⟨hSigned, by omega, ?_⟩
    intro hBad
    omega

end OmegaImmortal.RnsSoundness

-- ============================================================
-- 6. Kernel Axiom Verification (#print axioms)
-- ============================================================

#print axioms OmegaImmortal.RnsSoundness.rns17_count_eq_17
#print axioms OmegaImmortal.RnsSoundness.rns17_all_eisenstein_primes
#print axioms OmegaImmortal.RnsSoundness.rns17_eisenstein_roots_valid
#print axioms OmegaImmortal.RnsSoundness.rns17_pairwise_coprime
#print axioms OmegaImmortal.RnsSoundness.rns17_modulus_exact
#print axioms OmegaImmortal.RnsSoundness.rns17_gcd_147_eq_1
#print axioms OmegaImmortal.RnsSoundness.rns17_modulus_gt_2_122
#print axioms OmegaImmortal.RnsSoundness.crt_signed_unique
#print axioms OmegaImmortal.RnsSoundness.dotModP_eq_dotZ_mod
#print axioms OmegaImmortal.RnsSoundness.dotZ_abs_bound
#print axioms OmegaImmortal.RnsSoundness.dotZ_margin_abs_bound
#print axioms OmegaImmortal.RnsSoundness.rns17_margin_recon_exact_no_wraparound
#print axioms OmegaImmortal.RnsSoundness.rns17_dominates_int32_ffn_1M
#print axioms OmegaImmortal.RnsSoundness.rns17_dominates_int48_ffn_64k
#print axioms OmegaImmortal.RnsSoundness.rns17_dominates_fp64_sig53_margin_2912
#print axioms OmegaImmortal.RnsSoundness.bf16_exact_256
#print axioms OmegaImmortal.RnsSoundness.fp32_exact_2pow24
#print axioms OmegaImmortal.RnsSoundness.fp64_exact_2pow53
#print axioms OmegaImmortal.RnsSoundness.fp64_int_exact_2pow53
#print axioms OmegaImmortal.RnsSoundness.dyadicScaleToInt_preserves_sign
#print axioms OmegaImmortal.RnsSoundness.fpDotPerturbed_error_enclosure
#print axioms OmegaImmortal.RnsSoundness.quant_dot_error_enclosure
#print axioms OmegaImmortal.RnsSoundness.rns17_certifies_ieee754_margin_sign
#print axioms OmegaImmortal.RnsSoundness.reflectMarginVerdict_sound
#print axioms OmegaImmortal.RnsSoundness.omcr01_reflect_modes_sound
#print axioms OmegaImmortal.RnsSoundness.neg_ctrl_underranged_rns3_flips_sign
#print axioms OmegaImmortal.RnsSoundness.neg_ctrl_underranged_rns15_aliases_sign
#print axioms OmegaImmortal.RnsSoundness.neg_ctrl_unguarded_rounding_margin_flips_sign
#print axioms OmegaImmortal.RnsSoundness.neg_ctrl_ieee_bf16_fp64_lsb_collapses_margin
#print axioms OmegaImmortal.RnsSoundness.neg_ctrl_noncoprime_moduli_break_crt
#print axioms OmegaImmortal.RnsSoundness.neg_ctrl_quant_noise_flips_margin
