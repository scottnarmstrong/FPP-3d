module

public import FPP3.Slots.Ignition
public import Mathlib.Probability.Independence.Integration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Centered scores of spatially separated changes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable (C : SlotChain ν g z H ε ζ Λ θ δ) {S Q : ℝ}

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

noncomputable def SlotChain.score (u : RationalField) : ℝ := 1 - C.mid.density u

theorem SlotChain.score_meas : Measurable C.score :=
  measurable_const.sub C.mid.density_meas

theorem SlotChain.score_loc :
    Measurable[spatialActionInfo (Metric.closedBall z (Real.sqrt (Λ*H)/2))] C.score :=
  measurable_const.sub (measurable_const.indicator C.mid.space)

theorem SlotChain.score_bound (hq : 1 ≤ Q) (hp : 16/Q ≤ unitTail ν H)
    (u : RationalField) : |C.score u| ≤ Q := by
  have hh := (C.mid.density_le u).trans (C.mid.inv_le (zero_lt_one.trans_le hq) hp)
  unfold SlotChain.score
  exact abs_le.mpr ⟨by linarith only [hh],by linarith only [hq,C.mid.density_nonneg u]⟩

theorem SlotChain.score_zero (hp : 0 < unitTail ν H) :
    (∫ u, C.score u ∂ν.toMeasure) = 0 := by
  have ha := (half_pos hp).trans_le C.mid.mass
  unfold SlotChain.score SlotLayer.density
  rw [integral_sub (integrable_const _) ((integrable_const _).indicator C.mid.ma),
    integral_indicator_const _ C.mid.ma,smul_eq_mul,mul_inv_cancel₀ ha.ne']
  simp

theorem SlotChain.score_orthogonal {z' : BraidSpace}
    (C' : SlotChain ν g z' H ε ζ Λ θ δ) (hν : RationalSpatialIndependence ν)
    (hp : 0 < unitTail ν H) (hd : 2 * (g.W : ℝ) ≤ dist z z') :
    (∫ u, C.score u * C'.score u ∂ν.toMeasure) = 0 := by
  have hi : IndepFun C.score C'.score ν.toMeasure := by
    have hs : ∀ x ∈ Metric.closedBall z (Real.sqrt (Λ*H)/2),
        ∀ y ∈ Metric.closedBall z' (Real.sqrt (Λ*H)/2), 3 * (1:ℝ) < dist x y := by
      intro x hx y hy
      rw [Metric.mem_closedBall] at hx hy
      linarith only [hd,hx,hy,C.scale.large,C.scale.radius,C.scale.height,
        dist_triangle z x z',dist_triangle x y z',dist_comm x z]
    refine indepFun_iff_measure_inter_preimage_eq_mul.mpr fun A B ha hb => ?_
    exact ((indep_iff_forall_indepSet _).mp (hν _ _ _ zero_lt_one hs) _ _
      (C.score_loc ha) (C'.score_loc hb)).measure_inter_eq_mul
  exact (hi.integral_mul_eq_mul_integral C.score_meas.aestronglyMeasurable
    C'.score_meas.aestronglyMeasurable).trans (by rw [C.score_zero hp,zero_mul])

end FPP3
