module

public import FPP3.Prism.ProjectionMonotone
public import FPP3.Prism.WindowInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From fresh to actual heat energies at an observation window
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

theorem projectedEntropy_window (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (t n : ℝ) (j k m : ℕ)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hm : exposureVariance m ≤ ρ) :
    weightedExposure (projectedEntropy (windowSchedule C t n j k m) (fun _ => 0)
      (normalAverage (fun _ => √(1-ρ)) (fun _ => √ρ)
        (terminalLikelihood U C A (exposureVariance k) q w))) ≤
      weightedExposure (windowInformation U C A 1 q t n j k m w) := by
  have ha (l : ℕ) : remainingSchedule m l ≤ ρ := by
    refine le_trans ?_ hm
    unfold remainingSchedule exposureVariance
    exact one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_right₀ (by norm_num) (by omega))
  have hb (l : ℕ) : 0 ≤ remainingSchedule m l ∧ remainingSchedule m l < 1 :=
    ⟨(remainingSchedule_bounds m l).1.le,(remainingSchedule_bounds m l).2⟩
  have hh : projectedEntropy (windowSchedule C t n j k m) (remainingSchedule m)
      (terminalLikelihood U C A (exposureVariance k) q w) = windowInformation U C A 1 q t n j k m w := by
    funext l
    simpa only [one_mul,windowInformation] using
      windowSchedule_information hU C A zero_lt_one le_rfl hq w t n j k m l
  rw [← hh]
  exact weightedExposure_projected_mono hb hρ' ha hρ.le
    (terminalLikelihood_unit _ _ _ _ hq w) _

theorem windowHeat_transfer (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2))
    (t n : ℝ) (j k m : ℕ)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hm : exposureVariance m ≤ ρ)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hR : 0 ≤ R) (hu : UnobservedLipSq R T F) (hJ : ∀ i ∈ β, i ∉ T)
    (he : 0 ≤ E) (hb : (π/2)^2 * R ≤ E)
    (hy : ∀ l, UnobservedLipSq (ρ*(E*exposureVariance l)) (windowSchedule C t n j k m l) F)
    (hs : SquareTilt E θ) :
    bridgeLikelihood U C A (exposureVariance k) q w *
      (∫ x, heatEnergy β (1-ρ) F x ∂normalVector ι) ≤
      2 * (∫ x, (normalAverage (fun _ => √(1-ρ)) (fun _ => √ρ)
        (terminalLikelihood U C A (exposureVariance k) q w)) x * heatEnergy β (1-ρ) F x ∂normalVector ι) +
      2 * (weightedExposure (windowInformation U C A 1 q t n j k m w) / θ) := by
  have ht := sub_nonneg.mpr hρ'
  have ht' : 1-ρ < 1 := sub_lt_self _ hρ
  have hq' := terminalLikelihood_unit U C A (exposureVariance k) hq w
  have hx := normalAverage_unit (fun _ => √(1-ρ)) (fun _ => √ρ) hq'
  have hJ' (l : ℕ) : windowSchedule C t n j k m l ⊆ windowSchedule C t n j k m (l+1) :=
    windowSchedule_mono C t n j k m (Nat.le_succ l)
  have hh := heatEnergy_transfer hJ' hx hL hf ht ht' hR hu hJ he hb
    (fun l => by rw [sub_sub_cancel]; exact hy l) hs
  have hz : ∀ i : ι, (√(1-ρ))^2 + (√ρ)^2 = 1 :=
    fun _ => by rw [sq_sqrt ht,sq_sqrt hρ.le]; ring
  rw [normalAverage_integral (a := fun _ => √(1-ρ)) (b := fun _ => √ρ) hz
    hq'.1 (likelihood_integrable hq')] at hh
  exact hh.trans (add_le_add_right (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (projectedEntropy_window hU C A hq w t n j k m hρ hρ' hm) hs.1.le)
    (by norm_num)) _)

end FPP3
