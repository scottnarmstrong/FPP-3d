module

public import FPP3.Braids.FixedAffine
public import FPP3.Braids.StretchWindows
public import FPP3.Braids.StretchTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint matches on a record are bounded by independent matches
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}


theorem matched_stretch (hu : 0 < u) (hW : 0 < W)
    (h : (w,w') ∈ matchedTracks a b B δ w₀) :
    (stretchTrack u W w, stretchTrack u W w') ∈
      matchedTracks (u*a) (u*b) (W*B) (W*δ) (stretchTrack u W w₀) := by
  refine ⟨h.1.stretch hu hW,h.2.1.stretch hu hW,?_⟩
  intro l hl
  change ‖W • w (l/u) - W • w' (l/u) - W • w₀ (l/u)‖ ≤ _
  rw [← smul_sub,← smul_sub,norm_smul,Real.norm_eq_abs,abs_of_pos hW]
  exact mul_le_mul_of_nonneg_left (h.2.2 _ (stretch_interval hu hl)) hW.le

theorem matched_shrink (hu : 0 < u) (hW : 0 < W)
    (h : (w,w') ∈ matchedTracks (u*a) (u*b) (W*B) (W*δ) (stretchTrack u W w₀)) :
    (stretchTrack u⁻¹ W⁻¹ w,stretchTrack u⁻¹ W⁻¹ w') ∈ matchedTracks a b B δ w₀ := by
  simpa only [inv_mul_cancel_left₀ hu.ne',inv_mul_cancel_left₀ hW.ne',
    stretchTrack_inverse hu hW] using
    matched_stretch (inv_pos.mpr hu) (inv_pos.mpr hW) h

theorem matched_scale_clone (hν : InterpolatedLimit ν) (hu : 0 < u)
    (hW : 0 < W) (hQ : 0 < Q) (hab : a < b) (B δ D : ℝ) (w₀ : RationalTrajectory) :
    (stretchLaw ν hu W Q : Measure RationalField).real (matchedDisjointHit a b B δ D w₀) ≤
      (fieldPairLaw (stretchLaw ν hu W Q)).real (matchedHit a b B δ D w₀) := by
  have he := stretch_preserving ν hu W Q
  have hh := matched_clone hν (mul_lt_mul_of_pos_left hab hu) (W*B) (W*δ) (Q*D)
    (stretchTrack u W w₀)
  rw [measureReal_def,stretchLaw_apply ν hu hW hQ]
  refine (measureReal_mono ?_).trans (hh.trans ?_)
  · rintro X ⟨w,w',hw,⟨η,hη,hg⟩,h₁,h₂⟩
    have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
    exact ⟨_,_,matched_stretch hu hW hw,⟨_,by positivity,hg.stretch hu hW⟩,
      stretch_action hu hQ hab.le h₁,stretch_action hu hQ hab.le h₂⟩
  refine ENNReal.toReal_mono (measure_ne_top _ _)
    ((measure_mono ?_).trans ((he.prod he).measure_preimage_le _))
  rintro V ⟨w,w',hw,h₁,h₂⟩
  refine ⟨_,_,matched_shrink hu hW hw,?_,?_⟩
  · simpa only [inv_mul_cancel_left₀ hQ.ne'] using! shrink_action hu hW hQ hab.le h₁
  simpa only [inv_mul_cancel_left₀ hQ.ne'] using! shrink_action hu hW hQ hab.le h₂

theorem RecordLaw.matched (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (B δ D : ℝ) (w₀ : RationalTrajectory) :
    (ν : Measure RationalField).real (matchedDisjointHit a b B δ D w₀) ≤
      (fieldPairLaw ν).real (matchedHit a b B δ D w₀) := by
  obtain ⟨μ,i,hμ,hi,rfl⟩ := hν
  have ht := stepSize_pos i
  have hQ := gaugeEnvelope_pos hμ hr ht hi.1
  exact matched_scale_clone hμ.1 (sub_pos.mpr i.property) (Real.sqrt_pos.mpr (mul_pos ht hQ))
    hQ hab B δ D w₀

end FPP3
