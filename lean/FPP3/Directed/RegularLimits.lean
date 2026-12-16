module

public import FPP3.Directed.RealGeodesic
public import FPP3.Indices.SelectedLaws
public import FPP3.Braids.RecordAssociation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Composition and continuous geodesics in every scaling limit
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

theorem SpaceTimeLimits.restricted (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) :
    let Q := ν.map restrictTimes
    (∀ᵐ X ∂(Q : Measure RationalField), RegularField X) ∧
    RationalStationary Q ∧ RationalShearInvariant Q ∧ RationalIndependent Q ∧
      RationalPressure Q ∧ RationalAssociated Q := by
  obtain ⟨L,hL,hν⟩ := hν
  obtain ⟨μ,he,hμ,_,_,ha,_⟩ := (h.2.2 L ν hL hν).2.2
  obtain ⟨hr,ht,hs,hi,hp,_⟩ := hμ
  have hq := inv_pos.mpr hK
  have hw := sqrt_pos_of_pos hq
  have hu : (√(K⁻¹))^2 = ((1 : ℚ):ℝ)*K⁻¹ := by rw [Rat.cast_one,one_mul,sq_sqrt hq.le]
  dsimp only
  rw [he,varianceLaw]
  refine ⟨?_,stretch_stationary ht _ _ _,stretch_shear_invariant hs _ hw hq hu,
    stretch_independent hi _ _ _,stretch_pressure hp _ hw hq,stretch_associated ha _ hw hq⟩
  rw [stretchLaw_ae _ _ hw hq]
  exact hr.mono fun _ hx => stretch_regular _ hw hq hu hx

/-- A single event of probability one works for all real times and all
spatial endpoints. The assertion includes attainment in the composition law. -/
theorem SpaceTimeLimits.geodesics (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) :
    ∀ᵐ X ∂(ν : Measure RealField), CostComposes (realCost X) ∧
      (∀ a b : ℝ, ∃ K : ℝ, 0 ≤ K ∧ RealEnvelope X a b K) ∧ HasRealGeodesics X := by
  have hr := (h.restricted hK hν).1
  have hX := ae_of_ae_map (μ := (ν : Measure RealField))
    restrictTimes_continuous.measurable.aemeasurable hr
  filter_upwards [hX] with X hreg
  have hc := real_composes hreg.1 hreg.2.1
  exact ⟨hc,real_envelope hreg.2.1,real_geodesics hc hreg.2.1⟩

end FPP3
