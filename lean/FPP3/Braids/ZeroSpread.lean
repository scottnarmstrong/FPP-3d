module

public import FPP3.Braids.IncrementSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing pointwise spread at zero slack
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {G : RationalTrajectory → ℝ}


theorem NearPrice.mono_slack (h : NearPrice X a b G B D τ₀ w)
    (ht : τ₀ ≤ κ) : NearPrice X a b G B D κ w := by
  obtain ⟨hw,c,hc,h⟩ := h
  exact ⟨hw,c,hc,fun z hz d hd => (h z hz d hd).trans
    (add_le_add le_rfl ht)⟩

theorem vectorSpread_mono {F₀ : RationalTrajectory → BraidSpace}
    (ht : τ₀ ≤ κ) :
    vectorSpread a b G F₀ B D τ₀ H ⊆ vectorSpread a b G F₀ B D κ H := by
  rintro X ⟨w,z,hw,hz,h⟩
  exact ⟨w,z,hw.mono_slack ht,hz.mono_slack ht,h⟩

theorem zero_spread_threshold (hC : 0 < C) (hκ : 0 < κ)
    (h : ∀ τ₀ : ℝ, 0 < τ₀ → 16*τ₀ ≤ κ → v ≤ C*τ₀/κ^2) : v ≤ 0 := by
  by_contra! hv
  let t := min (κ/16) (v*κ^2/(2*C))
  have ht : 0 < t := by unfold t; positivity
  have he : 16*t ≤ κ := (le_div_iff₀' (by norm_num : (0:ℝ) < 16)).mp (min_le_left _ _)
  have hh := h t ht he
  rw [le_div_iff₀ (by positivity)] at hh
  have hk : t ≤ v*κ^2/(2*C) := min_le_right _ _
  rw [le_div_iff₀' (by positivity)] at hk
  linarith only [hk,hh,mul_pos hC ht]

theorem zero_position_spread (hν : PerturbationLaw ν) (hℓ : 1 ≤ ℓ)
    (hp : ‖p‖ ≤ R) (hB : 0 ≤ B) (hκ : 0 < κ) (hu : u ∈ Icc (0:ℚ) 1) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ w w',
      NearPrice X 0 1 (initialPrice ℓ p) B (B+1) 0 w →
      NearPrice X 0 1 (initialPrice ℓ p) B (B+1) 0 w' →
      dist (w u) (w' u) ≤ 4*(1+(B+R))^3*κ+2*κ := by
  let H := 4*(1+(B+R))^3*κ+2*κ
  let A := vectorSpread 0 1 (initialPrice ℓ p) (fun w => w u) B (B+1) 0 H
  have he : (ν : Measure RationalField).real A ≤ 0 := by
    refine zero_spread_threshold (show 0 < 256*ℓ+128*(2*B+1) by linarith) hκ ?_
    intro τ hτ hh
    exact (measureReal_mono (vectorSpread_mono hτ.le)).trans
      (pricePosition_spread hν hℓ hp hB hκ hτ hh hu)
  have hh : ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A := by
    rw [ae_iff,← measureReal_eq_zero_iff]
    simpa only [not_not,Set.ofPred_mem_eq] using le_antisymm he measureReal_nonneg
  exact hh.mono fun _ h w z hw hz => le_of_not_gt fun hd => h ⟨w,z,hw,hz,hd⟩

end FPP3
