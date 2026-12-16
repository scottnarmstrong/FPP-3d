module

public import FPP3.Directed.OptimalSplit
public import FPP3.Directed.OnePoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The gain from optimizing the intermediate point
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

open scoped ENNReal

/-- The penalty is the sum of the two kinetic costs. The dense sequence
gives a countable observation even away from the support of the law. -/
noncomputable def siteGain (d : ℝ) (F : SitePotential) : ℝ :=
  (⨆ i : ℕ, ENNReal.ofReal
    (F 0 - (F (denseSeq BraidSpace i) + ‖denseSeq BraidSpace i‖ ^ 2 / d))).toReal

theorem siteGain_measurable (d : ℝ) : Measurable (siteGain d) := by
  refine Measurable.ennreal_toReal (Measurable.iSup fun i => ?_)
  exact ((continuous_eval_const 0).measurable.sub
    ((continuous_eval_const _).measurable.add_const _)).ennreal_ofReal

theorem siteGain_value (d : ℝ) (F : SitePotential) (m : ℝ)
    (hl : ∀ z, m ≤ F z + ‖z‖^2/d) (he : ∃ z, m = F z + ‖z‖^2/d) :
    siteGain d F = F 0 - m := by
  let G (z : BraidSpace) := ENNReal.ofReal (F 0 - (F z + ‖z‖^2/d))
  have hc : Continuous G := ENNReal.continuous_ofReal.comp
    (continuous_const.sub (F.continuous.add
      ((continuous_id.norm.pow 2).div_const d)))
  have hh (z) : G z ≤ ⨆ i, G (denseSeq BraidSpace i) :=
    (denseRange_denseSeq BraidSpace).induction_on z (isClosed_le hc continuous_const)
      fun i => le_iSup (fun i => G (denseSeq BraidSpace i)) i
  have h₀ : m ≤ F 0 := by simpa only [norm_zero,zero_pow (by decide : 2 ≠ 0),
    zero_div,add_zero] using hl 0
  have hu : (⨆ i, G (denseSeq BraidSpace i)) = ENNReal.ofReal (F 0 - m) := by
    refine le_antisymm (iSup_le fun i => ENNReal.ofReal_le_ofReal (sub_le_sub_left (hl _) _)) ?_
    obtain ⟨z,hz⟩ := he
    rw [hz]
    exact hh z
  exact (congrArg ENNReal.toReal hu).trans (ENNReal.toReal_ofReal (sub_nonneg.mpr h₀))

theorem siteGain_split (hs : 0 < t) (ht : t < t+t) (X : RealField)
    (hc : CostComposes (realCost X)) :
    siteGain t (splitNoise hs ht 0 0 X) =
      realOrigin hs X + pointNoise ht 0 0 X - realOrigin (hs.trans ht) X := by
  have hk (z : BraidSpace) : kinetic (t-0) 0 z + kinetic (t+t-t) z 0 = ‖z‖^2/t := by
    simp only [kinetic,dist_zero_left,dist_zero_right,sub_zero,add_sub_cancel_right]
    ring
  have he (z) := splitNoise_restore hs ht X 0 0 z
  simp only [hk] at he
  have h₀ : splitNoise hs ht 0 0 X 0 = realOrigin hs X + pointNoise ht 0 0 X := by
    rw [← pointNoise_zero hs]
    rfl
  rw [← h₀]
  obtain ⟨hl,z,hz⟩ := hc 0 t (t+t) hs ht 0 0
  simp only [realCost_apply X (hs.trans ht)] at hl hz
  exact siteGain_value _ _ _ (fun z => (hl z).trans_eq (he z).symm)
    ⟨z,hz.trans (he z).symm⟩

end FPP3
