module

public import FPP3.Prism.GoodOccupation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Uniform good occupation from a visit to a ball

We give a quantitative probability bound for all near minimizers
simultaneously. The exceptional set can be chosen independently of
the ball center, the cost tolerance and the density within fixed
ellipticity bounds.
-/

@[expose] public section

open MeasureTheory TopologicalSpace IsotropicVariance Set Metric
open scoped Distributions ENNReal

namespace FPP3

theorem visits_length_mono {m : ℕ} {ρ : Pt m → ℝ} {x y : Pt m} {ε L L' : ℝ} {U : Set (Pt m)}
    (hv : Visits ρ x y ε L U) (h : L' ≤ L) : Visits ρ x y ε L' U := by
  obtain ⟨γ, h0, h1, hc, J, hJ, hlen, hseg⟩ := hv
  exact ⟨γ, h0, h1, hc, J, hJ, (ENNReal.ofReal_le_ofReal h).trans hlen, hseg⟩

/-- A point of a near-minimizing path from the origin to y lies in a fixed ball. -/
def Hits (ρ : Pt 2 → ℝ) (ε : ℝ) (y x : Pt 2) (d : ℝ) : Prop :=
  ∃ γ : RectifiableCurve (Pt 2), γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
    NearCurve ρ ε γ ∧ ∃ t ∈ Icc (0 : ℝ) 1, γ.toFun t ∈ closedBall x d

private theorem samples_fit {L r : ℝ} (hL : 1 ≤ L) (hr : 8 * L ≤ r) :
    ((2 * ⌈1 / (8 * L) * r⌉₊ : ℕ) : ℝ) * L ≤ r / 2 := by
  have hp := zero_lt_one.trans_le hL
  have hr' : 0 ≤ r := by linarith
  have hh := Nat.ceil_lt_add_one (show 0 ≤ 1 / (8 * L) * r by positivity)
  have he : 1 / (8 * L) * r * L = r / 8 := by field_simp
  push_cast
  linarith only [mul_lt_mul_of_pos_right hh hp, he, hr]

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b : ℝ}

/-- The exceptional probability has a cubic prefactor in the endpoint
distance and exponential decay in the ball radius. -/
theorem uniform_occupation (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (ha : 0 < a) (hb : 0 < b) :
    ∃ R β r₀ : ℝ, 0 ≤ R ∧ 0 < β ∧ 1 ≤ r₀ ∧ ∀ (y : Pt 2) {r : ℝ}, r₀ ≤ r → r ≤ ‖y‖ →
    ∃ E : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet E ∧
      μ.real E ≤ (⌈3 * (1 + (b * ‖y‖ + 1) / a)⌉₊ : ℝ) ^ 3 * (1 / 2) ^ ⌈β * r⌉₊ ∧
      ∀ ν ∉ E, ∀ {ρ : Pt 2 → ℝ}, Measurable ρ → (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
      ∀ {ε : ℝ}, 0 ≤ ε → ε ≤ 1 → ∀ x : Pt 2, Hits ρ ε y x (r / 2) →
        Visits ρ 0 y ε (β * r) {z | z ∈ closedBall x r ∧
          |ν (IsotropicVariance.TestFunction.reflectTranslate f z)| ≤ R} := by
  let L := 1 + (b * 8 + 2) / a
  have hL : 1 ≤ L := le_add_of_nonneg_right (by positivity)
  let β := 1 / (8 * L)
  have hβ : 0 < β := by unfold β; positivity
  obtain ⟨R, hR, hcell⟩ := uniform_chain_bound hμ hs (zero_le_one.trans hL)
  refine ⟨R, β, 8 * L, hR, hβ, by linarith, ?_⟩
  intro y r hr hry
  have hr' : 0 < r := by linarith
  obtain ⟨E, hE, hprob, hall⟩ := hcell (r := 1 + (b * ‖y‖ + 1) / a)
    (le_add_of_nonneg_right (by positivity)) ⌈β * r⌉₊
  refine ⟨E, hE, hprob, ?_⟩
  intro ν hν ρ hρ hab ε hε hε' x hx
  obtain ⟨γ, h0, h1, hγ, u, hu, hx'⟩ := hx
  have hlen := ENNReal.toReal_mono γ.length_ne_top γ.edist_endpoints_le_length
  rw [h0, h1, edist_dist, dist_zero_left, ENNReal.toReal_ofReal (norm_nonneg _)] at hlen
  obtain ⟨s, t, hs', hst, ht, he, hseg⟩ := arc_in_ball (half_pos hr').le
    (by rw [two_mul, add_halves]; exact hry.trans hlen) hu hx'
  rw [two_mul, add_halves] at hseg
  have hgap : b * 8 + ε < a * L := by
    unfold L
    rw [mul_add, mul_one, mul_div_cancel₀ _ ha.ne']
    linarith
  have hbound (p) (hp : p ∈ Icc s t) :
      ‖γ.toFun p‖ ≤ 1 + (b * ‖y‖ + 1) / a := by
    have hh := nearCurve_radius hρ ha hab hε hγ h0 p ⟨hs'.trans hp.1, hp.2.trans ht⟩
    rw [h1] at hh
    exact hh.trans ((div_le_div_of_nonneg_right (add_le_add le_rfl hε') ha.le).trans
      (le_add_of_nonneg_left zero_le_one))
  have hv := nearCurve_good_occupation (hall ν hν) hρ ha.le hab hε hγ hs' hst ht hL hgap
    (by rw [he]; exact samples_fit hL hr) hbound (U := closedBall x r) hseg
  rw [h0, h1] at hv
  exact visits_length_mono hv (Nat.le_ceil _)

end FPP3
