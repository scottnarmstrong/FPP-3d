module

public import FPP3.Prism.UniformOccupation
public import FPP3.Prism.GroupCollision
public import FPP3.Prism.CollisionLoss
import Mathlib.Tactic.Linarith

/-!
# Collision bound from a single visit

A geometric visit by a near minimizer suffices. The field, the
arclength and the density improvement are handled inside the proof.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem hit_passage_collision (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C β r₀ : ℝ, 0 < c ∧ 0 < C ∧ 0 < β ∧ 1 ≤ r₀ ∧
    ∀ {ι κ : Type*} [Fintype ι] [Fintype κ] (y : Pt 2) (color : ι → κ) {J : Finset ℕ}
      {S T : ℕ → Set (Pt 2)} {D : ℕ → WhiteNoiseConfig (Pt 2) → ι}
      {G : ℕ → Set (WhiteNoiseConfig (Pt 2))} {w : ℕ} {r : ℝ},
    0 < w → r₀ ≤ r → r ≤ ‖y‖ →
    (∀ i ∈ J, MeasurableSet (G i)) → (∀ i ∈ J, ∀ k, MeasurableSet {ν | D i ν = k}) →
    (∀ i ∈ J, Disjoint (interior (S i)) (interior (T i))) →
    (∀ i ∈ J, ∀ j ∈ J, i + w ≤ j → S i ∪ T i ⊆ S j) →
    ∀ z : ℕ → ι → Pt 2,
    (∀ i ∈ J, ∀ k, closedBall (z i k) (3 * r) ⊆ T i) →
    (∀ i ∈ J, ∀ k l, color k = color l → l ≠ k → 6 * r < dist (z i k) (z i l)) →
    (∀ i ∈ J, ∀ᵐ ν ∂μ, ν ∈ G i →
      Hits (convolutionDensity f σ ν) (c / √r) y (z i (D i ν)) (r / 2)) →
    (∑ i ∈ J, collisionEnergy μ (regionInfo (S i)) (D i) (G i)) ≤
      Fintype.card κ * (w * C * r *
        variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ) +
      J.card * (2 * ((⌈3 * (1 + (b * ‖y‖ + 1) / a)⌉₊ : ℝ) ^ 3 * (1 / 2) ^ ⌈β * r⌉₊)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hb' : 0 < b := ha.trans_le ((hb 0).1.trans (hb 0).2)
  obtain ⟨R, β, r₀, hR, hβ, hr₀, hv⟩ := uniform_occupation hμ hs ha hb'
  obtain ⟨c, C, hc, hC, hcol⟩ := grouped_passage_collision hμ hp hs hI hσ
    (fun z => ⟨ha.le.trans (hb z).1, (hb z).2⟩) hd hR hβ
  refine ⟨c, C, β, max r₀ (c ^ 2), hc, hC, hβ, hr₀.trans (le_max_left _ _), ?_⟩
  intro ι κ _ _ y color J S T D G w r hw hr hry hG hD hST hwindows z hz hsep hhit
  obtain ⟨hr', hsq⟩ := max_le_iff.mp hr
  have h1 := hr₀.trans hr'
  have hpos := sqrt_pos.2 (zero_lt_one.trans_le h1)
  have he : c / √r ≤ 1 := div_le_one_of_le₀ (le_sqrt_of_sq_le hsq) hpos.le
  obtain ⟨E, hE, hprob, hall⟩ := hv y hr' hry
  have hvisit (i) (hi : i ∈ J) : ∀ᵐ ν ∂μ, ν ∈ G i \ E →
      Visits (convolutionDensity f σ ν) 0 y (c / √r) (β * r)
        {p | p ∈ closedBall (z i (D i ν)) r ∧
          |ν (IsotropicVariance.TestFunction.reflectTranslate f p)| ≤ R} := by
    filter_upwards [hhit i hi] with ν hh hν
    have hm : Measurable (convolutionDensity f σ ν) :=
      (hσ.continuous.comp (Infra.Example.continuous_convolution f hs ν)).measurable
    exact hall ν hν.2 hm (fun _ => hb _) (div_pos hc hpos).le he _ (hh hν.1)
  have hg (i) (hi : i ∈ J) := (hG i hi).diff hE
  have hh := hcol 0 y color hw h1 hg hD hST hwindows z hz hsep hvisit
  have hl := Finset.sum_le_sum (s := J) fun i hi =>
    collisionEnergy_discard (P := μ) (regionInfo_le (S i)) (hD i hi) (hG i hi) hE
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul] at hl
  exact hl.trans (add_le_add hh (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hprob (by norm_num)) (Nat.cast_nonneg _)))

end FPP3
