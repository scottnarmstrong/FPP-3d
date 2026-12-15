module

public import FPP3.Braids.ConnectionCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The residual connection has vanishing cost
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

theorem small_end (ht : 0 < t) (hd : dist x y ≤ W*dyadicSize n) :
    kinetic (t*dyadicSize n) x y ≤ (W^2 / (2*t)) * dyadicSize n := by
  have hh := dyadicSize_pos n
  rw [kinetic,div_le_iff₀ (by positivity)]
  refine (pow_le_pow_left₀ dist_nonneg hd 2).trans_eq ?_
  field_simp

theorem small_end_cost (hs : SmallCorrection X a b) (hab : a < b)
    (hW : 0 ≤ W) (hε : 0 < ε) :
    ∃ n : ℕ, ∀ d e : ℚ, a ≤ d → d < e → e ≤ b →
      (e:ℝ)-d = ((b:ℝ)-a)*dyadicSize n →
      ∀ x y, (‖x‖ ≤ W ∨ ‖y‖ ≤ W) → dist x y ≤ W * dyadicSize n →
        rationalCost X d e x y ≤ ε := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  obtain ⟨δ,hδ,hh⟩ := hs (2*W) (ε/2) (by positivity)
  have he (c η : ℝ) (hη : 0 < η) : ∀ᶠ n in atTop, c * dyadicSize n ≤ η := by
    have hg : Tendsto (fun n => c * dyadicSize n) atTop (𝓝 0) := by
      simpa only [mul_zero] using dyadicSize_tendsto.const_mul c
    exact (hg.eventually (gt_mem_nhds hη)).mono fun _ hu => le_of_lt hu
  obtain ⟨n,h₁,h₂⟩ := ((he ((b:ℝ)-a) _ hδ).and
    (he (W^2/(2*((b:ℝ)-a))) (ε/2) (by positivity))).exists
  refine ⟨n,?_⟩
  intro d e hd he' hb hde x y hxy hdist
  have hn := hdist.trans (mul_le_of_le_one_right hW (dyadicSize_le _))
  have hl : ‖x‖ ≤ 2*W ∧ ‖y‖ ≤ 2*W := by
    have hx := dist_triangle x y 0
    have hy := dist_triangle y x 0
    rw [dist_zero_right,dist_zero_right] at hx hy
    rw [dist_comm y x] at hy
    rcases hxy with hj | hj <;> constructor <;> linarith
  have hu := (abs_le.mp (hh d e hd he' hb (hde.trans_le h₁) x y hl.1 hl.2)).2
  rw [rationalError,hde] at hu
  linarith only [hu,(small_end ht hdist).trans h₂]

end FPP3
