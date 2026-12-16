module

public import FPP3.Layer.Exceptional
public import FPP3.Portal.Scales
import FPP3.Braids.TranslateRoute
import FPP3.Braids.RouteCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Constructing one slot layer

A confined crossing at the chosen center has at least half the unit-tail
mass. Its lowering keeps the old field on the exterior. Off the localized
exceptional event the lowered pair satisfies the deterministic hypotheses.
-/

public section

open MeasureTheory ProbabilityTheory Set Metric Real

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ H ε ζ Λ δ θ : ℝ} {W : ℚ}

private theorem SlowBase.layer_mass (hν : SlowBase ν ρ)
    (hf : SlowFastCrossing ν H ε ζ δ Λ) (hδ : δ ≤ 1 / 2) (o : ℚ) (z : BraidSpace) :
    unitTail ν H / 2 ≤ (ν : Measure RationalField).real
      (confinedCrossing (closedBall z (√(Λ * H) / 2)) o (o + 1) z z (-H)) := by
  have ht : o < o + 1 := by linarith
  have h := hν.stationary 0 z
  have hl := mul_le_mul_of_nonneg_right hδ (unitTail_nonneg ν H)
  refine le_trans (b := (1 - δ) * unitTail ν H) (by linarith only [hl]) ((hf o).2.trans ?_)
  rw [measureReal_def, ← h.measure_preimage
    (ballCrossing_measurable ht (√(Λ * H) / 2) (-H)).nullMeasurableSet]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.regular] with X hX
  intro hc
  change translateRational 0 z X ∈ confinedCrossing (closedBall 0 (√(Λ * H) / 2))
    o (o + 1) 0 0 (-H) at hc
  simpa only [add_zero, zero_add] using translated_confined hX.2.1 ht.le hc

private theorem SlowBase.layer_regular (hν : SlowBase ν ρ)
    {A : Set RationalField} {R : ProbabilityMeasure (RationalField × RationalField)}
    (h : Lowering ν A R) :
    ∀ᵐ t ∂R.toMeasure, RegularField t.1 ∧ RegularField t.2 :=
  (h.1.quasiMeasurePreserving.ae hν.regular).and
    (h.2.1.quasiMeasurePreserving.ae (ae_iff.mpr (cond_absolutelyContinuous (ae_iff.mp hν.regular))))

theorem SlowLaw.layer_exists (hν : SlowLaw ν ρ) (hS : PortalScale W H ε ζ Λ θ)
    (hδ : 0 < δ) (hδ' : δ ≤ 1 / 2) (hf : SlowFastCrossing ν H ε ζ δ Λ)
    (hp : 0 < unitTail ν H) (o : ℚ) (z : BraidSpace) :
    Nonempty (SlotLayer ν o z H ε ζ Λ δ) := by
  have ht : o < o + 1 := by linarith
  let V := closedBall z (√(Λ * H) / 2)
  let A := confinedCrossing V o (o + 1) z z (-H)
  have hs : MeasurableSet[spatialActionInfo V] A :=
    confinedCrossing_spatial isClosed_closedBall ht _ _ _
  have ha : MeasurableSet A := spatialActionInfo_le _ _ hs
  have hv : restrictRational o (o + 1 : ℚ) ⁻¹' A = A :=
    windowHit_restrict le_rfl le_rfl _ _ _
  have hm := hν.base.layer_mass hf hδ' o z
  have hn : (ν : Measure RationalField) A ≠ 0 :=
    (measureReal_ne_zero_iff (measure_ne_top _ _)).mp ((half_pos hp).trans_le hm).ne'
  obtain ⟨B, hb, hu, hb', he⟩ := hν.base.layer_exceptional hf o z
  have hr := Real.sqrt_pos.mpr hS.pos
  have hd : ∀ x ∈ V, ∀ y ∈ (ball z √(Λ * H))ᶜ, 3 * (δ * √(Λ * H) / 8) < dist x y := by
    intro x hx y hy
    have hx' := mem_closedBall.mp hx
    have hy' := not_lt.mp (mt mem_ball.mpr hy)
    rw [dist_comm x y]
    linarith only [hx', hy', hr, dist_triangle y x z, mul_le_mul_of_nonneg_right hδ' hr.le]
  obtain ⟨R, hl⟩ := local_lowering hν.base.associated hν.base.independent hν.base.spatial
    (show 0 < δ * √(Λ * H) / 8 by positivity) hd isOpen_ball.isClosed_compl
    hs hv (windowHit_lower _ _ _ _ _) hn
  refine ⟨⟨A, B, R, ha, hb, hm, hu, hl, ?_, ?_, he, hs⟩⟩
  · filter_upwards [hν.base.layer_regular hl.1, hl.1.2.2, hl.2] with t hreg hle hloc
    exact fun h => ⟨hreg.1, hreg.2, hle, hloc.2.1, hloc.2.2,
      confinedCrossing_price ht hloc.1, mt (hb' _) h⟩
  intro s t E h
  exact hv ▸ layer_exterior_restriction E h ha

noncomputable def SlowLaw.layer (hν : SlowLaw ν ρ) (hS : PortalScale W H ε ζ Λ θ)
    (hδ : 0 < δ) (hδ' : δ ≤ 1 / 2) (hf : SlowFastCrossing ν H ε ζ δ Λ)
    (hp : 0 < unitTail ν H) (o : ℚ) (z : BraidSpace) : SlotLayer ν o z H ε ζ Λ δ :=
  Classical.choice (hν.layer_exists hS hδ hδ' hf hp o z)

end FPP3
