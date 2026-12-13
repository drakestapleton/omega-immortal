import Std
/- Conditional semantics of the exact operators in Helix.
   Word = binary64 encoding in a Nat. Restrict evaluation to finite words.
   This model only defines multiply-by-positive-zero, addition of signed
   zero to positive zero and +0 to a skip. These are the only FP cases
   needed. Ties to even, no flushing inputs, no fused nonzero offsets.
   No claim that a compiler implements these arithmetic contracts. -/
namespace Silent
abbrev Word := Nat
def negZero : Word := 9223372036854775808
def Finite (w : Word) : Prop := w < 2*negZero ∧ w % negZero < 9218868437227405312
def Safe (w : Word) : Prop := Finite w ∧ w ≠ negZero
def signed (w : Word) := if w < negZero then 0 else negZero

structure Ops where
  mul : Word → Word → Word
  add : Word → Word → Word
  mul_z (x) : Finite x → mul x 0 = signed x
  zeros (x) : add 0 (signed x) = 0
  plus (x) : Safe x → add 0 x = x
  minus : add 0 negZero = 0

variable (o : Ops)
abbrev Vector := Nat → Word
abbrev Matrix := Nat → Nat → Word

/- kvm, kvmb lane and kvm1. Each column c reads base + i*stride + c.
   The recurrence starts at +0 and folds in increasing i order. -/
def dot (x : Vector) (w : Matrix) (c : Nat) : Nat → Word
  | 0 => 0
  | i+1 => o.add (dot x w c i) (o.mul (x i) (w i c))

theorem zero_dot {x : Vector} {w : Matrix} {n c : Nat}
    (xf : ∀ i < n, Finite (x i)) (wz : ∀ i < n, w i c = 0) :
    dot o x w c n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [dot, ih (fun i h => xf i (by omega)) (fun i h => wz i (by omega)),
        wz n (by omega), o.mul_z _ (xf n (by omega)), o.zeros]

def skip (input features : Vector) (w : Matrix) (n : Nat) : Vector :=
  fun c => o.add (dot o features w c n) (input c)

theorem residual {x a : Vector} {w : Matrix} {d n : Nat}
    (xs : ∀ c < d, Safe (x c)) (af : ∀ i < n, Finite (a i))
    (wz : ∀ i < n, ∀ c < d, w i c = 0) :
    ∀ c < d, skip o x a w n c = x c := by
  intro c hc
  unfold skip
  rw [zero_dot o af (fun i hi => wz i hi c hc), o.plus _ (xs c hc)]

/- The functions producing attention and rectified FFN inputs may use
   the full history. The proof requires finiteness at their actual inputs.
   No attention or FFN state may be observable after removal. -/
theorem layer {x a : Vector} {f : Vector → Vector} {w v : Matrix} {d m : Nat}
    (xs : ∀ c < d, Safe (x c)) (af : ∀ i < d, Finite (a i))
    (wz : ∀ i < d, ∀ c < d, w i c = 0)
    (ff : ∀ i < m, Finite (f (skip o x a w d) i))
    (vz : ∀ i < m, ∀ c < d, v i c = 0) :
    let h := skip o x a w d
    ∀ c < d, skip o h (f h) v m c = x c := by
  intro h c hc
  have eq := residual o xs af wz
  have hs : ∀ j < d, Safe (h j) := by
    intro j hj
    dsimp [h]
    rw [eq j hj]
    exact xs j hj
  exact (residual o hs ff vz c hc).trans (eq c hc)

theorem shared_head {d : Nat} {A : Type}
    (head : (Fin d → Word) → (Fin d → Word) → A)
    (x y g h : Vector) (eq : ∀ c < d, x c = y c)
    (gain : ∀ c < d, g c = h c) :
    head (fun c => x c.val) (fun c => g c.val) =
      head (fun c => y c.val) (fun c => h c.val) := by
  have a : (fun c : Fin d => x c.val) = (fun c : Fin d => y c.val) := by
    funext c; exact eq _ c.isLt
  have b : (fun c : Fin d => g c.val) = (fun c : Fin d => h c.val) := by
    funext c; exact gain _ c.isLt
  rw [a,b]

theorem signed_counterexample : o.add 0 negZero ≠ negZero := by
  rw [o.minus]
  decide

/- Mode 2. The magnitudes and cutoffs can be compared as unsigned
   bit patterns of finite nonnegative binary64. Equality survives.
   Both below their own cutoff implies no election at this site. -/
def ties (da db ta tb w0 elected : Word) :=
  if ta ≤ da ∨ tb ≤ db then elected else w0
theorem starved (da db ta tb elected : Word) (ha : da < ta) (hb : db < tb) :
    ties da db ta tb 0 elected = 0 := by
  simp [ties, Nat.not_le.mpr ha, Nat.not_le.mpr hb]

theorem addresses :
    384 + 3*384*384 = 442752 ∧ 442752 + 384*384 = 590208 ∧
    590208 + 384 + 384*1536 = 1180416 ∧
    1180416 + 1536*384 = 1770240 ∧ 1770240 + 384 = 1770624 ∧
    (∀ j < 1536, ∀ k < 384, 1180416 + j*384 + k < 1770240) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro j hj k hk
  omega

end Silent
#print axioms Silent.zero_dot
#print axioms Silent.residual
#print axioms Silent.layer
#print axioms Silent.shared_head
#print axioms Silent.signed_counterexample
#print axioms Silent.starved
#print axioms Silent.addresses
