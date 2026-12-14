module

public import FPP3.Prism.TripSavingChange
public import FPP3.Prism.TripSaving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the first saving over planes and exposure levels
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions BigOperators

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}
variable {A : ℝ} {r : ℕ}

theorem saving_column (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hA : 0 < A) (hn : 100 ≤ n) (hr : 0 < r)
    {d : ℝ} (hd : (↑(2*r) : ℝ)/(planeIndices n).card ≤ d)
    (k : ℕ) (h : (planeIndices n).card * savingProbability ≤
      ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid M)).real (tripSavingEvent U s (exposureVariance k) f σ Q δ W c u n r Γ sel i
        (√(exposureVariance k * (A * r)) / 4))) :
    savingProbability * (√A/4) - d*(√A/4) ≤
      𝔼 i ∈ planeIndices n, (tripActual μ abs U s f σ Q δ W c u n Γ sel i k r r +
      tripRedrawn μ abs U s f σ Q δ W c u n Γ sel i k r +
      tripRegret μ U s f σ Q δ W c u n Γ sel i k (2*(r : ℝ)) r) := by
  let X := fun i => (drawLaw μ (BoxGrid M)).real (tripSavingEvent U s (exposureVariance k) f σ Q δ W c u n r Γ sel i
      (√(exposureVariance k * (A * r)) / 4)) * (√A/4)
  have hc : 0 ≤ √A/4 := by positivity
  have hl : (planeIndices n).card * (savingProbability * (√A/4)) ≤
      ∑ i ∈ planeIndices n, X i := by
    unfold X
    rw [← Finset.sum_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right h hc
  have hn' : 0 < planeCount n := by
    simpa only [planeIndices,Finset.card_range] using (planeIndices_nonempty hn).card_pos
  rw [planeIndices,Finset.card_range] at hl hd
  refine shifted_average_lower hn' ?_ (fun i _ =>
    trip_saving_change μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel hA hr k i)
    (fun i _ => mul_le_of_le_one_left hc measureReal_le_one) hc hl hd
  intro i
  exact add_nonneg (add_nonneg (integral_nonneg fun _ => abs_nonneg _)
    (integral_nonneg fun _ => integral_nonneg fun _ => abs_nonneg _))
    (integral_nonneg fun _ => abs_nonneg _)

theorem saving_row (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hA : 0 < A) (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    {r : ℕ → ℕ} (hr : ∀ k ∈ exposureLevels n, 0 < r k)
    {d : ℝ} (hd : ∀ k ∈ exposureLevels n, (↑(2*r k) : ℝ)/(planeIndices n).card ≤ d)
    (h : ∀ k ∈ exposureLevels n, (planeIndices n).card * savingProbability ≤
      ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid M)).real (tripSavingEvent U s (exposureVariance k) f σ Q δ W c u n (r k) Γ sel i
        (√(exposureVariance k * (A * r k)) / 4))) :
    savingProbability * (√A/4) - d*(√A/4) ≤
      rowAverage n (fun i k => tripActual μ abs U s f σ Q δ W c u n Γ sel i k (r k) (r k) +
      tripRedrawn μ abs U s f σ Q δ W c u n Γ sel i k (r k) +
      tripRegret μ U s f σ Q δ W c u n Γ sel i k (2*(r k : ℝ)) (r k)) := by
  refine le_trans (Finset.expect_const (exposureLevels_nonempty hK) _).ge ?_
  exact Finset.expect_le_expect fun k hk =>
    saving_column μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel hA hn (hr k hk) (hd k hk) k (h k hk)

end FPP3
