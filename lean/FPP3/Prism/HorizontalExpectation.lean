module

public import FPP3.Prism.HorizontalPrediction
public import FPP3.Prism.ContactError
import Mathlib.Tactic.Linarith

/-!
# The averaged horizontal sign estimate

The fresh cutoff is common to both predictions. A failed alignment
costs at most the price range. Only the rounding error and the
near-minimization tolerance enter on the alignment event.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b d e W c α ε D p L Q u η : ℝ} {N J : ℕ} {y : Pt 2}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)} {δ : ℝ}
  {A : Set (Drawing (BoxGrid M))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}

theorem shared_cut_expectation {t : ℝ} (μ : Measure (WhiteNoiseConfig (Pt 2)))
    [IsProbabilityMeasure μ] (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (ht : t + 2 < d - W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) :
    let V := fun x (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) =>
      cutPrediction U (boxPoint s) p t f σ Q δ W c u x
        (recordCode N J u x (convolutionDensity f σ z.1) (Γ (sel z.1))) z
    (∫ z, max (V e z - V d z) 0 ∂μ.prod (normalVector (BoxGrid M))) ≤
      ε + (4 * b + 2) * u + μ.real Gᶜ * priceRange Q δ := by
  intro V
  let R := normalVector (BoxGrid M)
  let r := ε + (4 * b + 2) * u
  let F := fun z => max (V e z - V d z) 0
  have hm (x) : Measurable (V x) :=
    measurable_selected (D := fun z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ) =>
        recordCode N J u x (convolutionDensity f σ z.1) (Γ (sel z.1)))
      (fun i => (recordCode_measurable hf hσ ha hb hsel Γ N J u x i).preimage measurable_fst)
      (measurable_cutPrediction hf hσ ha hb U (boxPoint s) p t Q δ W c u x)
  have hF : Measurable F := ((hm e).sub (hm d)).max measurable_const
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hr : 0 ≤ r := by unfold r; positivity
  have hprice := priceRange_nonneg hQ hδ hδ'
  have huF (z) : F z ≤ priceRange Q δ := by
    have hh := cutPrediction_bounds (N := N) (J := J) hf hσ ha hb U (boxPoint s) p t hQ hδ hδ' W c u
    exact max_le (sub_le_sub (hh e _ z).2 (hh d _ z).1) hprice
  have hi : Integrable F (μ.prod R) :=
    Integrable.of_bound hF.aestronglyMeasurable _ (Filter.Eventually.of_forall fun z => by
      rw [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ F z from le_max_right _ _)]
      exact huF z)
  have hj : Integrable (fun z => r + (Prod.fst ⁻¹' Gᶜ).indicator
      (fun _ => priceRange Q δ) z) (μ.prod R) :=
    (integrable_const _).add ((integrable_const _).indicator (hG.compl.preimage measurable_fst))
  refine le_trans (integral_mono hi hj ?_) ?_
  · intro z
    dsimp only
    by_cases hz : z.1 ∈ G
    · have hnot : z ∉ Prod.fst ⁻¹' Gᶜ := fun h => h hz
      rw [indicator_of_notMem hnot,add_zero]
      obtain ⟨h0,h1,hγ,hal⟩ := hg z.1 hz
      exact max_le (sub_le_iff_le_add'.mpr (shared_cut_prediction (obs := z) hU hs
        hf hσ ha hb hc hW hp hp' ht hQ hδ hδ' hu hu' hε hN hJ hd he hgap h0 h1 hγ hal)) hr
    rw [indicator_of_mem (show z ∈ Prod.fst ⁻¹' Gᶜ from hz)]
    exact (huF z).trans (le_add_of_nonneg_left hr)
  have hh : (μ.prod R).real (Prod.fst ⁻¹' Gᶜ) = μ.real Gᶜ :=
    measurePreserving_fst.measureReal_preimage hG.compl.nullMeasurableSet
  rw [integral_add (integrable_const _) ((integrable_const _).indicator
      (hG.compl.preimage measurable_fst)), integral_const, probReal_univ, one_smul,
    integral_indicator (hG.compl.preimage measurable_fst), setIntegral_const, smul_eq_mul, hh]

end FPP3
