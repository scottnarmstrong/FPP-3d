module

public import FPP3.Braids.WorldWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Interior observations of a local field seen from the original field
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
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}


theorem localField_eval (ν : ProbabilityMeasure RationalField) (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (i : RationalStep) (x y : BraidSpace) :
    localField ν hr t z X i (x,y) = X (translateStep t (stretchStep hr i))
      (worldPoint (localWidth ν r) z x,worldPoint (localWidth ν r) z y) / localGauge ν r := rfl

theorem FieldLe.localField (h : FieldLe X Y) (hr : 0 < r) (hQ : 0 < localGauge ν r)
    (t : ℚ) (z : BraidSpace) :
    FieldLe (FPP3.localField ν hr t z X) (FPP3.localField ν hr t z Y) := by
  rintro i ⟨x,y⟩
  rw [localField_eval,localField_eval]
  exact div_le_div_of_nonneg_right (h _ _) hQ.le

theorem localField_restricted (ν : ProbabilityMeasure RationalField) (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (X : RationalField)
    (ha : u ≤ (r:ℝ)*c+(t:ℝ)) (hb : (r:ℝ)*d+(t:ℝ) ≤ v) :
    restrictRational c d (localField ν hr t z (restrictRational u v X)) =
      restrictRational c d (localField ν hr t z X) := by
  funext i
  by_cases hh : c ≤ stepStart i ∧ stepEnd i ≤ d
  · have hp : (0:ℝ) < r := by exact_mod_cast hr
    have hl : u ≤ stepStart (translateStep t (stretchStep hr i)) := by
      rw [translateStep_start,stretchStep_start]
      exact ha.trans (add_le_add_left (mul_le_mul_of_nonneg_left hh.1 hp.le) _)
    have hq : stepEnd (translateStep t (stretchStep hr i)) ≤ v := by
      rw [translateStep_end,stretchStep_end]
      exact (add_le_add_left (mul_le_mul_of_nonneg_left hh.2 hp.le) _).trans hb
    rw [restrictRational_eq hh.1 hh.2,restrictRational_eq hh.1 hh.2]
    apply ContinuousMap.ext
    rintro ⟨x,y⟩
    rw [localField_eval,localField_eval,restrictRational_eq hl hq]
  rw [restrictRational_zero hh,restrictRational_zero hh]

theorem localField_interior (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (ha : u ≤ (r:ℝ)*c+(t:ℝ)) (hb : (r:ℝ)*d+(t:ℝ) ≤ v)
    (he : worldPoint (localWidth ν r) z '' E ⊆ E') :
    @Measurable _ _ (interiorInfo u v E') (interiorInfo c d E) (localField ν hr t z) := by
  refine @measurable_generateFrom RationalField RationalField (interiorInfo u v E')
    (interiorEvents c d E) (localField ν hr t z) ?_
  rintro A ⟨hm,h,hl⟩
  refine MeasurableSpace.measurableSet_generateFrom
    ⟨spatialActionInfo_mono he _ (localField_spatial hr hW hQ t z E hm),?_,?_⟩
  · ext X
    have hh (Y : RationalField) : Y ∈ A ↔ restrictRational c d Y ∈ A :=
      (Set.ext_iff.mp h Y).symm
    rw [mem_preimage,mem_preimage,mem_preimage,hh,hh (localField ν hr t z X),
      localField_restricted _ _ _ _ _ ha hb]
  exact fun _ _ h' => hl _ _ (h'.localField hr hQ t z)

end FPP3
