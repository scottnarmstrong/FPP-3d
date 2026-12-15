module

public import FPP3.Braids.StrengthPath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Domination after any finite sequence of predictable binary choices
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


def AdaptiveSequence (μ : Measure Ω) (κ : Kernel Ω Ω) (M : ℕ → MeasurableSpace Ω)
    (N : ℕ) (U : ℕ → Set Ω) (A₁ : ℕ → Bool → Set Ω) (J₁ : ℕ → Bool → Ω → Ω → Prop)
    (p q : ℝ) : Prop :=
  ∀ i < N, MeasurableSet[mΩ] (U i) ∧ ∀ D, MeasurableSet[M i] D →
    (∀ b, MeasurableSet[M (i+1)] (D ∩ strengthEvent (U i) b ∩ A₁ i b)) ∧
    ∀ᵐ ω ∂μ, ∀ b, AdaptiveStep (κ ω) (D ∩ strengthEvent (U i) b) (A₁ i b) (J₁ i b) p q

omit [IsProbabilityMeasure μ] in
theorem AdaptiveSequence.induction (h : AdaptiveSequence μ κ M N U A₁ J₁ p q)
    (hp : 0 < p) (hi : i+n ≤ N) (hd : MeasurableSet[M i] D) :
    ∀ᵐ ω ∂μ, AdaptiveBound (κ ω) D (StrengthPath (fun j => chooseStrength (U j) (J₁ j)) i n)
      (n*q) ((2/p)^n) := by
  induction n generalizing i D with
  | zero =>
    simp only [Nat.cast_zero,zero_mul,pow_zero]
    exact ae_of_all _ fun _ => adaptive_path_zero _ _ _ _
  | succ n ih =>
    obtain ⟨hu,hh⟩ := h i (by omega)
    obtain ⟨hm,he⟩ := hh _ hd
    have ht (b) := ih (i:=i+1) (by omega) (hm b)
    filter_upwards [he,ae_all_iff.mpr ht] with ω hω hw
    have ha := adaptive_choice hu hω hp (by positivity) hw
    rw [Nat.cast_succ,add_mul,one_mul,add_comm ((n:ℝ)*q),pow_succ,
      show (2/p)^n * (2/p) = 2 * (2/p)^n / p by ring]
    refine ha.mono ?_
    rintro x z ⟨y,hx,hy⟩
    exact hy.prepend hx

omit [IsProbabilityMeasure μ] in
theorem AdaptiveSequence.bound (h : AdaptiveSequence μ κ M N U A₁ J₁ p q)
    (hp : 0 < p) :
    ∀ᵐ ω ∂μ, ∀ F G,
      (∀ x ∈ F, ∀ y, StrengthPath (fun j => chooseStrength (U j) (J₁ j)) 0 N x y → y ∈ G) →
      (κ ω).real F ≤ N*q + (2/p)^N * (κ ω).real G := by
  filter_upwards [h.induction hp (i:=0) (n:=N) (by omega) MeasurableSet.univ] with ω hω
  intro F G hf
  simpa only [univ_inter,probReal_univ,mul_one] using hω F G hf

end FPP3
