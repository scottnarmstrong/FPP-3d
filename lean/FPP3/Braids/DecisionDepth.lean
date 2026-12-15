module

public import FPP3.Braids.DecisionCut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting the cut after the final shell threshold
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField} {F : RationalField → ProfilePair}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}


def DecisionDepth (L L' J ε : ℝ) (m : ℕ) :=
  dyadicSize m ≤ 1/5 ∧ dyadicSize m ≤ J ∧
  visitModulus L 1*√(dyadicSize m) ≤ J/8 ∧
  visitModulus L' 1*√(dyadicSize m) ≤ J/8 ∧
  localErrorBound L' 13 1 * (dyadicSize m)^((1:ℝ)/10) ≤ ε/16

theorem decision_depth (L L' : ℝ) (hJ : 0 < J) (he : 0 < ε) :
    ∃ m : ℕ, DecisionDepth L L' J ε m := by
  have hh (C : ℝ) : Tendsto (fun m => C*√(dyadicSize m)) atTop (𝓝 0) := by
    simpa only [Real.sqrt_zero,mul_zero] using dyadicSize_tendsto.sqrt.const_mul C
  have hu : Tendsto (fun m => localErrorBound L' 13 1 * (dyadicSize m)^((1:ℝ)/10))
      atTop (𝓝 0) := by
    have h := dyadicSize_tendsto.rpow_const (Or.inr (by norm_num : (0:ℝ) ≤ 1/10))
    simpa only [Real.zero_rpow (by norm_num : (1:ℝ)/10 ≠ 0),mul_zero] using
      h.const_mul (localErrorBound L' 13 1)
  have he' : ∀ᶠ m : ℕ in atTop, DecisionDepth L L' J ε m := by
    filter_upwards [dyadicSize_tendsto.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1/5)),
      dyadicSize_tendsto.eventually (gt_mem_nhds hJ),
      (hh (visitModulus L 1)).eventually (gt_mem_nhds (by positivity : 0 < J/8)),
      (hh (visitModulus L' 1)).eventually (gt_mem_nhds (by positivity : 0 < J/8)),
      hu.eventually (gt_mem_nhds (by positivity : 0 < ε/16))] with m h₁ h₂ h₃ h₄ h₅
    exact ⟨le_of_lt h₁,le_of_lt h₂,le_of_lt h₃,le_of_lt h₄,le_of_lt h₅⟩
  exact he'.exists

theorem DecisionDepth.valid (h : DecisionDepth L₀ L₁ J ε m) (hL : 0 ≤ L₁)
    (hr : 0 < r) (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (t : ℚ) :
    let s := decisionCut t k m
    localTime r t s ∈ Icc (-1/5:ℚ) 0 ∧ |(localTime r t s:ℝ)| ≤ J ∧
    visitModulus L₀ 1*√|(localTime r t s:ℝ)| ≤ J/8 ∧
    visitModulus L₁ 1*√|(localTime r t s:ℝ)| ≤ J/8 ∧
    localErrorBound L₁ 13 1 * |(localTime r t s:ℝ)|^((1:ℝ)/10) ≤ ε/16 := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅⟩ := h
  have he := decisionCut_local hr hk t m
  have hu := Real.sqrt_le_sqrt he
  refine ⟨decisionCut_window hr hk t h₁,he.trans h₂,?_,?_,?_⟩
  · exact (mul_le_mul_of_nonneg_left hu (visitModulus_nonneg _ _)).trans h₃
  · exact (mul_le_mul_of_nonneg_left hu (visitModulus_nonneg _ _)).trans h₄
  exact (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (abs_nonneg _) he (by norm_num : (0:ℝ) ≤ 1/10))
    (localErrorBound_nonneg hL (by norm_num) zero_le_one)).trans h₅

end FPP3
