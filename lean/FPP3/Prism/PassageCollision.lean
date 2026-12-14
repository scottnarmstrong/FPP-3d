module

public import FPP3.Prism.Shift
public import FPP3.Prism.GaussianCollision

/-!
# Collision estimate for passage through a smooth Gaussian medium

This version allows any finite collection of groups and any past regions
with a separation window. The geometric input is an occupation property of
near-minimizing paths. No tail estimate on the passage time is needed.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter
open IsotropicVariance.Infra
open scoped Distributions

namespace FPP3

variable {m : ℕ}
  {μ : Measure (WhiteNoiseConfig (Pt m))}
  {f : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ} {M R : ℝ}

/-- The constant c depends only on the response and the field cutoff.
The length L, tolerance ε and shift amplitude a are arbitrary. -/
theorem gaussian_passage_collision (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (hb : ∀ z, 0 ≤ σ z ∧ σ z ≤ M)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) (hR : 0 ≤ R) :
    ∃ c : ℝ, 0 < c ∧
    ∀ {ι κ : Type*} [Fintype ι] [Fintype κ] (x y : Pt m) (color : ι → κ) {J : Finset ℕ}
      {S T : ℕ → Set (Pt m)} {D : ℕ → WhiteNoiseConfig (Pt m) → ι}
      {G : ℕ → Set (WhiteNoiseConfig (Pt m))} {w : ℕ} {B L ε a : ℝ},
    0 < B → 0 < w → 0 ≤ L → 0 ≤ ε →
    0 < a * (∫ z, f z) → a * (∫ z, f z) ≤ 1 → ε < c * (a * (∫ z, f z)) * L →
    (∀ i ∈ J, MeasurableSet (G i)) → (∀ i ∈ J, ∀ b, MeasurableSet {ν | D i ν = b}) →
    (∀ i ∈ J, Disjoint (interior (S i)) (interior (T i))) →
    (∀ i ∈ J, ∀ j ∈ J, i + w ≤ j → S i ∪ T i ⊆ S j) →
    ∀ u : ℕ → ι → 𝓓((⊤ : Opens (Pt m)), ℝ),
    (∀ i ∈ J, ∀ b z, 0 ≤ u i b z) →
    (∀ i ∈ J, ∀ b, tsupport ⇑(u i b) ⊆ T i) →
    (∀ i ∈ J, ∀ b, exp (∫ z, u i b z ^ 2) - 1 ≤ B) →
    (∀ i ∈ J, ∀ b c, color b = color c → c ≠ b →
      Disjoint (tsupport ⇑(u i b)) (tsupport ⇑(u i c))) →
    (∀ i ∈ J, ∀ᵐ ν ∂μ, ν ∈ G i → Visits (convolutionDensity f σ ν) x y ε L
      (effectiveRegion f (u i (D i ν)) a R ν)) →
    (c * (a * (∫ z, f z)) * L - ε) ^ 2 *
      (∑ i ∈ J, collisionEnergy μ (regionInfo (S i)) (D i) (G i)) ≤
      Fintype.card κ * (w * B *
        variance (fun ν => passageTime (convolutionDensity f σ ν) x y) μ) := by
  obtain ⟨d, c, hd', hc, hmono, hresp⟩ := response_gain hσ hd hR
  refine ⟨c, hc, ?_⟩
  intro ι κ _ _ x y color J S T D G w B L ε a hB hw hL hε ha ha' hgap hG hD hST hwindows
    u hu hus hsize hort hvisit
  let : IsProbabilityMeasure μ := WhiteNoiseProps.isProbabilityMeasure hμ
  let F := fun ν => passageTime (convolutionDensity f σ ν) x y
  let v := fun i b => (-d) • u i b
  have hsub (i b) : tsupport ⇑(v i b) ⊆ tsupport ⇑(u i b) := by
    refine closure_mono fun z hz => ?_
    change u i b z ≠ 0
    change -d * u i b z ≠ 0 at hz
    exact right_ne_zero_of_mul hz
  have hpos (ν) : 0 ≤ F ν := by
    have h := TimeConstant.passage_bounds (σ := convolutionDensity f σ ν)
      (le_refl 0) (fun _ => hb _) x y
    rw [zero_mul] at h
    exact h.1
  refine gaussian_collision color hμ (passage_memLp hμ hs hσ.continuous hb x y 2)
    hpos (sub_pos.mpr hgap) hB hw hG hD hST hwindows v
    (fun i hi b => (hsub i b).trans (hus i hi b)) ?_
    (fun i hi b b' he hn => (hort i hi b b' he hn).mono (hsub i b) (hsub i b')) ?_
  · intro i hi b
    have he : (fun z => v i b z ^ 2) = fun z => u i b z ^ 2 := by
      funext z
      change (-d * u i b z) ^ 2 = _
      rw [mul_pow, neg_sq, hd', one_mul]
    rw [he]
    exact hsize i hi b
  intro i hi b
  filter_upwards [hvisit i hi] with ν hv
  obtain ⟨h, hg⟩ := visits_shift_gain hp hs hb hc hmono hresp ha ha' (hu i hi b) hL hε ν x y
  by_cases hn : ν ∈ G i ∩ {z | D i z = b}
  · rw [indicator_of_mem hn]
    have he : D i ν = b := hn.2
    have hh := hv hn.1
    rw [he] at hh
    exact le_sub_iff_add_le'.mpr (hg hh)
  rw [indicator_of_notMem hn, sub_zero]
  exact h

end FPP3
