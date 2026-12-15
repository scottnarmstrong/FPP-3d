module

public import FPP3.Braids.RoomWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Room for the two returns at the common observation time
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}


theorem match_extent_small (hβ : 0 < β) (L D₄ : ℝ) :
    ∀ᶠ n in atTop, ∀ u : ℝ, 0 < u → u ≤ (dyadicSize n)^β →
      u^((21:ℝ)/100)*matchExtent L D₄ ≤ 1 := by
  have hp := zero_le_one.trans (matchExtent_one L D₄)
  filter_upwards [dyadic_gap_power (by positivity : 0 < β*((21:ℝ)/100)) hp] with n hn
  intro u hu hb
  rw [Real.rpow_zero,Real.rpow_mul (dyadicSize_pos n).le] at hn
  rw [mul_comm]
  exact (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hu.le hb (by norm_num)) hp).trans hn

theorem decision_room (hν : MomentLimit ν) (hα : 0 ≤ α) (hγ : 0 ≤ γ)
    (hβ : 0 < β) (hJ : 0 < J) (hε : 0 < ε) (L D₄ : ℝ) :
    ∀ᶠ n in atTop, ∀ r : ℚ, (r:ℝ) ∈ Icc ((dyadicSize n)^((1:ℝ)/200)) ((dyadicSize n)^β) →
      DecisionRoom ν n (meshSteepness α (dyadicSize n)) (meshEntrance ν (1/5) γ n)
        (meshPrice ν (1/5) (2*γ+1) n) L D₄ J ε r := by
  filter_upwards [room_width hν hγ hJ,mesh_record_price hν (by norm_num : (1:ℝ)/200 < 1)
    (by positivity : 0 ≤ 2*γ+1) (by positivity : 0 ≤ 60/ε),
    mesh_local_slope hν hα hβ,match_extent_small hβ L D₄] with n hw hp hl hh
  intro r hr
  have hr' := (Real.rpow_pos_of_pos (dyadicSize_pos n) _).trans_le hr.1
  have hf := hr.2.trans (Real.rpow_le_one (dyadicSize_pos n).le (dyadicSize_le n) hβ.le)
  refine ⟨hl _ hr' hr.2,hw _ hr.1 hf,?_,hh _ hr' hr.2⟩
  have he := hp _ hr.1 hf
  rw [div_mul_eq_mul_div,div_le_iff₀ hε] at he
  linarith only [he]

end FPP3
