module

public import FPP3.Orbit.ZoomLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The time rescalings act by multiplication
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

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ρ w u v h : ℝ} {X : RealField}

theorem zoom_bias (ν : ProbabilityMeasure RealField) (ht : 0 < t) (hs : 0 < s) :
    fieldBias (zoomLaw ν ht) hs =
      fieldBias ν (mul_pos ht hs) / fieldFluctuation ν ht := by
  have hc := (zoomField_continuous ht (fieldFluctuation ν ht)).measurable
  simp only [zoomLaw,fieldBias,ProbabilityMeasure.toMeasure_map]
  rw [integral_map hc.aemeasurable (realOrigin_continuous hs).aestronglyMeasurable]
  simp only [zoom_origin,inv_mul_eq_div,integral_div]

theorem zoom_amplitude (ν : ProbabilityMeasure RealField) (ht : 0 < t) (hs : 0 < s) :
    fieldFluctuation (zoomLaw ν ht) hs =
      fieldFluctuation ν (mul_pos ht hs) / fieldFluctuation ν ht := by
  have hc := (zoomField_continuous ht (fieldFluctuation ν ht)).measurable
  unfold fieldFluctuation at hc
  unfold zoomLaw fieldFluctuation
  rw [ProbabilityMeasure.toMeasure_map,variance_map (realOrigin_continuous hs).measurable.aemeasurable
    hc.aemeasurable]
  simp only [Function.comp_def,zoom_origin,variance_const_mul,Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq (inv_nonneg.mpr (Real.sqrt_nonneg _))]
  rw [inv_mul_eq_div]

theorem zoom_comp (ht : 0 < t) (hs : 0 < s) (hu : 0 ≤ u) (v : ℝ) :
    zoomField hs v ∘ zoomField ht u = zoomField (mul_pos ht hs) (u*v) := by
  funext X
  ext ⟨⟨⟨l,x⟩,⟨m,y⟩⟩,hl⟩
  have he : √(t*u)*√(s*v) = √(t*s*(u*v)) := by
    rw [← Real.sqrt_mul (mul_nonneg ht.le hu),show t*u*(s*v) = t*s*(u*v) by ring]
  simp only [Function.comp_apply,zoomField_apply,smul_smul,he,← mul_assoc,
    mul_inv_rev]

theorem zoom_law_mul (ht : 0 < t) (hs : 0 < s) (hp : 0 < fieldFluctuation ν ht) :
    zoomLaw (zoomLaw ν ht) hs = zoomLaw ν (mul_pos ht hs) := by
  let a := fieldFluctuation ν ht
  let b := fieldFluctuation ν (mul_pos ht hs)
  rw [zoomLaw,zoom_amplitude]
  apply ProbabilityMeasure.toMeasure_injective
  change ((ν : Measure RealField).map (zoomField ht a)).map (zoomField hs (b/a)) =
    (ν : Measure RealField).map (zoomField (mul_pos ht hs) b)
  rw [Measure.map_map (zoomField_continuous _ _).measurable
    (zoomField_continuous _ _).measurable,zoom_comp ht hs hp.le,
    mul_div_cancel₀ _ hp.ne']

theorem zoom_field_one : zoomField zero_lt_one 1 = id := by
  funext X
  ext ⟨⟨⟨l,x⟩,⟨m,y⟩⟩,hl⟩
  simp only [zoomField_apply,id_eq,one_mul,sqrt_one,one_smul,inv_one]

theorem zoom_law_one (hp : ProfileBounds ν c c₀ c₁ α β) : zoomLaw ν zero_lt_one = ν := by
  apply ProbabilityMeasure.toMeasure_injective
  rw [zoomLaw,fieldFluctuation,hp.1,sqrt_one,zoom_field_one,ProbabilityMeasure.toMeasure_map,
    Measure.map_id]

end FPP3
