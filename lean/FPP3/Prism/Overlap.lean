module

public import FPP3.Prism.ExceptionBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Quadratic overlap bound at logarithmic scales

For either observation through two radii beyond a crossing, the total
conditional collision energy of the fine positions is bounded by the
squared radius times one plus the passage-time variance.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric Finset
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

private theorem absorb_collision_errors {C L H r V : ℝ}
    (hC : 0 ≤ C) (hL : 0 ≤ L) (hH : 0 ≤ H) (hr : 1 ≤ r) (hV : 0 ≤ V) :
    L * (C * r ^ 2 * V + H) + 4 ≤ (L * (C + H) + 4) * r ^ 2 * (1 + V) := by
  have hr' : 1 ≤ r ^ 2 := one_le_pow₀ hr
  have hlo : L * H + 4 ≤ (L * H + 4) * r ^ 2 := le_mul_of_one_le_right (by positivity) hr'
  linarith only [hlo, show 0 ≤ L * C * r ^ 2 by positivity,
    show 0 ≤ (L * H + 4) * r ^ 2 * V by positivity]

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

/-- The bound is uniform over measurable, countably valued choices of
near-minimizers. The mesh u can be arbitrarily fine. -/
theorem crossing_overlap (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C B : ℝ, 0 < c ∧ 0 < C ∧ 1 ≤ B ∧
    ∀ {J : Finset ℕ} {n r τ ε A v u : ℝ} {M k : ℕ}
      (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ),
    1 ≤ n → B * (1 + log (2 + n)) ^ 3 ≤ r →
    |τ| = 1 → 0 ≤ ε → ε ≤ c / √r → 0 < u → u ≤ r → (b * n + ε) / a ≤ u * M →
    J ⊆ Finset.range k → 7 * r ≤ A → A + k + 7 * r ≤ n → v ≤ 2 * r →
    Measurable s → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
    (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
    (∑ i ∈ J, collisionEnergy μ (crossingInfo τ (A + i) v)
      (fun ν => crossingCode M u (A + i) (Γ (s ν))) univ) ≤
      C * r ^ 2 * (1 + variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ) := by
  obtain ⟨c, C, β, H, r₀, hc, hC, hβ, _, hr₀, hcol⟩ :=
    fine_crossing_collision hμ hp hrad hs hI hσ ha hb hd
  obtain ⟨B, hB, hcut⟩ := collision_cutoff H hr₀ hβ
  let L : ℝ := alignedDegree (a / (4 * b))
  have hL : 0 ≤ L := Nat.cast_nonneg _
  let D := 2 * (4 + 3 * ((b + 1) / a)) ^ 3
  have hb' : 0 < b := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hD : 0 < D := by unfold D; positivity
  refine ⟨c, L * (C + D) + 4, B, hc, by positivity, hB, ?_⟩
  intro J n r τ ε A v u M k Γ s hn hr hτ hε he hu hur hM hJ hA hk hv hm hxy hnear
  obtain ⟨hr', hp', t, ht, ht', hW⟩ := hcut hn hr
  have hr1 := hr₀.trans hr'
  have hrn : r ≤ n := by linarith
  have hj : (J.card : ℝ) ≤ n := by
    have hh := Finset.card_le_card hJ
    rw [card_range] at hh
    exact (Nat.cast_le.mpr hh).trans (by linarith)
  have h₁ := summed_occupation_error ha hb' hn hj hp'
  have h₂ := summed_alignment_error hn hj ht'
  refine (hcol Γ s hn ht hr' hW hrn hτ hε he hu hur hM hJ hA hk hv hm hxy hnear).trans ?_
  refine le_trans (add_le_add (mul_le_mul_of_nonneg_left (add_le_add le_rfl h₁) hL) h₂) ?_
  exact absorb_collision_errors hC.le hL hD.le hr1 (variance_nonneg _ _)

end FPP3
