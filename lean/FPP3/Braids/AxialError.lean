module

public import FPP3.Braids.RecordScales
public import FPP3.Prism.Selection
public import IsotropicVariance.Infra.TimeConstant.SettingBounds
public import IsotropicVariance.Paper.Proofs.Profiles.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dependence on the radius and rescaling of the response
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t L Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

noncomputable def axialError (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (t : ℝ) (ν : WhiteNoiseConfig (Pt 2)) : ℝ :=
  passageTime (convolutionDensity f σ ν) 0 (t • e₁) - t

theorem measurable_axialError (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (t : ℝ) :
    Measurable (axialError f σ t) :=
  (configuration_passage_measurable hf hσ ha hb _ _).sub measurable_const

theorem continuous_axialError (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ν : WhiteNoiseConfig (Pt 2)) :
    Continuous (fun t => axialError f σ t ν) := by
  have hm : Measurable (convolutionDensity f σ ν) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ν)).measurable
  have hc := Profiles.continuous_passageTime hm (B := b) (fun _ => (hb _).2)
  exact (hc.comp (continuous_const.prodMk (continuous_id.smul continuous_const))).sub
    continuous_id

theorem axialError_bound (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ht : 0 ≤ t) (ν : WhiteNoiseConfig (Pt 2)) :
    |axialError f σ t ν| ≤ (b+1)*t := by
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have he := Profiles.passageTime_le_mul_dist (σ := convolutionDensity f σ ν)
    (B := b) (fun _ => (hb _).2) hb'.le 0 (t • e₁)
  rw [dist_zero_left,norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_nonneg ht,mul_one] at he
  unfold axialError
  rw [abs_le]
  have hl := Profiles.passageTime_nonneg (convolutionDensity f σ ν) 0 (t • e₁)
  constructor <;> nlinarith only [he,hl,ht,mul_nonneg hb'.le ht]

theorem passageTime_div_response (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (hu : 0 < u) (x y : Pt 2) (ν : WhiteNoiseConfig (Pt 2)) :
    passageTime (convolutionDensity f (fun z => σ z / u) ν) x y =
      passageTime (convolutionDensity f σ ν) x y / u := by
  simp only [← Infra.TimeConstant.passage_eq_surface]
  exact Infra.TimeConstant.passage_div _ hu x y

theorem axialError_scaled (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (hu : 0 < u) (t Q : ℝ) (ν : WhiteNoiseConfig (Pt 2)) :
    |axialError f (fun z => σ z / u) t ν| / Q =
      |passageTime (convolutionDensity f σ ν) 0 (t • e₁) - u * t| / (u * Q) := by
  unfold axialError
  rw [passageTime_div_response f σ hu,div_sub' hu.ne',abs_div,abs_of_pos hu]
  ring

end FPP3
