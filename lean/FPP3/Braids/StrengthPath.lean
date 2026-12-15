module

public import FPP3.Braids.AdaptiveChoice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering a simultaneous trajectory of the successive local lowerings
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω : Type*} {m₀ m₁ m₂ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ] {κ : Kernel Ω Ω} [IsMarkovKernel κ]
    {A B D G F S : Set Ω} {L R : Ω → Ω → Prop} {p q C c : ℝ} {n i j : ℕ}
variable {A₀ : Bool → Set Ω} {J : Bool → Ω → Ω → Prop}
variable {K : ℕ → Ω → Ω → Prop} {U : ℕ → Set Ω} {J₁ : ℕ → Bool → Ω → Ω → Prop}
    {A₁ : ℕ → Bool → Set Ω} {x y z : Ω} {N : ℕ} {M : ℕ → MeasurableSpace Ω}


def StrengthPath (K : ℕ → Ω → Ω → Prop) (i : ℕ) (n : ℕ) (x y : Ω) : Prop :=
  ∃ w : ℕ → Ω, w i = x ∧ w (i+n) = y ∧
    ∀ j, i ≤ j → j < i+n → K j (w j) (w (j+1))

omit mΩ in
theorem StrengthPath.prepend (h : StrengthPath K (i+1) n y z) (hx : K i x y) :
    StrengthPath K i (n+1) x z := by
  obtain ⟨w,hw,he,ht⟩ := h
  refine ⟨fun j => if j = i then x else w j, by simp,?_,?_⟩
  · dsimp only
    rw [ite_eq_right (by omega),show i + (n+1) = i+1+n by omega,he]
  intro j hj hk
  dsimp only
  by_cases hh : j = i
  · subst j
    rw [ite_eq_left rfl,ite_eq_right (by omega),hw]
    exact hx
  rw [ite_eq_right hh,ite_eq_right (by omega)]
  exact ht j (by omega) (by omega)

omit mΩ in
theorem StrengthPath.refl (K : ℕ → Ω → Ω → Prop) (i : ℕ) (x : Ω) : StrengthPath K i 0 x x :=
  ⟨fun _ => x,rfl,rfl,fun _ _ _ => by omega⟩

omit [IsProbabilityMeasure μ] in
theorem AdaptiveBound.mono (h : AdaptiveBound μ D L c C)
    (hl : ∀ x y, L x y → R x y) : AdaptiveBound μ D R c C :=
  fun F G hf => h F G (fun x hx y hy => hf x hx y (hl x y hy))

theorem adaptive_path_zero (μ : Measure Ω) [IsProbabilityMeasure μ]
    (D : Set Ω) (K : ℕ → Ω → Ω → Prop) (i : ℕ) :
    AdaptiveBound μ D (StrengthPath K i 0) 0 1 := by
  intro F G hf
  rw [zero_mul,zero_add,one_mul]
  exact measureReal_mono (fun x hx => hf x hx.2 x (StrengthPath.refl K i x))

end FPP3
