module

public import FPP3.Prism.WindowHeatTransfer
public import FPP3.Prism.QuarticProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The change of law with a scaled block energy
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {F : (ι → ℝ) → ℝ} {β : Finset ι} {L θ : ℝ} {T : Set ι}
    {w : WhiteNoiseConfig (Pt 2)}

theorem heatSlope_scale (u t : ℝ) (F : (ι → ℝ) → ℝ) (z : ι → ℝ) (i : ι) :
    heatSlope t (fun x => u*F x) z i = u * heatSlope t F z i := by
  have he : normalSlice t (fun x => u*F x) z = fun y => u * normalSlice t F z y := rfl
  rw [heatSlope,he,normalFirst_scale,heatSlope,mul_div_assoc]

theorem heatEnergy_scale (u t : ℝ) (F : (ι → ℝ) → ℝ) (z : ι → ℝ) (β : Finset ι) :
    heatEnergy β t (fun x => u*F x) z = u^2 * heatEnergy β t F z := by
  simp only [heatEnergy,heatSlope_scale,mul_pow,← Finset.mul_sum]

theorem windowHeat_scaled (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (t n : ℝ) (j k m : ℕ)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hm : exposureVariance m ≤ ρ)
    {v : ℝ} (hv : 0 < v)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hR : 0 ≤ R) (hu : UnobservedLipSq (v*R) T F) (hJ : ∀ i ∈ β, i ∉ T)
    (he : 0 ≤ E) (hb : (π/2)^2 * R ≤ E)
    (hy : ∀ l, UnobservedLipSq (v*(ρ*(E*exposureVariance l))) (windowSchedule C t n j k m l) F)
    (hs : SquareTilt E θ) :
    bridgeLikelihood U C A (exposureVariance k) q w *
      (∫ x, heatEnergy β (1-ρ) F x ∂normalVector ι) ≤
      2 * (∫ x, (normalAverage (fun _ => √(1-ρ)) (fun _ => √ρ)
        (terminalLikelihood U C A (exposureVariance k) q w)) x * heatEnergy β (1-ρ) F x ∂normalVector ι) +
      2*v * (weightedExposure (windowInformation U C A 1 q t n j k m w) / θ) := by
  have hp : (1/√v)^2 = 1/v := by rw [div_pow,one_pow,sq_sqrt hv.le]
  have hu' := unobservedLipSq_scale hu (1/√v)
  rw [hp,one_div,inv_mul_cancel_left₀ hv.ne'] at hu'
  have hy' (l : ℕ) := unobservedLipSq_scale (hy l) (1/√v)
  simp only [hp,one_div v,inv_mul_cancel_left₀ hv.ne'] at hy'
  have hh := windowHeat_transfer hU C A hq w t n j k m hρ hρ' hm (by positivity)
    (euclideanLipSq_scale hf (1/√v)) hR hu' hJ he hb hy' hs
  simp only [heatEnergy_scale,hp] at hh
  let q' := normalAverage (fun _ => √(1-ρ)) (fun _ => √ρ)
        (terminalLikelihood U C A (exposureVariance k) q w)
  have hz (x : ι → ℝ) : q' x * (1/v * heatEnergy β (1-ρ) F x) =
      1/v * (q' x * heatEnergy β (1-ρ) F x) := by ring
  unfold q' at hz
  simp_rw [hz,integral_const_mul] at hh
  apply (mul_le_mul_iff_right₀ (one_div_pos.mpr hv)).mp
  have hfix : (1/v)*(2*v)=2 := by field_simp
  rw [mul_add,← mul_assoc (1/v) (2*v),hfix]
  linarith only [hh]

end FPP3
