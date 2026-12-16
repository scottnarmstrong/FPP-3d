module

public import FPP3.Directed.ReflectionLaw
public import FPP3.Directed.NoiseSheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Reversibility and rotation invariance in the limit
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem IsScalingLimit.reversible {V : ℝ → ProbabilityMeasure RealField}
    (hν : IsScalingLimit V ν) (hV : ∀ n, Reversible (V n)) : Reversible ν := by
  obtain ⟨L,_,hν⟩ := hν
  intro U
  have hc := reverseField_continuous U
  have he := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hν hc
  have hh : ν.map (reverseField U) = ν := by
    refine tendsto_nhds_unique he ?_
    exact hν.congr fun j => (Subtype.ext (hV (L j) U).map_eq).symm
  exact ⟨hc.measurable,congrArg ProbabilityMeasure.toMeasure hh⟩

theorem continuum_reversible (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hν : IsScalingLimit (realFluctuationLaw hμ hf hσ ha hb) ν) : Reversible ν :=
  hν.reversible (realFluctuationLaw_reversible hμ hrad hf hσ ha hb)

noncomputable def spatialTurn (U : PlaneMotion) (X : RealField) : RealField :=
  reverseField U (reverseField (LinearIsometryEquiv.refl ℝ _) X)

theorem spatialTurn_apply (U : PlaneMotion) (X : RealField) (h : s < t) (x y : BraidSpace) :
    spatialTurn U X ⟨((s,x),(t,y)),h⟩ = X ⟨((s,U x),(t,U y)),h⟩ := by
  change X ⟨((- -s,U x),(- -t,U y)),_⟩ = _
  simp only [neg_neg]

theorem Reversible.turn (h : Reversible ν) (U : PlaneMotion) :
    MeasurePreserving (spatialTurn U) (ν : Measure RealField) (ν : Measure RealField) :=
  (h U).comp (h (LinearIsometryEquiv.refl ℝ _))

theorem reverse_interval (ht : 0 < t) (X : RealField) (x y : BraidSpace) :
    noiseSheet ht (reverseField (LinearIsometryEquiv.refl ℝ _) (translateReal (t+t) 0 X)) (x,y) =
      noiseSheet (lt_add_of_pos_right t ht) X (y,x) := by
  change X ⟨((-t+(t+t),y+0),(-(0:ℝ)+(t+t),x+0)),_⟩ - kinetic (t-0) x y =
    X ⟨((t,y),(t+t,x)),_⟩ - kinetic (t+t-t) y x
  simp only [show -t+(t+t) = t by ring,neg_zero,zero_add,add_zero,sub_zero,
    add_sub_cancel_right,kinetic,dist_comm x y]

end FPP3
