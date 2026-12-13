import Std
/- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
   Relations behind the G10/G11 observation overlay. A visible
   output can be an entire byte stream. Hidden activations are
   intentionally a separate observation. No theorem below proves
   that the measured counts are authentic or models an ELF binary. -/
namespace Necessity

def EqOn {X Y : Type} (D : X → Prop) (f g : X → Y) : Prop :=
  ∀ x, D x → f x = g x

theorem chain {X Y : Type} {D : X → Prop} {f g h : X → Y}
    (a : EqOn D f g) (b : EqOn D g h) : EqOn D f h :=
  fun x hx => (a x hx).trans (b x hx)

theorem observable {X Y Z : Type} {D : X → Prop} {f g : X → Y}
    (a : EqOn D f g) (read : Y → Z) :
    EqOn D (read ∘ f) (read ∘ g) :=
  fun x hx => congrArg read (a x hx)

theorem cannotReplace {X Y : Type} {D : X → Prop} {f g : X → Y}
    (good : X → Y → Prop)
    (lost : ∃ x, D x ∧ good x (f x) ∧ ¬ good x (g x)) :
    ¬ EqOn D f g := by
  obtain ⟨x, hx, ok, bad⟩ := lost
  intro eqn
  rw [eqn x hx] at ok
  exact bad ok

theorem dormant_and_identity :
    let internal : Nat → Nat := fun n => n+1
    let visible : Nat → Nat := fun n => n + 0 * internal n
    EqOn (fun _ => True) visible id ∧ (∀ n, internal n ≠ 0) := by
  dsimp [EqOn]
  simp

theorem noExtrapolation (n : Nat) :
    ∃ f : Nat → Nat, EqOn (fun x => x < n) f id ∧ f n ≠ n := by
  refine ⟨fun x => if x = n then n + 1 else x, ?_, ?_⟩
  · intro x hx
    simp [show x ≠ n by omega]
  · simp

theorem covered (a b slots prompts specialists : Nat)
    (h : 2 ≤ specialists)
    (post : a = 1 + (specialists-2) * ((prompts+slots-1)/slots))
    (pre : b = 1 + (specialists-1) * ((prompts+slots-1)/slots)) :
    b = a + (prompts+slots-1)/slots := by
  have q : specialists - 1 = specialists - 2 + 1 := by omega
  rw [post, pre, q, Nat.add_mul, Nat.one_mul, Nat.add_assoc]

theorem observedLoadDrop :
    1 + (17-1) * ((8+3-1)/3) = 49 ∧
    1 + (17-2) * ((8+3-1)/3) = 46 := by decide

theorem interference (lost gained old fresh n : Nat)
    (loss : lost ≤ old) (base : old ≤ n) (room : gained ≤ n-old)
    (change : fresh = old-lost+gained) :
    fresh ≤ n ∧ fresh+lost = old+gained ∧
      (gained < lost → fresh < old) := by omega

theorem cancellation :
    ∃ loss gain old fresh : Nat, loss ≤ old ∧
    fresh = old-loss+gain ∧ fresh = old ∧ 0 < loss :=
  ⟨1, 1, 2, 2, by decide⟩

theorem observationSizes (n : Nat) (h : n ≤ 999999999) :
    n*4096 < 2^64 ∧ n*1000 < 2^63 ∧ 4*n < 2^64 := by omega

theorem layout :
    64 + 128*9 = 1216 ∧ 1216+32*5 = 1376 ∧ 1376+32 = 1408 := by decide

end Necessity

#print axioms Necessity.chain
#print axioms Necessity.observable
#print axioms Necessity.cannotReplace
#print axioms Necessity.dormant_and_identity
#print axioms Necessity.noExtrapolation
#print axioms Necessity.covered
#print axioms Necessity.observedLoadDrop
#print axioms Necessity.interference
#print axioms Necessity.cancellation
#print axioms Necessity.observationSizes
#print axioms Necessity.layout
