module

public import FPP3.Braids.KineticPotential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joining linear envelopes at a rational cut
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

theorem LinearEnvelope.enlarge (h : LinearEnvelope X a b K) (h' : K ≤ H) :
    LinearEnvelope X a b H :=
  fun s t hs hst ht x y => (h s t hs hst ht x y).trans
    (mul_le_mul_of_nonneg_right h' (by positivity))

theorem LinearEnvelope.lower (h : LinearEnvelope X a b K)
    (hd : a ≤ d) (hde : d < e) (he : e ≤ b) (x y : BraidSpace) :
    kinetic ((e:ℝ)-(d:ℝ)) x y - K*(1+‖x‖+‖y‖) ≤ X (rationalStep d e hde) (x,y) := by
  have hh := (abs_le.mp (h d e hd hde he x y)).1
  rw [rationalError,rationalCost_apply _ hde] at hh
  linarith only [hh]

theorem LinearEnvelope.upper (h : LinearEnvelope X a b K)
    (hd : a ≤ d) (hde : d < e) (he : e ≤ b) (w : RationalTrajectory) :
    linkCost X w d e - kineticLink w d e ≤ K*(1+‖w d‖+‖w e‖) := by
  have hh := (abs_le.mp (h d e hd hde he (w d) (w e))).2
  rw [rationalError,rationalCost_apply _ hde] at hh
  rw [linkCost_strict _ _ hde]
  exact hh

theorem crossing_lower (hX : RationalComposes X) (hK : 0 ≤ K) (hH : (b:ℝ)-(a:ℝ) ≤ H)
    (hl : LinearEnvelope X a c K) (hr : LinearEnvelope X c b K)
    (hd : a ≤ d) (hdc : d < c) (hce : c < e) (he : e ≤ b) (x y : BraidSpace) :
    -(6*K+2*H*K^2)*(1+‖x‖+‖y‖) ≤ rationalError X d e x y := by
  obtain ⟨z,hz⟩ := (hX d c e hdc hce x y).2
  have h₁ : 0 < (c:ℝ)-d := sub_pos.mpr (by exact_mod_cast hdc)
  have h₂ : 0 < (e:ℝ)-c := sub_pos.mpr (by exact_mod_cast hce)
  have he' : (e:ℝ)-d ≤ H := (sub_le_sub (by exact_mod_cast he) (by exact_mod_cast hd)).trans hH
  have ht : (c:ℝ)-d + ((e:ℝ)-c) = (e:ℝ)-d := by ring
  have hh := join_correction_lower h₁ h₂ (ht.le.trans he') hK
    (hl.lower hd hdc le_rfl x z) (hr.lower le_rfl hce he z y)
  rw [ht,← hz] at hh
  rw [rationalError,rationalCost_apply _ (hdc.trans hce)]
  linarith only [hh]

theorem crossing_upper (hX : RationalComposes X) (hK : 0 ≤ K) (hH : (b:ℝ)-(a:ℝ) ≤ H)
    (hl : LinearEnvelope X a c K) (hr : LinearEnvelope X c b K)
    (hd : a ≤ d) (hdc : d < c) (hce : c < e) (he : e ≤ b) (x y : BraidSpace) :
    rationalError X d e x y ≤ (6*K+2*H*K^2)*(1+‖x‖+‖y‖) := by
  have hde := hdc.trans hce
  obtain ⟨z,hz,hw⟩ := bounded_chord hde (le_add_of_nonneg_right (norm_nonneg y) : ‖x‖ ≤ ‖x‖+‖y‖)
    (le_add_of_nonneg_left (norm_nonneg _))
  have hs := (straight_subadditive hX x z d e).2 d c e le_rfl hdc.le hce.le le_rfl
  have hp := hs.trans (add_le_add (hl.upper hd hdc le_rfl _) (hr.upper le_rfl hce he _))
  have ht := mul_le_mul_of_nonneg_left (hw c ⟨hdc.le,hce.le⟩) hK
  dsimp only at hp
  rw [linkCost_strict _ _ hde,kineticLink,linePath_left,hz] at hp
  rw [rationalError,rationalCost_apply _ hde]
  have hH' : 0 ≤ H := le_trans (sub_nonneg.mpr (by exact_mod_cast hd.trans (hde.le.trans he))) hH
  have hh : 0 ≤ H*K^2*(1+‖x‖+‖y‖) := by positivity
  have h₁ : 0 ≤ K*‖x‖ := by positivity
  have h₂ : 0 ≤ K*‖y‖ := by positivity
  linarith only [hp,ht,hh,hK,h₁,h₂]

theorem join_envelopes (hX : RationalComposes X) (hK : 0 ≤ K)
    (hH : (b:ℝ)-(a:ℝ) ≤ H) (hH' : 0 ≤ H)
    (hl : LinearEnvelope X a c K) (hr : LinearEnvelope X c b K) :
    LinearEnvelope X a b (6*K+2*H*K^2) := by
  have he : K ≤ (6*K+2*H*K^2) := by
    have hh : 0 ≤ H*K^2 := by positivity
    linarith
  intro d e hd hde he' x y
  by_cases hc : e ≤ c
  · exact hl.enlarge he d e hd hde hc x y
  by_cases hd' : c ≤ d
  · exact hr.enlarge he d e hd' hde he' x y
  have hdc := lt_of_not_ge hd'
  have hce := lt_of_not_ge hc
  apply abs_le.mpr
  rw [← neg_mul]
  exact ⟨crossing_lower hX hK hH hl hr hd hdc hce he' x y,
    crossing_upper hX hK hH hl hr hd hdc hce he' x y⟩

end FPP3
