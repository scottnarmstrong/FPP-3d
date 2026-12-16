module

public import FPP3.Area.Index
public import FPP3.Scaling.CommonLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Triangles in subsequential limits of the isotropic continuum model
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

/-- Every subsequential field has the area identity. There is also
one such field on which a three-path estimate would bound the upper
growth index of the original model. -/
theorem continuum_triangles (hμ : IsWhiteNoise id μ)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ (u : ℝ) (hu : 0 < u),
      let g := fun z => σ z / u
      let V := realFluctuationLaw hμ hf (hσ.continuous.div_const u)
        (div_pos ha hu) (response_bounds_div hb hu)
      let A := axisFluctuation μ id f g
      NormalizedDirection μ f g ∧
      (∀ ν, IsScalingLimit V ν → ∀ t : ℝ, 0 < t → t < 1 → ∀ x y z,
        (Integrable (cutArea t x y z) (ν : Measure RealField) ∧
          ∫ X, cutArea t x y z X ∂(ν : Measure RealField) = (1-t)^2 * planarArea x y z) ∧
        ∀ r : ℝ, 0 ≤ r → r < (1-t)^2 * planarArea x y z →
          ∃ E : Set RealField, MeasurableSet E ∧ 0 < (ν : Measure RealField) E ∧
            ∀ X ∈ E, r < cutArea t x y z X ∧ ThreeSeparate t x y z X) ∧
      ∃ ν, IsScalingLimit V ν ∧ FieldExponent ν (upperIndex A) ∧
        ∀ d j, TripleEstimate ν d j → (j+1-d) * upperIndex A ≤ 1+d := by
  obtain ⟨ε,K,c,c₀,c₁,_,hK,hc,hc₀,hc₁,hw⟩ := common_axis_limits
  obtain ⟨T,u,hu,hT,hN,hp,h⟩ := hw hμ hpos hrad hf hI hσ ha hb hder hsign
  have hr := realFluctuationLaw_reversible hμ hrad hf (hσ.continuous.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu)
  refine ⟨u,hu,hN,?_,h.triple_index hp hT hc hK hc₀ hc₁ hr⟩
  intro ν hν t hs ht x y z
  exact ⟨h.signed_area hK hν (hν.reversible hr) hs ht x y z,
    fun _ ha he => h.three_disjoint hK hν (hν.reversible hr) hs ht ha he⟩

end FPP3
