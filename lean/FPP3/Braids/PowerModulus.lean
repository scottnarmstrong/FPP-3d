module

public import FPP3.Braids.ToleranceModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A polynomial resolution for fixed accuracy on polynomial position ranges
-/

public section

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
variable {f g : ℝ → ℝ}

theorem powerBound_shortTolerance (hρ : 0 < ρ) (hC : 0 ≤ C) (hε : 0 < ε)
    (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => shortTolerance ρ C (f t) (g t) ε) := by
  have hc := powerBound_const (interpolationFactor_nonneg hρ hC)
  have he := powerBound_const (zero_le_one.trans (dyadicSeries_one (half_pos hρ)))
  have hb := powerBound_const (by norm_num : (0:ℝ) ≤ 32)
  have hp := powerBound_const (inv_nonneg.mpr hε.le)
  exact powerBound_two.mul ((powerBound_one.add (((hc.mul
    ((hg.add hb).add (hb.mul hf))).mul he).mul hp)).rpow (by positivity))

theorem powerBound_modulusResolution (hρ : 0 < ρ) (hC : 0 ≤ C) (hε : 0 < ε) (hD : 0 < D)
    (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => modulusResolution ρ C (f t) (g t) D ε) := by
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  have h₈ := powerBound_const (by norm_num : (0:ℝ) ≤ 8)
  have hk := (powerBound_const (interpolationFactor_nonneg hρ hC)).mul
    (hg.add (powerBound_const (by norm_num : (0:ℝ) ≤ 32)))
  have hd := powerBound_const hD.le
  have hh := powerBound_comparisonRadius hk hf hd
  have he := powerBound_shortTolerance hρ hC hε hh hg
  exact (powerBound_spatialResolution hh ((h₈.mul hd).add (h₃.mul he))).mul
    (powerBound_const (inv_nonneg.mpr hε.le))

theorem modulusResolution_pos (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B)
    (hv : 0 ≤ v) (hD : 0 < D) (he : 0 < ε) : 0 < modulusResolution ρ C B v D ε := by
  have hf := interpolationFactor_nonneg hρ hC
  have hk : 0 ≤ interpolationFactor ρ C * (v+32) := by positivity
  have hh := hB.trans (comparisonRadius_ge hk hB D)
  exact mul_pos (spatialResolution_pos hh (comparisonResolution_pos hD
    (shortTolerance_pos hρ hC hh hv he))) (inv_pos.mpr he)

theorem power_modulus (hρ : 0 < ρ) (hr : ρ ≤ 1) (hε : 0 < ε) (hD : 0 < D)
    (hf : PowerBound f) :
    ∃ α : ℝ, 0 ≤ α ∧ ∀ᶠ t : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ (o : ℚ) (H δ : ℝ), H ≤ f t → δ ≤ 1/t^α →
      (ν : Measure RationalField).real {X | ¬ RationalModulus X o (o+1) (1/D) H δ ε} ≤
        5000*exp (-t) := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ hr
  let η := min 1 (ε/6)
  have he : 0 < η := by unfold η; positivity
  obtain ⟨α,hα,hf'⟩ := powerBound_modulusResolution hρ hC.le he hD hf powerBound_id
  obtain ⟨_,_,hg⟩ := hf
  refine ⟨α,hα,?_⟩
  filter_upwards [hf',hg,eventually_ge_atTop (0:ℝ)] with t ht hu hv
  intro ν hν o H δ hH hδ
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans (hh ν hν o t hv)
  filter_upwards [hν.1] with X hX
  intro hx hi
  have hη := hδ.trans (one_div_le_one_div_of_le
    (modulusResolution_pos hρ hC.le hu.1 hv hD he) ht.2)
  have h₀ := modulusResolution_spec hX.1 hi hρ hC.le hu.1 hv hD he (min_le_left _ _) hη
  apply hx
  intro a b c d ha hb ht hc hd hu x y p q hx hy hp hq h₃ h₄ h₅ h₆
  exact (h₀ _ _ _ _ ha hb ht hc hd hu x y p q (hx.trans hH) (hy.trans hH)
    (hp.trans hH) (hq.trans hH) h₃ h₄ h₅ h₆).trans
      (by linarith only [show η ≤ ε/6 from min_le_right _ _])

end FPP3
