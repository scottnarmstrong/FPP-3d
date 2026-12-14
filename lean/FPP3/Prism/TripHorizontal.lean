module

public import FPP3.Prism.TripPrices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed horizontal comparison for the selected crossing records
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions BigOperators

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}
variable {G : Set (WhiteNoiseConfig (Pt 2))} {α ε : ℝ} {r : ℕ}

theorem priceAt_horizontal (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hn : 100 ≤ n)
    (hN : (b * n + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * n + ε) / a) ≤ u * recordExtent n)
    (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = n • e₁ ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hr : W+2 < r) (hr' : (r : ℝ) ≤ n/2)
    (k i : ℕ) (hi : i ∈ planeIndices n) :
    (∫ z, max (priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+(↑(r+i) : ℝ)) (r+r : ℝ) z -
      priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) r z) 0 ∂μ.prod (normalVector (BoxGrid M))) ≤
      ε + (4*b+2)*u + μ.real Gᶜ * priceRange Q δ := by
  let d := planeStart n+i
  let e := planeStart n+(↑(r+i) : ℝ)
  have he : e = d + r := by unfold e d; push_cast; ring
  have he' : e - (r+r : ℝ) = d-r := by rw [he]; ring
  have hn' : 0 < n := by linarith
  have hy : ‖n • (e₁ : Pt 2)‖ = n := by
    rw [norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_pos hn',mul_one]
  have hy' : Pt.lon (n • (e₁ : Pt 2)) = n := by rw [Pt.lon_smul,Pt.lon_e₁,mul_one]
  have hd : 0 ≤ d ∧ d ≤ n/2 := by
    obtain ⟨_,hh,hl⟩ := plane_mem hn i hi
    exact ⟨by unfold d; linarith,hh⟩
  have hp := exposureVariance_bounds k
  have hm := shared_cut_expectation (t := d-r) (d := d) (e := e) (N := recordExtent n)
    (J := recordExtent n) μ hU hs hf hσ ha hb hc hW hp.1.le hp.2 (by linarith)
    hQ hδ hδ' hu hu' hε (by rw [hy]; exact hN) (by rw [hy]; exact hJ)
    (by rw [hy']; exact ⟨hd.1,by linarith [hd.2]⟩)
    (by rw [hy']; exact ⟨by linarith [hd.1],by linarith [hd.2]⟩)
    (by linarith) hG hsel hg
  unfold priceAt
  rw [show planeStart n + (↑(r+i) : ℝ) - (r+r : ℝ) = d-r from he']
  exact hm

theorem trip_horizontal_column (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hn : 100 ≤ n)
    (hN : (b * n + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * n + ε) / a) ≤ u * recordExtent n)
    (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = n • e₁ ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hr : W+2 < r) (hr' : (r : ℝ) ≤ n/2) (k : ℕ) :
    (𝔼 i ∈ planeIndices n, tripActual μ id U s f σ Q δ W c u n Γ sel i k r r) ≤
      (ε + (4*b+2)*u + μ.real Gᶜ * priceRange Q δ +
        (r : ℝ) * priceRange Q δ / (planeIndices n).card) / √(exposureVariance k * r) := by
  let X := fun i : ℕ => priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) r
  let Y := fun i : ℕ => priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) (r+r : ℝ)
  have hi := integrable_priceAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k
  have hx (i) : Integrable (X i) (μ.prod (normalVector (BoxGrid M))) := hi _ _
  have hy (i) : Integrable (Y i) (μ.prod (normalVector (BoxGrid M))) := hi _ _
  have hN' : 0 < planeCount n := by
    simpa only [planeIndices,Finset.card_range] using (planeIndices_nonempty hn).card_pos
  have hS := sqrt_pos_of_pos (mul_pos (exposureVariance_bounds k).1
    (show (0 : ℝ) < r by linarith))
  rw [planeIndices,Finset.card_range]
  exact finite_horizontal_bound (r := r) hN' hS hx hy
    (fun i z => priceAt_bounds hf hσ ha hb U s hQ hδ hδ' W c u n Γ sel k (planeStart n+i) (r+r : ℝ) z)
    (priceAt_horizontal μ hU hs hf hσ ha hb hc hW hQ hδ hδ' hu hu' hε hn hN hJ hG hsel hg hr hr' k)

end FPP3
