module

public import FPP3.Braids.MarkRoom
public import FPP3.Braids.SmallWindows
public import FPP3.Braids.LocalWidthRatio
public import FPP3.Braids.DecisionPlan
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The site radius is negligible on every coarse row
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


theorem radius_power (hν : MomentLimit ν) (hγ : 0 ≤ γ) :
    ∀ᶠ n in atTop, siteRadius n (meshEntrance ν (1/5) γ n) ≤ 4*(dyadicSize n)^((1:ℝ)/100) := by
  have hr : (1:ℝ)/5 ≤ 1/3 := by norm_num
  filter_upwards [meshPrice_small hν hr (by positivity : 0 ≤ 2*γ) zero_lt_one] with n hn
  have hp := dyadicSize_pos n
  have hh : meshEntrance ν (1/5) γ n ≤ (dyadicSize n)^((1:ℝ)/100) := by
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [meshEntrance_sq hν hr,← Real.rpow_mul_natCast hp.le]
    refine (mul_le_of_le_one_right hp.le hn).trans ?_
    exact (Real.rpow_one _).symm.le.trans (Real.rpow_le_rpow_of_exponent_ge hp
      (dyadicSize_le n) (by norm_num))
  unfold siteRadius
  linarith only [hh]

theorem local_width_linear (hν : MomentLimit ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ u : ℝ, 0 < u → u ≤ 1 → u ≤ C*localWidth ν u := by
  obtain ⟨K,hK,hg⟩ := gauge_ratio (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  have he := localWidth_pos hν zero_lt_one le_rfl
  refine ⟨K / localWidth ν 1,div_pos (zero_lt_one.trans_le hK) he,?_⟩
  intro u hu hu'
  have hw := localWidth_pos hν hu hu'
  have hh := localWidth_large hν (hg ν hν) hK hu hu' le_rfl
  rw [← mul_div_assoc,mul_one,div_le_div_iff₀ hw hu] at hh
  rw [div_mul_eq_mul_div,le_div_iff₀ he,mul_comm u]
  exact hh

theorem room_width (hν : MomentLimit ν) (hγ : 0 ≤ γ) (hJ : 0 < J) :
    ∀ᶠ n in atTop, ∀ u : ℝ, (dyadicSize n)^((1:ℝ)/200) ≤ u → u ≤ 1 →
      siteRadius n (meshEntrance ν (1/5) γ n) ≤ J/8*localWidth ν u := by
  obtain ⟨C,hC,hg⟩ := local_width_linear hν
  filter_upwards [radius_power hν hγ,dyadic_gap_power (by norm_num : (1:ℝ)/200 < 1/100)
    (by positivity : 0 ≤ 32*C/J)] with n hn hh
  intro u hu hu'
  have he := (Real.rpow_pos_of_pos (dyadicSize_pos n) _).trans_le hu
  have hw := (hh.trans hu).trans (hg u he hu')
  rw [div_mul_eq_mul_div,div_le_iff₀ hJ] at hw
  refine hn.trans (le_of_mul_le_mul_left ?_ hC)
  linarith only [hw]

end FPP3
