module

public import FPP3.Prism.Bump
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Grouped collision bound in dimension three

An observation window of width w and groups of radius r give a cost
of order w r times the passage-time variance. Thus w comparable to r
gives order r², independently of the size of the crossing alphabet.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions

namespace FPP3

theorem visits_mono {m : ℕ} {ρ : Pt m → ℝ} {x y : Pt m} {ε L : ℝ} {U V : Set (Pt m)}
    (hv : Visits ρ x y ε L U) (h : U ⊆ V) : Visits ρ x y ε L V := by
  obtain ⟨γ, h0, h1, hc, J, hJ, hlen, hseg⟩ := hv
  exact ⟨γ, h0, h1, hc, J, hJ, hlen, fun t ht => h (hseg t ht)⟩

private theorem scale_gain {r I c b : ℝ} (hI : 0 < I) (hr : 1 ≤ r) :
    (0 < 1 / (I * r * √r) * I ∧ 1 / (I * r * √r) * I ≤ 1) ∧
    c * (1 / (I * r * √r) * I) * (b * r) = 2 * (c * b / 2 / √r) := by
  have hr' : 0 < r := zero_lt_one.trans_le hr
  have h : 0 < √r := sqrt_pos.2 hr'
  have he : 1 / (I * r * √r) * I = 1 / (r * √r) := by field_simp
  rw [he]
  refine ⟨⟨by positivity, one_div_le_one_div_of_le ?_ ?_ |>.trans_eq (one_div_one)⟩, ?_⟩
  · exact zero_lt_one
  · exact one_le_mul_of_one_le_of_one_le hr (one_le_sqrt.mpr hr)
  field_simp

private theorem unscale_gain {c r v M B w A : ℝ} (hc : 0 < c) (hr : 0 < r)
    (h : (c / √r) ^ 2 * A ≤ M * (w * B * v)) :
    A ≤ M * (w * (B / c ^ 2) * r * v) := by
  apply le_of_mul_le_mul_left _ (sq_pos_of_pos (div_pos hc (sqrt_pos.2 hr)))
  refine h.trans_eq ?_
  rw [div_pow, sq_sqrt hr.le]
  field_simp

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {M R b : ℝ}

/-- The event G is arbitrary subject to a geometric occupation condition.
The past and window can have general shapes, including half-spaces and slabs. -/
theorem grouped_passage_collision (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (hb : ∀ z, 0 ≤ σ z ∧ σ z ≤ M)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hR : 0 ≤ R) (hfrac : 0 < b) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
    ∀ {ι κ : Type*} [Fintype ι] [Fintype κ] (x y : Pt 2) (color : ι → κ) {J : Finset ℕ}
      {S T : ℕ → Set (Pt 2)} {D : ℕ → WhiteNoiseConfig (Pt 2) → ι}
      {G : ℕ → Set (WhiteNoiseConfig (Pt 2))} {w : ℕ} {r : ℝ},
    0 < w → 1 ≤ r →
    (∀ i ∈ J, MeasurableSet (G i)) → (∀ i ∈ J, ∀ k, MeasurableSet {ν | D i ν = k}) →
    (∀ i ∈ J, Disjoint (interior (S i)) (interior (T i))) →
    (∀ i ∈ J, ∀ j ∈ J, i + w ≤ j → S i ∪ T i ⊆ S j) →
    ∀ z : ℕ → ι → Pt 2,
    (∀ i ∈ J, ∀ k, closedBall (z i k) (3 * r) ⊆ T i) →
    (∀ i ∈ J, ∀ k l, color k = color l → l ≠ k → 6 * r < dist (z i k) (z i l)) →
    (∀ i ∈ J, ∀ᵐ ν ∂μ, ν ∈ G i → Visits (convolutionDensity f σ ν) x y (c / √r) (b * r)
      {p | p ∈ closedBall (z i (D i ν)) r ∧
        |ν (IsotropicVariance.TestFunction.reflectTranslate f p)| ≤ R}) →
    (∑ i ∈ J, collisionEnergy μ (regionInfo (S i)) (D i) (G i)) ≤
      Fintype.card κ * (w * C * r *
        variance (fun ν => passageTime (convolutionDensity f σ ν) x y) μ) := by
  obtain ⟨s, hs', hcol⟩ := gaussian_passage_collision hμ hp hs hσ hb hd hR
  let I := ∫ z, f z
  let c := s * b / 2
  let B := exp (27 * volume.real (ball (0 : Pt 2) 1) / I ^ 2)
  have hc : 0 < c := half_pos (mul_pos hs' hfrac)
  have hB : 0 < B := exp_pos _
  refine ⟨c, B / c ^ 2, hc, by positivity, ?_⟩
  intro ι κ _ _ x y color J S T D G w r hw hr hG hD hST hwindows z hz hsep hv
  let a := 1 / (I * r * √r)
  have hr' : 0 < r := zero_lt_one.trans_le hr
  have ha : 0 < a := div_pos one_pos (mul_pos (mul_pos hI hr') (sqrt_pos.2 hr'))
  choose u hu hus hue using fun i k => exists_test_bump (z i k) hr ha.le
  obtain ⟨⟨haI, haI'⟩, he⟩ := scale_gain (c := s) (b := b) hI hr
  have hgain : c / √r < s * (a * I) * (b * r) := by
    exact lt_of_lt_of_eq (lt_two_mul_self (div_pos hc (sqrt_pos.2 hr'))) he.symm
  have hsize (i k) : exp (∫ p, u i k p ^ 2) - 1 ≤ B :=
    (sub_le_self _ zero_le_one).trans
      (exp_le_exp.mpr (normalized_bump_energy hI hr (hus i k) (hu i k)))
  have hdis (i) (hi : i ∈ J) (k l) (hkl : color k = color l) (hne : l ≠ k) :
      Disjoint (tsupport ⇑(u i k)) (tsupport ⇑(u i l)) := by
    have hh := hsep i hi k l hkl hne
    exact (closedBall_disjoint_closedBall (by linarith only [hh] :
      3 * r + 3 * r < dist (z i k) (z i l))).mono (hus i k) (hus i l)
  have hvisit (i) (hi : i ∈ J) :
      ∀ᵐ ν ∂μ, ν ∈ G i → Visits (convolutionDensity f σ ν) x y (c / √r) (b * r)
        (effectiveRegion f (u i (D i ν)) a R ν) := by
    filter_upwards [hv i hi] with ν hν hmem
    exact visits_mono (hν hmem) fun p hp' => ⟨hue i _ p hp'.1, hp'.2⟩
  have hh := hcol x y color hB hw (mul_pos hfrac hr').le (div_pos hc (sqrt_pos.2 hr')).le
    haI haI' hgain hG hD hST hwindows u (fun i _ k p => (hu i k p).1)
    (fun i hi k => (hus i k).trans (hz i hi k)) (fun i _ k => hsize i k) hdis hvisit
  rw [he, two_mul, add_sub_cancel_right] at hh
  exact unscale_gain hc hr' hh

end FPP3
