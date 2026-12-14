module

public import FPP3.Prism.RowDouble
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Terminal square estimate in terms of actual signed price changes

The coefficient of the information cost is uniform over the rows
and over the finite families of Gaussian coordinates.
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

theorem terminal_row_bound (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) :
    ∃ K : ℝ, 0 < K ∧
      ∀ {M : ℕ} {s H I Q δ W u n B η : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {r : ℕ → ℝ},
      CellFamily s H I U → s ≤ 1 → 1 ≤ W → 0 < Q → 0 < δ → δ ≤ 1 →
      100 ≤ n → 20 ≤ scaleCount n → 1 ≤ log B → Measurable sel →
      (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
        (planeIndices n).card * (12 + 1600 * log B) →
      (∀ k ∈ exposureLevels n, W ≤ 4*r k) →
      0 < η → η ≤ 1 →
      (∀ k ∈ exposureLevels n, η/2 ≤ √(exposureVariance k*r k)/Q ∧ √(exposureVariance k*r k)/Q ≤ η) →
      η/4 * freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel r r ≤
        rowAverage n (fun i k => tripActual μ id U s f σ Q δ W c u n Γ sel i k (r k) (r k)) +
          rowCharge f a b c D * rowTilt n B + η^2 * K := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨K,hK,hsq⟩ := terminal_fresh_bound hf hσ ha hb hD hc
  refine ⟨K,hK,?_⟩
  intro M s H I Q δ W u n B η U Γ sel r hU hs hW hQ hδ hδ' hn hK' hB hsel hJ hr hη hη' he
  have hh (k) (hk : k ∈ exposureLevels n) : 0 ≤ r k ∧ r k ≤ 3*r k := by
    constructor <;> linarith only [hW,hr k hk]
  have htr := trip_actual_transfer hμ hf hσ ha hb hU hs hD hc hW hQ hδ hδ' hn hK' hB
    hsel hJ LipschitzWith.id rfl hr hh
  have hup : freshRow μ id U s f σ Q δ W c u n Γ sel r r ≤
      rowAverage n (fun i k => tripActual μ id U s f σ Q δ W c u n Γ sel i k (r k) (r k)) +
        rowCharge f a b c D * rowTilt n B := by
    unfold freshRow
    linarith only [(abs_le.mp htr).1]
  refine le_trans ?_ (add_le_add hup le_rfl)
  apply rowAverage_linear hn hK'
  intro i _ k hk
  have hd : ∀ j, MeasurableSet {w | tripCode f σ n u Γ sel i w = j} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  let t := planeStart n + i
  have hp := exposureVariance_bounds k
  have hr' := (hh k hk).1
  have hS := (div_le_one hQ).mp ((he k hk).2.trans hη')
  exact hsq (A := t+10) (B := t-r k) (E := t-(r k+r k)) μ (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hs) hW hQ hδ hδ' hp.1 hp.2 (by linarith) (by linarith)
    (hr k hk) (by linarith) hS u hd η hη (he k hk).1 (he k hk).2

end FPP3
