module

public import FPP3.Prism.ReferenceTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Row comparison for the strip-change tests

This estimate permits an arbitrary choice of a subset of innovations
to redraw on each level. All symbols and all choices of cutoff use
the same initial observation region and the same record.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

theorem exposureVariance_bounds (k : ℕ) :
    0 < exposureVariance k ∧ exposureVariance k ≤ 1 := by
  refine ⟨by unfold exposureVariance; positivity,?_⟩
  simpa only [one_mul] using (scaledVariance_bounds (p := 1) zero_le_one le_rfl k).2

theorem reference_row_transport (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hA : A ≤ t+10) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    {I : Finset ℕ} {K : ℕ} (hI : I ⊆ Finset.range K)
    {B E r : ℕ → ℝ} (h : ∀ k ∈ I, E k ≤ B k) (h' : ∀ k ∈ I, B k ≤ A)
    (hr : ∀ k ∈ I, W ≤ 4*r k) (hE : ∀ k ∈ I, t - 4*r k ≤ E k)
    (S : ℕ → Set ι) (u : ℝ) {τ : ℝ} (hτ : 0 < τ) :
    (∑ k ∈ I, |∫ z, exposureTest U C A (exposureVariance k)
      (referenceTest (S k) ψ U C (exposureVariance k) A (B k) (E k)
        (√(exposureVariance k*r k)) f σ Q δ W c u t (R z.1)) z ∂μ.prod (normalVector ι)|) ≤
      8 * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) R univ) / τ +
        K * ((π/2)^2 * (4 * stripEnergy f a b c D 4) * τ) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let F := fun k => referenceTest (N := N) (J := J) (S k) ψ U C (exposureVariance k) A (B k) (E k)
    (√(exposureVariance k*r k)) f σ Q δ W c u t
  have hm (k : ℕ) (_ : k ∈ I) (i : CrossingRecord N J) :=
    regional_referenceTest hf hσ.continuous ha hb hu hA hψ (S k) (exposureVariance k)
      (B k) (E k) (√(exposureVariance k*r k)) Q δ W c u i
  have hi (k : ℕ) (hk : k ∈ I) (i : CrossingRecord N J) :
      Integrable (Function.uncurry (F k i)) (μ.prod (normalVector ι)) := by
    have hr' : 0 < r k := by linarith only [hW,hr k hk]
    have hp := (exposureVariance_bounds k).1
    exact integrable_referenceTest hf hσ.continuous ha hb hu hA hψ hψ₀ (S k)
      (exposureVariance k) (B k) (E k) (by positivity) hQ hδ hδ' W c u i
  have hL := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 4)
  have hl (k : ℕ) (hk : k ∈ I) (i : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :=
    referenceTest_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' (exposureVariance_bounds k).1
      (h k hk) (h' k hk) (hr k hk) (hE k hk) hψ (S k) u i w
  have hh := selected_subrow_transport (F := F) hμ hU hd (p := 1) zero_le_one le_rfl hI
    (fun k _ => cut_observed hu hA _) hm hi (by positivity) hl hτ
  simpa only [one_mul,F,crossingInfo] using hh

end FPP3
