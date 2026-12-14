module

public import FPP3.Prism.SampledComparison

/-!
# Comparing records with identical unobserved coordinates

For a cutoff placed more than W + 2 units before the earlier crossing,
alignment keeps the whole continuation outside the affected region.
This comparison holds for every fresh draw.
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
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {z : Drawing (BoxGrid M)}

open IsotropicVariance.Infra.Curves

theorem continuation_cost_equal {ρ ρ' : Pt 2 → ℝ} {l r : ℝ}
    (hal : Aligned γ W c α) (hc : 0 < c) (hW : 0 ≤ W)
    (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) (hd : Pt.lon (γ.toFun l) = d)
    (hm : Measurable ρ) (hp : ∀ x, 0 ≤ ρ x) (hm' : Measurable ρ') (hp' : ∀ x, 0 ≤ ρ' x)
    (he : ∀ x, d - W ≤ Pt.lon x → ρ' x = ρ x) :
    pathCost ρ' (γ.subcurve l r hl hlr hr) = pathCost ρ (γ.subcurve l r hl hlr hr) := by
  rw [pathCost_integral _ hm hp, pathCost_integral _ hm' hp']
  refine integral_congr_ae ((γ.subcurve l r hl hlr hr).ae_mem_Icc.mono ?_)
  intro t ht
  have hh := subParam_mapsTo hlr ht
  have hb := aligned_backtrack hal hc hl hh.1 (hh.2.trans hr) hW
  rw [hd] at hb
  exact he _ (sub_le_comm.mp hb)

theorem shared_cut_compare {t : ℝ} (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (ht : t + 2 < d - W)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hγ : NearCurve (convolutionDensity f σ z.1.1) ε γ) (hal : Aligned γ W c α) :
    let ρ := convolutionDensity f σ z.1.1
    let q := convolutionDensity f σ (sampledNoise U (boxPoint s) p t z)
    coneResidual W c u e (recordCode N J u e ρ γ) q ≤
      coneResidual W c u d (recordCode N J u d ρ γ) q + ε + (4 * b + 2) * u := by
  intro ρ q
  have hm : Measurable ρ := (hσ.comp (continuous_noiseField hf _)).measurable
  have hq : Measurable q := (hσ.comp (continuous_noiseField hf _)).measurable
  have hb' : ∀ x, a ≤ ρ x ∧ ρ x ≤ b := fun _ => hb _
  obtain ⟨hl,hl'⟩ := decoded_record h0 h1 hd hu hm ha hb' hε hγ hN hJ
  obtain ⟨hr,hr'⟩ := decoded_record h0 h1 he hu hm ha hb' hε hγ hN hJ
  have hd' : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0,h1]; exact hd
  have he' : e ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0,h1]; exact he
  have hh := cone_residual_compare hal hc hW hd' he' hgap (decodedPosition_lon u d _)
    (decodedPosition_lon u e _) hu' hl hr hm (fun x => (hb' x).2)
    (ha.le.trans ((hb 0).1.trans (hb 0).2)) h0 hε hγ hl' hr' hq (fun _ => (hb _).2)
  have heq := continuation_cost_equal hal hc (zero_le_one.trans hW)
    (firstDepth_range γ d).1 (firstDepth_mono Pt.continuous_lon hd' he' (by linarith))
    (firstDepth_range γ e).2 (depth_visits Pt.continuous_lon hd').2.2.1 hm
    (fun x => ha.le.trans (hb' x).1) hq (fun _ => ha.le.trans (hb _).1)
    (fun x hx => sampled_density_agree hU hs hf σ hp hp' z (ht.trans_le hx))
  dsimp only at hh
  rw [heq,sub_self,add_zero] at hh
  exact hh

end FPP3
