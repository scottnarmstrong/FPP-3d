module

public import FPP3.Track.Scale
public import FPP3.Track.Ranks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform tail for simultaneous long-window bounds
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem SlowLaw.track_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (ν : ProbabilityMeasure RationalField),
      SlowBase ν ρ → ∀ (o u : ℚ) (z : BraidSpace) (R L : ℝ),
      1 ≤ u → 1 ≤ R → 0 ≤ L → FutureMoment ν (u:ℝ) →
      (ν : Measure RationalField).real {X | ¬TrackWindow X o u z R L} ≤
        C*R^32*exp (-(L/C)) := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ (by linarith only [hr])
  let K := max 1 (interpolationFactor ρ C)
  let D := max (5000 * exp 32 * 2^32) (2*K)
  have hK : 1 ≤ K := le_max_left _ _
  have hD : 2*K ≤ D := le_max_right _ _
  refine ⟨D,by linarith only [hK,hD],?_⟩
  intro ν hν o u z R L hu hR hL hf
  obtain ⟨m,hm,hm'⟩ := exists_nat_pow_near hR (show (1:ℝ) < 2 by norm_num)
  let n := m+1
  have hn : (2:ℝ)^n ≤ 2*R := by
    rw [show n=m+1 from rfl,pow_succ]
    linarith only [hm]
  have hK₀ : 0 < K := by linarith
  refine le_trans ?_ (track_rank_tail hK₀ hL (le_max_left _ _) hD hn)
  let v := L/(2*K)-32-16*n
  rcases le_or_gt 0 v with hv | hv
  · have hu₀ : 0 < u := by linarith only [hu]
    have hu' : 1 ≤ (u:ℝ) := by exact_mod_cast hu
    let Q := slowBudget ρ (u:ℝ)
    let B := √((u:ℝ)*Q)
    have hB : 1 ≤ B := track_scale_ge ρ hu'
    have hU : B^2 = (u:ℝ)*Q := Real.sq_sqrt (mul_nonneg (by linarith only [hu'])
      (slowBudget_pos ρ (by linarith only [hu'])).le)
    have hL' : 2*K*(v+32+16*n) = L := by
      unfold v
      rw [show L/(2*K)-32-16*n+32+16*n = L/(2*K) by ring,mul_div_cancel₀ _ (by positivity)]
    have hp := (stretch_preserving ν hu₀ B Q).comp (hν.stationary o z)
    have he := hp.measure_preimage_le {X | ¬ RationalInterpolation X 0 ρ C v}
    refine (measureReal_mono ?_).trans
      ((ENNReal.toReal_mono (measure_ne_top _ _) he).trans
        (hh _ (hν.stretch hr hu₀ (by linarith only [hB]) hU hf) 0 v hv))
    exact fun X hX hv' => hX (track_window_of_interpolation hρ hC.le (le_max_right _ _)
      (by linarith only [hR]) hm'.le hv hL' hu₀ hB (slowBudget_long ρ hu') hU hv')
  have he : 1 ≤ exp (-v) := Real.one_le_exp_iff.mpr (by linarith only [hv])
  exact measureReal_le_one.trans (one_le_mul_of_one_le_of_one_le (by norm_num) he)

end FPP3
