module

public import FPP3.Prism.SampledComparison

/-!
# Linearized comparison at a cut

The linear term is exactly the derivative on the original prefix
at the later crossing. The quadratic coefficient is independent of
the radius and of the number of coordinates.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b d e W c α ε D p L Q u η : ℝ} {N J : ℕ} {y : Pt 2}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {z : Drawing (BoxGrid M)}

noncomputable def pathCurvature (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b D : ℝ) : ℝ :=
  D * (((2 * b * 2 + 1) / a) * ∫ x, f x ^ 2)

theorem cellFamily_support_one (hU : CellFamily s H I U) (hs : s ≤ 1) (i : BoxGrid M) :
    tsupport ⇑(U i) ⊆ closedBall (boxPoint s i) 1 :=
  (hU.2.2.2 i).2.1.trans (closedBall_subset_closedBall (by linarith))

theorem prefix_taylor (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (hD : ∀ t, |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    {ν : WhiteNoiseConfig (Pt 2)} (hγ : NearCurve (convolutionDensity f σ ν) ε γ)
    (e : ℝ) (v : BoxGrid M → ℝ) :
    |pathCost (convolutionDensity f σ (noiseShift U ν v)) (prefixPath γ e) -
      pathCost (convolutionDensity f σ ν) (prefixPath γ e) -
        ∑ i, v i * pathGradient f σ U (prefixPath γ e) ν i| ≤
          pathCurvature f a b D * (∑ i, v i ^ 2) := by
  have hm := (hσ.continuous.comp (continuous_noiseField hf ν)).measurable
  have hh := prefixPath_near hm (fun _ => (hb _).2) hγ e
  refine pathCost_taylor hf hσ (fun x => ha.le.trans (hb x).1) hD
    (cellFamily_orthogonal hU) (cellFamily_support_one hU hs) (fun i => ?_) ν v
  refine (nearCurve_occupied_ball hm ha (fun _ => hb _) hε hh (boxPoint s i) (by norm_num)).trans ?_
  exact div_le_div_of_nonneg_right (add_le_add le_rfl hε') ha.le

theorem sampled_taylor (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hγ : NearCurve (convolutionDensity f σ z.1.1) ε γ) (hal : Aligned γ W c α)
    (hz : GoodDraw U L z) (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η)
    (hv' : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0) :
    let ρ := convolutionDensity f σ z.1.1
    let δ := drawError D H (∫ x, f x) p L η
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    coneResidual W c u e D₁ (convolutionDensity f σ
      (sampledNoise U (boxPoint s) p d ((noiseShift U z.1.1 v,z.1.2),z.2))) ≤
        coneResidual W c u d D₀ (convolutionDensity f σ
          (sampledNoise U (boxPoint s) p (d+10) z)) +
        ((∑ i, v i * pathGradient f σ U (prefixPath γ e) z.1.1 i) +
          pathCurvature f a b D * (∑ i, v i ^ 2)) +
        cutError b c W ε u δ := by
  intro ρ δ D₀ D₁
  have hh := sampled_compare hU hs hf hpos hσ (fun t => (hD t).1) ha hb hc hW hp hp' hL
    hu hu' hε hN hJ hd he hgap h0 h1 hγ hal hz hη hv hv'
  have ht := prefix_taylor hU hs hf hσ (fun t => (hD t).2) ha hb hε hε' hγ e v
  exact hh.trans (add_le_add (add_le_add le_rfl (sub_le_iff_le_add'.mp (abs_le.mp ht).2)) le_rfl)

end FPP3
