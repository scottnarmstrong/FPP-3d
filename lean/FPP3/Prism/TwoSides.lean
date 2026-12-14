module

public import FPP3.Prism.PositionCap
import Mathlib.Tactic.Linarith

/-!
# A single position record for both observers

The same path and the same large event serve the two overlapping
half-space observations. All choices of records are measurable.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric Finset
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem two_sided_position_cap (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C β r₀ : ℝ, 0 < c ∧ 0 < C ∧ 0 < β ∧ 1 ≤ r₀ ∧
    ∀ (y : Pt 2) {J : Finset ℕ} {r ε A v u D α : ℝ} {M n q : ℕ},
    r₀ ≤ r → r ≤ ‖y‖ → 0 < ε → ε ≤ c / √r →
    0 < u → 0 < D → 0 < α → (b * ‖y‖ + ε) / a ≤ u * M →
    J ⊆ Finset.range n → (q : ℝ) ≤ A → A + n + q ≤ Pt.lon y → v + 4 * r ≤ q →
    ∃ (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ)
      (G : ℕ → Set (WhiteNoiseConfig (Pt 2))),
      Measurable s ∧ (∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y) ∧
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) ∧
      (∀ i ∈ J, MeasurableSet (G i)) ∧
      (∑ i ∈ J, μ.real (G i)ᶜ) ≤ 2 *
        (q * ((b * ‖y‖ + ε) / a) / D +
        (C * r ^ 2 * variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ +
          J.card * occupationError a b β ‖y‖ r) / α) ∧
      ∀ τ : ℝ, |τ| = 1 → ∀ i ∈ J, ∀ g, ∀ᵐ ν ∂μ, symbolMass μ (crossingInfo τ (A + i) v)
        (fun w => crossingCode M u (A + i) (Γ (s w))) (G i) g ν ≤ nearbyCount u r D * α := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨c, C, β, r₀, hc, hC, hβ, hr₀, hcap⟩ :=
    crossing_position_cap hμ hp hs hI hσ ha hb hd
  refine ⟨c, C, β, r₀, hc, hC, hβ, hr₀, ?_⟩
  intro y J r ε A v u D α M n q hr hry hε he hu hD hα hM hJ hq htop hv
  obtain ⟨Γ, s, hm, hxy, hnear⟩ := configuration_near_path hs hσ.continuous ha hb 0 y hε
  obtain ⟨F, hF, hf, hf'⟩ := hcap y Γ s hr hry (abs_one (α := ℝ)) hε.le he hu hD hα
    hM hJ hq htop hv hm hxy hnear
  obtain ⟨H, hH, hh, hh'⟩ := hcap y Γ s hr hry (show |(-1 : ℝ)| = 1 by norm_num) hε.le he
    hu hD hα hM hJ hq htop hv hm hxy hnear
  let G := fun i => F i ∩ H i
  have hG i (hi : i ∈ J) : MeasurableSet (G i) := (hF i hi).inter (hH i hi)
  refine ⟨Γ, s, G, hm, hxy, hnear, hG, ?_, ?_⟩
  · rw [two_mul]
    refine le_trans ?_ (add_le_add hf hh)
    rw [← sum_add_distrib]
    refine sum_le_sum fun i _ => ?_
    unfold G
    rw [compl_inter]
    exact measureReal_union_le _ _
  intro τ hτ i hi g
  have hd' := crossingCode_measurable hm Γ M u (A + i) g
  rcases (abs_eq zero_le_one).mp hτ with rfl|rfl
  · exact (eventMass_mono ((hG i hi).inter hd') ((hF i hi).inter hd')
      (inter_subset_inter_left _ inter_subset_left)).trans (hf' i hi g)
  exact (eventMass_mono ((hG i hi).inter hd') ((hH i hi).inter hd')
    (inter_subset_inter_left _ inter_subset_right)).trans (hh' i hi g)

end FPP3
