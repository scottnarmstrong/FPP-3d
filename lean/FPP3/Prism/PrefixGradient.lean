module

public import FPP3.Prism.GradientLower
import Mathlib.Tactic.Linarith

/-!
# The measurable gradient on regular crossings

A measurable event selects the ordinary regular crossings. The
gradient of the fixed chosen prefix is set to zero off that event.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*}

noncomputable def prefixGradient (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (Γ : ℕ → RectifiableCurve (Pt 2))
    (s : WhiteNoiseConfig (Pt 2) → ℕ) (G : Set (WhiteNoiseConfig (Pt 2))) (t : ℝ)
    (ν : WhiteNoiseConfig (Pt 2)) : ι → ℝ :=
  G.indicator (fun ν => pathGradient f σ U (prefixPath (Γ (s ν)) t) ν) ν

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {Γ : ℕ → RectifiableCurve (Pt 2)}
  {s : WhiteNoiseConfig (Pt 2) → ℕ} {G : Set (WhiteNoiseConfig (Pt 2))}
  {a b c α W D ε u t : ℝ}

theorem measurable_prefixGradient (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hs : Measurable s) (hG : MeasurableSet G) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (t : ℝ) :
    Measurable (prefixGradient f σ U Γ s G t) := by
  let F : ℕ × WhiteNoiseConfig (Pt 2) → ι → ℝ :=
    fun p => pathGradient f σ U (prefixPath (Γ p.1) t) p.2
  have hm : Measurable F := measurable_from_prod_countable_right
    fun i => measurable_pathGradient hf hσ U (prefixPath (Γ i) t)
  exact (hm.comp (hs.prodMk measurable_id)).indicator hG

variable [Fintype ι] {C : ι → Pt 2} {J : Finset ι}

theorem prefix_gradient_upper (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hd : ∀ z, |deriv σ z| ≤ D)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hJ : ∀ i ∈ J, t - u ≤ Pt.lon (C i))
    (hc : 0 < c) (hW : 1 ≤ W) (hr : W ≤ u) (hε : 0 ≤ ε) (he : ε ≤ 1)
    (hG : ∀ ν ∈ G, let γ := Γ (s ν)
      t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) ∧
      NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (ν : WhiteNoiseConfig (Pt 2)) :
    ∑ i ∈ J, prefixGradient f σ U Γ s G t ν i ^ 2 ≤
      (5 * coneSlope c * u) * (D ^ 2 * ((2 * b * 2 + 1) / a) * ∫ y, f y ^ 2) := by
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hL : 0 < coneSlope c := by linarith only [coneSlope_lower hc]
  have hr' := zero_lt_one.trans_le (hW.trans hr)
  by_cases hν : ν ∈ G
  · obtain ⟨ht,hnear,hal⟩ := hG ν hν
    have hm := (hσ.continuous.comp (continuous_noiseField hf ν)).measurable
    have hh := prefixPath_near hm (fun _ => (hb _).2) hnear t
    simp only [prefixGradient, indicator_of_mem hν]
    refine cone_gradient_bound hf hσ hd hU hu (fun i => ?_) (by positivity)
      (prefixPath_cone hal hc hW ht) hW hL hr hJ ν
    refine (nearCurve_occupied_ball hm ha (fun _ => hb _) hε hh (C i) (by norm_num)).trans ?_
    exact div_le_div_of_nonneg_right (add_le_add le_rfl he) ha.le
  have hi : 0 ≤ ∫ y, f y ^ 2 := integral_nonneg fun _ => sq_nonneg _
  simp only [prefixGradient, indicator_of_notMem hν, Pi.zero_apply, zero_pow (show 2 ≠ 0 by decide),
    Finset.sum_const_zero]
  positivity

end FPP3
