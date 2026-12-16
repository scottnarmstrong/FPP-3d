module

public import FPP3.Orbit.Dilate
public import FPP3.Scaling.CommonLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exact change of the longitudinal observation scale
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

/-- The factor on both spatial coordinates is fixed by the kinetic energy. -/
noncomputable def zoomField (ht : 0 < t) (r : ℝ) : RealField → RealField :=
  dilate ht (√(t*r)) r⁻¹

theorem zoomField_continuous (ht : 0 < t) (r : ℝ) :
    Continuous (zoomField ht r) := dilate_continuous ht _ _

theorem zoomField_apply (ht : 0 < t) (r : ℝ) (X : RealField) {l m : ℝ} (hl : l < m)
    (x y : BraidSpace) :
    zoomField ht r X ⟨((l,x),(m,y)),hl⟩ =
      r⁻¹ * X ⟨((t*l,√(t*r) • x),(t*m,√(t*r) • y)),mul_lt_mul_of_pos_left hl ht⟩ := rfl

theorem zoom_point (ht : 0 < t) (hn : 0 < n) (hu : 0 < u) (v s : ℝ) (x : BraidSpace) :
    braidPoint n (√(n*u)) (t*s) (√(t*(v/u)) • x) =
      braidPoint (t*n) (√(t*n*v)) s x := by
  unfold braidPoint
  rw [smul_smul,← Real.sqrt_mul (mul_pos hn hu).le,
    show n*u*(t*(v/u)) = t*n*v by field_simp,show t*s*n = s*(t*n) by ring]

theorem realFluctuationField_zoom (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : 0 < t) (hn : 0 < n) (hu : 0 < axisFluctuation μ id f σ n) :
    let A := axisFluctuation μ id f σ
    zoomField ht (A (t*n) / A n) ∘ realFluctuationField μ hf hσ hb n =
      realFluctuationField μ hf hσ hb (t*n) := by
  intro B
  funext ω
  ext ⟨⟨⟨l,x⟩,⟨m,y⟩⟩,hl⟩
  change l < m at hl
  unfold B
  simp only [Function.comp_apply,zoomField_apply,realFluctuationField_apply,zoom_point ht hn hu]
  rw [show (t*m-t*l)*n = (m-l)*(t*n) by ring]
  rw [inv_div,div_mul_div_comm,mul_comm (axisFluctuation μ id f σ n),
    mul_div_mul_right _ _ hu.ne']

theorem realFluctuationLaw_zoom (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : 0 < t) (hn : 0 < n) (hu : 0 < axisFluctuation μ id f σ n) :
    let A := axisFluctuation μ id f σ
    let V := realFluctuationLaw hμ hf hσ ha hb
    (V n).map (zoomField ht (A (t*n) / A n)) = V (t*n) := by
  intro B G
  apply ProbabilityMeasure.toMeasure_injective
  change (μ.map (realFluctuationField μ hf hσ hb n)).map
    (zoomField ht (B (t*n) / B n)) = μ.map (realFluctuationField μ hf hσ hb (t*n))
  rw [Measure.map_map (zoomField_continuous _ _).measurable
    (realFluctuationField_measurable hf hσ ha hb _),realFluctuationField_zoom hf hσ hb ht hn hu]

end FPP3
