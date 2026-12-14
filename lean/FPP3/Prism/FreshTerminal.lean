module

public import FPP3.Prism.FreshExponential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Terminal-row inequality for selected records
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

theorem fresh_linear_integral {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X Y : Ω → ℝ} {M L : ℝ}
    (hx : Integrable X P) (hy : Integrable Y P)
    (h : ∀ z, L * X z ≤ Y z + M) :
    L * (∫ z, X z ∂P) ≤ (∫ z, Y z ∂P) + M := by
  have hi : Integrable (fun z => Y z + M) P := hy.add (integrable_const M)
  have hh := integral_mono (hx.const_mul L) hi h
  rw [integral_const_mul,integral_add hy (integrable_const M),integral_const,
    probReal_univ,one_smul] at hh
  exact hh

theorem terminal_fresh_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) :
    ∃ K : ℝ, 0 < K ∧
      ∀ {ι : Type*} [Fintype ι] {N J : ℕ} {p A B E r Q δ W t : ℝ}
        {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
        (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ],
      OrthoTests U → (∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) →
      1 ≤ W → 0 < Q → 0 < δ → δ ≤ 1 → 0 < p → p ≤ 1 → E ≤ B → B ≤ A → W ≤ 4*r →
      t - 4*r ≤ E → √(p*r) ≤ Q → ∀ u {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J},
      (∀ i, MeasurableSet {w | R w = i}) →
      ∀ η : ℝ, 0 < η → η/2 ≤ √(p*r)/Q → √(p*r)/Q ≤ η →
        η/4 * freshChangeMean μ (fun x => x^2) U C p A B E (√(p*r)) f σ Q δ W c u t R ≤
          freshChangeMean μ id U C p A B E (√(p*r)) f σ Q δ W c u t R + η^2 * K := by
  obtain ⟨K,hK,hsq⟩ := terminal_reference_bound hf hσ ha hb hD hc
  refine ⟨K,hK,?_⟩
  intro ι _ N J p A B E r Q δ W t U C μ _ hU hu hW hQ hδ hδ' hp hp' h h' hr hE hS u R hd
    η hη hlo hhi
  have hv := sqrt_pos_of_pos (mul_pos hp (show 0 < r by linarith only [hW,hr]))
  have hi (ψ : ℝ → ℝ) (hψ : Continuous ψ) := integrable_fresh_expectation (μ := μ)
    hf hσ.continuous ha hb hU C hp.le hp' A B E hv hQ hδ hδ' W c u t hd hψ
  exact fresh_linear_integral (hi (fun x => x^2) (continuous_id.pow 2)) (hi id continuous_id)
    (fun z => hsq hU hu hW hQ hδ hδ' hp h h' hr hE hS u (R z.1)
      (cutCenter U C p A z) η hη hlo hhi)

end FPP3
