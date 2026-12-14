module

public import FPP3.Prism.SavingColumn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First-row comparison after the information transfer

Both changes are compared with the same fresh absolute moment.
The regret is left in the original experiment.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}
variable {A : ℝ} {r : ℕ}

theorem abs_one_lipschitz : LipschitzWith 1 (abs : ℝ → ℝ) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  simpa only [Real.dist_eq,NNReal.coe_one,one_mul] using abs_abs_sub_abs_le x y

theorem saving_transfer (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hB : 1 ≤ log B) (hsel : Measurable sel)
    (hJ : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card * (12 + 1600 * log B))
    (hA : 0 < A) {r : ℕ → ℕ} (hr : ∀ k ∈ exposureLevels n, W ≤ 4*(r k : ℝ))
    {d : ℝ} (hd : ∀ k ∈ exposureLevels n, (↑(2*r k) : ℝ)/(planeIndices n).card ≤ d)
    (h : ∀ k ∈ exposureLevels n, (planeIndices n).card * savingProbability ≤
      ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid M)).real (tripSavingEvent U s (exposureVariance k) f σ Q δ W c u n (r k) Γ sel i
        (√(exposureVariance k * (A * r k)) / 4))) :
    savingProbability * (√A/4) ≤
      2 * √(freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel (fun k => (r k : ℝ)) (fun k => (r k : ℝ))) +
      rowAverage n (fun i k => tripRegret μ U s f σ Q δ W c u n Γ sel i k (2*(r k : ℝ)) (r k)) +
      2 * (rowCharge f a b c D * rowTilt n B) + d*(√A/4) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hp (k) (hk : k ∈ exposureLevels n) : 0 < (r k : ℝ) := by linarith only [hr k hk,hW]
  have hsav := saving_row μ hf hσ.continuous ha hb U s hQ hδ hδ' W c u n Γ hsel
    hA hn hK (r := r) (fun k hk => Nat.cast_pos.mp (hp k hk)) hd h
  rw [rowAverage_add,rowAverage_add] at hsav
  have hchange := trip_actual_transfer (r := fun k => (r k : ℝ)) (h := fun k => (r k : ℝ))
    hμ hf hσ ha hb hU hs hD hc hW hQ hδ hδ' hn hK hB hsel hJ abs_one_lipschitz abs_zero hr
    (fun k hk => ⟨(hp k hk).le,by linarith only [hp k hk]⟩)
  have hredraw := trip_redrawn_transfer (r := fun k => (r k : ℝ))
    hμ hf hσ ha hb hU hs hD hc hW hQ hδ hδ' hn hK hB hsel hJ abs_one_lipschitz abs_zero hr
  have hsquare := freshRow_abs_sq (μ := μ) (r := fun k => (r k : ℝ))
    hf hσ.continuous ha hb hU hQ hδ hδ' hn hK hsel W c u Γ (fun k => (r k : ℝ)) hp
  have habs := le_sqrt_of_sq_le hsquare
  unfold freshRow at habs ⊢
  linarith only [hsav,(abs_le.mp hchange).2,(abs_le.mp hredraw).2,habs]

end FPP3
