module

public import FPP3.Indices.SelectedLaws
public import FPP3.Braids.WhiteMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exact joint reflection in time and orthogonal symmetry in space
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

open IsotropicVariance.Paper.Proofs.Bridge

abbrev PlaneMotion := BraidSpace ≃ₗᵢ[ℝ] BraidSpace

noncomputable def axisMirror (U : PlaneMotion) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  (LinearIsometryEquiv.withLpProdCongr 2 (LinearIsometryEquiv.neg ℝ) U).toAffineIsometryEquiv

theorem axisMirror_apply (U : PlaneMotion) (n W t : ℝ) (x : BraidSpace) :
    axisMirror U (braidPoint n W t x) = braidPoint n W (-t) (U x) := by
  change WithLp.toLp 2 (-(t*n),U (W • x)) = WithLp.toLp 2 (-t*n,W • U x)
  rw [map_smul,neg_mul]

noncomputable def reverseChord (U : PlaneMotion) : C(RealChord,RealChord) :=
  ⟨fun z => ⟨((-z.val.2.1,U z.val.2.2),(-z.val.1.1,U z.val.1.2)),neg_lt_neg z.property⟩,
    ((continuous_subtype_val.snd.fst.neg.prodMk (U.continuous.comp continuous_subtype_val.snd.snd)).prodMk
      (continuous_subtype_val.fst.fst.neg.prodMk (U.continuous.comp continuous_subtype_val.fst.snd))).subtype_mk _⟩

noncomputable def reverseField (U : PlaneMotion) (X : RealField) : RealField :=
  X.comp (reverseChord U)

theorem reverseField_continuous (U : PlaneMotion) : Continuous (reverseField U) :=
  ContinuousMap.continuous_precomp _

theorem reverseField_apply (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (n : ℝ) (ω : WhiteNoiseConfig (Pt 2)) (U : PlaneMotion) :
    reverseField U (realFluctuationField μ hf hσ hb n (whiteAct (axisMirror U) ω)) =
      realFluctuationField μ hf hσ hb n ω := by
  ext ⟨⟨⟨s,x⟩,⟨t,y⟩⟩,hst⟩
  change s < t at hst
  change realFluctuationField μ hf hσ hb n (whiteAct (axisMirror U) ω)
    ⟨((-t,U y),(-s,U x)),neg_lt_neg hst⟩ = _
  rw [realFluctuationField_apply,realFluctuationField_apply,
    ← axisMirror_apply,← axisMirror_apply,white_motion_passage hrad]
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  rw [passageTime_comm hm,neg_sub_neg]

def Reversible (ν : ProbabilityMeasure RealField) : Prop :=
  ∀ U, MeasurePreserving (reverseField U) (ν : Measure RealField) (ν : Measure RealField)

theorem realFluctuationLaw_reversible (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n : ℝ) :
    Reversible (realFluctuationLaw hμ hf hσ ha hb n) := by
  intro U
  have hh := white_motion_preserving hμ (axisMirror U)
  have he := (reverseField_continuous U).measurable
  have hg := realFluctuationField_measurable (μ := μ) hf hσ ha hb n
  let G := realFluctuationField μ hf hσ hb n
  have hw : (reverseField U ∘ G) ∘ whiteAct (axisMirror U) = G :=
    funext fun ω => reverseField_apply hrad hf hσ hb n ω U
  refine ⟨he,?_⟩
  change (μ.map G).map (reverseField U) = μ.map G
  rw [Measure.map_map he hg]
  have hp := Measure.map_map (μ := μ) (he.comp hg) hh.measurable
  rw [hh.map_eq,hw] at hp
  exact hp

end FPP3
