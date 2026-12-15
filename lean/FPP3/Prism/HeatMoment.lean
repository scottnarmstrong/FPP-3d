module

public import FPP3.Prism.HeatSpatial
public import FPP3.Prism.ReferenceRow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dyadic control of the remaining variance by expected heat energies
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}

noncomputable def heatMoment (J : Finset ι) (h : ℕ) (F : (ι → ℝ) → ℝ) : ℝ :=
  ∫ z, heatEnergy J (1-exposureVariance h) F z ∂normalVector ι

theorem heatMoment_nonneg (J : Finset ι) (h : ℕ) (F : (ι → ℝ) → ℝ) :
    0 ≤ heatMoment J h F :=
  integral_nonneg fun _ => heatEnergy_nonneg _ _ _ _

theorem heatMoment_le (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (J : Finset ι) (h : ℕ) :
    heatMoment J h F ≤ (π/2)^2 * L := by
  obtain ⟨hl,hu⟩ := exposureVariance_bounds h
  have ht := sub_nonneg.mpr hu
  have ht' : 1-exposureVariance h < 1 := sub_lt_self _ hl
  have hh := integral_mono (heatEnergy_integrable hL hf ht ht' J)
    (integrable_const _) (fun z => heatSlope_sq_block hL hf ht ht' hL (S := ∅)
      (fun x y _ => hf x y) (J := J) (fun _ _ h => h) z)
  rwa [integral_const,probReal_univ,one_smul] at hh

theorem exposureVariance_sub_succ (h : ℕ) :
    exposureVariance h - exposureVariance (h+1) = exposureVariance (h+1) := by
  unfold exposureVariance
  rw [pow_succ]
  ring

theorem exposureVariance_antitone : Antitone exposureVariance := by
  apply antitone_nat_of_succ_le
  intro h
  linarith only [exposureVariance_sub_succ h,(exposureVariance_bounds (h+1)).1]

theorem exposureVariance_lt_one {h : ℕ} (hh : 0 < h) : exposureVariance h < 1 := by
  unfold exposureVariance
  rw [div_lt_one (by positivity)]
  exact one_lt_pow₀ (by norm_num) hh.ne'

theorem exposureVariance_limit : Tendsto exposureVariance atTop (𝓝 0) := by
  unfold exposureVariance
  simpa only [one_div,inv_pow] using
    (tendsto_pow_atTop_nhds_zero_of_lt_one (show 0 ≤ (2:ℝ)⁻¹ by norm_num) (by norm_num))

theorem heatTail_dyadic (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (h : ℕ) :
    heatTail (exposureVariance h) F - heatTail (exposureVariance (h+1)) F ≤
      (π/2)^2 * exposureVariance (h+1) * (heatMoment Finset.univ (h+1) F) := by
  have hh := heatTail_step hL hf (exposureVariance_bounds h).2
    (exposureVariance_bounds (h+1)).1 (exposureVariance_antitone (Nat.le_succ h))
    (exposureVariance_lt_one (Nat.succ_pos h))
  rw [exposureVariance_sub_succ] at hh
  exact hh

theorem heatTail_window (hL : 0 ≤ L) (hf : EuclideanLipSq L F) {h l : ℕ} (hh : 0 < h) (hl : h ≤ l)
    (hJ : ∀ i ∉ J, i ∈ S) :
    normalVariation (projectionLeft S (exposureVariance l)) (projectionRight S (exposureVariance l)) F ≤
      heatTail (exposureVariance h) F + (π/2)^2 * heatMoment J h F :=
  heatTail_spatial hL hf (exposureVariance_bounds l).1.le (exposureVariance_bounds h).1
    (exposureVariance_antitone hl) (exposureVariance_lt_one hh) hJ

end FPP3
