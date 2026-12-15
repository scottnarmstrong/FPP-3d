module

public import FPP3.Braids.UniformPairComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An explicit endpoint modulus at any prescribed tolerance
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}

noncomputable def shortTolerance (ρ C B v ε : ℝ) : ℝ :=
  2 * (1 + holderFactor ρ C B v * ε⁻¹)^(ρ/2)⁻¹

theorem shortTolerance_pos (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B)
    (hv : 0 ≤ v) (he : 0 < ε) : 0 < shortTolerance ρ C B v ε := by
  have hh := holderFactor_nonneg hρ hC hB hv
  unfold shortTolerance
  positivity

theorem RationalInterpolation.short_tolerance (h : RationalInterpolation X o ρ C v)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v) (he : 0 < ε) :
    ShortCorrection X o (o+1) B (1/shortTolerance ρ C B v ε) ε := by
  intro a b ha hab hb ht x y hx hy
  have hu : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have hh := power_cutoff hu hρ
    (mul_nonneg (holderFactor_nonneg hρ hC hB hv) (inv_nonneg.mpr he.le)) ht
  refine (h.holder hρ hC hB hv ha hab hb hx hy).trans ?_
  apply le_of_mul_le_mul_right _ (inv_pos.mpr he)
  rw [mul_inv_cancel₀ he.ne',mul_right_comm]
  exact hh

noncomputable def modulusResolution (ρ C B v D ε : ℝ) : ℝ :=
  let H := comparisonRadius (interpolationFactor ρ C * (v+32)) B D
  spatialResolution H (comparisonResolution D (shortTolerance ρ C H v ε)) * ε⁻¹

theorem tolerance_slope (hH : 0 ≤ H) (hD : 0 < D) (he : 0 < ε) (he' : ε ≤ 1)
    (hη : η ≤ 1/(spatialResolution H D * ε⁻¹)) :
    η ≤ (1/D)/2 ∧ kineticSlope H (1/D)*η ≤ ε := by
  have he₀ := spatialResolution_pos hH hD
  have he₁ : η ≤ 1/spatialResolution H D * ε := hη.trans_eq (by field_simp)
  obtain ⟨hl,hu⟩ := spatialResolution_bounds hH hD
  refine ⟨he₁.trans ((mul_le_of_le_one_right (by positivity) he').trans hl),?_⟩
  refine (mul_le_mul_of_nonneg_left he₁ (kineticSlope_nonneg hH (by positivity))).trans ?_
  rw [← mul_assoc]
  exact mul_le_of_le_one_left he.le hu

theorem modulusResolution_spec (hc : RationalComposes X)
    (h : RationalInterpolation X o ρ C v)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v) (hD : 0 < D)
    (he : 0 < ε) (he' : ε ≤ 1) (hη : η ≤ 1/modulusResolution ρ C B v D ε) :
    RationalModulus X o (o+1) (1/D) B η (6*ε) := by
  let K := interpolationFactor ρ C * (v+32)
  let H := comparisonRadius K B D
  let s := shortTolerance ρ C H v ε
  have hf := interpolationFactor_nonneg hρ hC
  have hk : 0 ≤ K := by unfold K; positivity
  have hh : B ≤ H := comparisonRadius_ge hk hB D
  have hH := hB.trans hh
  have hs : 0 < s := shortTolerance_pos hρ hC hH hv he
  have hR := comparisonResolution_pos hD hs
  obtain ⟨hl,hu⟩ := comparisonResolution_bounds hD hs
  obtain ⟨h₁,h₂⟩ := tolerance_slope hH hR he he' hη
  have hg := rational_modulus_estimate hc
    (comparison_minima hc (rational_linear_envelope hρ hC hv h) hk hB hD) hh
    (h.short_tolerance hρ hC hH hv he) (by positivity) (by positivity) hl hu h₁
  have hem : 1/(2*D) ≤ 1/D := one_div_le_one_div_of_le hD (by linarith)
  intro a b c d ha hb ht hc hd hu x y p q hx hy hp hq h₃ h₄ h₅ h₆
  exact (hg _ _ _ _ ha hb (hem.trans ht) hc hd (hem.trans hu) _ _ _ _
    hx hy hp hq h₃ h₄ h₅ h₆).trans (by linarith only [h₂])

end FPP3
