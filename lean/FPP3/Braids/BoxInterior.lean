module

public import FPP3.Braids.BoxField
public import FPP3.Braids.LocalCrossingEvent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Observing a conditioning box from a larger cylinder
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}


theorem boxField_action_preimage (hr : 0 < r) (W : ℝ) (hQ : 0 < Q)
    (t : ℚ) (z : BraidSpace) (hab : a ≤ b) (L : Set RationalTrajectory) (D : ℝ) :
    boxField hr W Q t z ⁻¹' actionHit L (Icc a b) a b D =
      actionHit (worldTrack W r t z '' L)
        (Icc (worldTime r t a) (worldTime r t b)) (worldTime r t a) (worldTime r t b)
          (D*Q) := by
  ext X
  constructor
  · rintro ⟨w,hw,h⟩
    exact ⟨_,⟨w,hw,rfl⟩,(boxField_action hr hQ t z hab).mp h⟩
  rintro ⟨_,⟨w,hw,rfl⟩,h⟩
  exact ⟨_,hw,(boxField_action hr hQ t z hab).mpr h⟩

theorem boxField_spatial (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (t : ℚ) (z : BraidSpace) (E : Set BraidSpace) :
    @Measurable _ _ (spatialActionInfo (worldPoint W z '' E))
      (spatialActionInfo E) (boxField hr W Q t z) := by
  refine @measurable_generateFrom RationalField RationalField
    (spatialActionInfo (worldPoint W z '' E)) (spatialEvents E)
    (boxField hr W Q t z) ?_
  rintro A ⟨a,b,B,H,D,G,hab,hH,hG,hs,rfl⟩
  rw [boxField_action_preimage hr W hQ _ _ hab.le]
  exact actionHit_spatial (worldTime_strict hr t hab)
    (div_nonneg (mul_nonneg hW.le hH) (sqrt_nonneg _))
    (hG.image (worldTrack_continuous _ _ _ _)) (worldTrack_window hr hW _ _ hs) _

theorem boxField_restricted (W Q : ℝ) (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (X : RationalField)
    (ha : u ≤ (r:ℝ)*c+(t:ℝ)) (hb : (r:ℝ)*d+(t:ℝ) ≤ v) :
    restrictRational c d (boxField hr W Q t z (restrictRational u v X)) =
      restrictRational c d (boxField hr W Q t z X) := by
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
    rw [boxField_eval,boxField_eval,restrictRational_eq hl hq]
  rw [restrictRational_zero hh,restrictRational_zero hh]

theorem boxField_events (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (ha : u ≤ (r:ℝ)*c+(t:ℝ)) (hb : (r:ℝ)*d+(t:ℝ) ≤ v)
    (he : worldPoint W z '' E ⊆ E')
    (hA : A ∈ interiorEvents c d E) :
    boxField hr W Q t z ⁻¹' A ∈ interiorEvents u v E' := by
  obtain ⟨hm,h,hl⟩ := hA
  refine ⟨spatialActionInfo_mono he _ (boxField_spatial hr hW hQ t z E hm),?_,?_⟩
  · ext X
    have hh (Y : RationalField) : Y ∈ A ↔ restrictRational c d Y ∈ A :=
      (Set.ext_iff.mp h Y).symm
    rw [mem_preimage,mem_preimage,mem_preimage,hh,hh (boxField hr W Q t z X),
      boxField_restricted _ _ _ _ _ _ ha hb]
  intro X Y hXY
  apply hl
  rintro i ⟨x,y⟩
  rw [boxField_eval,boxField_eval]
  exact div_le_div_of_nonneg_right (hXY _ _) hQ.le

theorem boxField_interior (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (ha : u ≤ (r:ℝ)*c+(t:ℝ)) (hb : (r:ℝ)*d+(t:ℝ) ≤ v)
    (he : worldPoint W z '' E ⊆ E') :
    @Measurable _ _ (interiorInfo u v E') (interiorInfo c d E) (boxField hr W Q t z) := by
  refine @measurable_generateFrom RationalField RationalField (interiorInfo u v E')
    (interiorEvents c d E) _ ?_
  exact fun _ hh => MeasurableSpace.measurableSet_generateFrom
    (boxField_events hr hW hQ ha hb he hh)

end FPP3
