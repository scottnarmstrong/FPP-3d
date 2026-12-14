module

public import FPP3.Prism.GaussianArcAverage
public import Mathlib.Analysis.Convex.Integral

/-!
# Pisier's Gaussian comparison by rotation

Apply Jensen first along the quarter circle, then once more to
average out the independent endpoint. Both applications establish
integrability of the smaller expression as part of the proof.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {F : (ι → ℝ) → ℝ} {φ : ℝ → ℝ}

theorem gaussianArc_jensen (hf : LocallyLipschitz F)
    (hd : ∀ᵐ x ∂normalVector ι, DifferentiableAt ℝ F x)
    (hc : ConvexOn ℝ univ φ) (hm : Continuous φ) (hp : ∀ u, 0 ≤ φ u) (t : ℝ)
    (hi : Integrable (fun z => φ (t * gaussianVelocity F z)) (normalPairLaw ι)) :
    let G := fun z : (ι → ℝ) × (ι → ℝ) => φ (t * (F z.1 - F z.2))
    Integrable G (normalPairLaw ι) ∧
      (∫ z, G z ∂normalPairLaw ι) ≤ ∫ z, φ (t * gaussianVelocity F z) ∂normalPairLaw ι := by
  intro G
  let V := fun z => φ (t * gaussianVelocity F z)
  have hv : Measurable V := hm.measurable.comp
    (measurable_const.mul (measurable_gaussianVelocity F))
  have hg : Measurable G :=
    hm.measurable.comp (measurable_const.mul
      ((hf.continuous.measurable.comp measurable_fst).sub
        (hf.continuous.measurable.comp measurable_snd)))
  obtain ⟨hj,he⟩ := gaussianArc_average hv (fun _ => hp _) hi
  have hh : ∀ᵐ z ∂normalPairLaw ι, G z ≤ ∫ s, V (gaussianArc s z) ∂unitTime := by
    filter_upwards [gaussianArc_integral hf hd,hj.prod_left_ae] with z hz hz'
    unfold G
    rw [← hz.2,← integral_const_mul]
    exact hc.map_integral_le hm.continuousOn isClosed_univ
      (ae_of_all _ fun _ => mem_univ _) (hz.1.const_mul _) hz'
  have hg' := hj.integral_prod_right.mono' hg.aestronglyMeasurable
    (hh.mono fun z hz => by rw [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ G z from hp _)]; exact hz)
  exact ⟨hg',(integral_mono_ae hg' hj.integral_prod_right hh).trans_eq he⟩

theorem independent_endpoint_jensen {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {f : Ω → ℝ} (hf : Integrable f P)
    (hc : ConvexOn ℝ univ φ) (hm : Continuous φ) (hp : ∀ u, 0 ≤ φ u) (t : ℝ)
    (hi : Integrable (fun z => φ (t * (f z.1 - f z.2))) (P.prod P)) :
    let G := fun x => φ (t * (f x - ∫ y, f y ∂P))
    Integrable G P ∧ (∫ x, G x ∂P) ≤ ∫ z, φ (t * (f z.1 - f z.2)) ∂P.prod P := by
  intro G
  have hg : AEStronglyMeasurable G P := (hm.comp_aestronglyMeasurable
    (aestronglyMeasurable_const.mul (hf.aestronglyMeasurable.sub aestronglyMeasurable_const)))
  have hh : ∀ᵐ x ∂P, G x ≤ ∫ y, φ (t * (f x - f y)) ∂P := by
    filter_upwards [hi.prod_right_ae] with x hx
    have hu := hc.map_integral_le hm.continuousOn isClosed_univ
      (ae_of_all _ fun _ => mem_univ _) (((integrable_const (f x)).sub hf).const_mul t) hx
    simp only [Pi.sub_apply] at hu
    rw [integral_const_mul,integral_sub (integrable_const _) hf,integral_const,
      probReal_univ,one_smul] at hu
    exact hu
  have hg' := hi.integral_prod_left.mono' hg
    (hh.mono fun x hx => by rw [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ G x from hp _)]; exact hx)
  rw [integral_prod _ hi]
  exact ⟨hg',integral_mono_ae hg' hi.integral_prod_left hh⟩

theorem gaussian_comparison (hf : LocallyLipschitz F)
    (hd : ∀ᵐ x ∂normalVector ι, DifferentiableAt ℝ F x)
    (hF : Integrable F (normalVector ι))
    (hc : ConvexOn ℝ univ φ) (hm : Continuous φ) (hp : ∀ u, 0 ≤ φ u) (t : ℝ)
    (hi : Integrable (fun z => φ (t * gaussianVelocity F z)) (normalPairLaw ι)) :
    let G := fun x => φ (t * (F x - ∫ y, F y ∂normalVector ι))
    Integrable G (normalVector ι) ∧
      (∫ x, G x ∂normalVector ι) ≤ ∫ z, φ (t * gaussianVelocity F z) ∂normalPairLaw ι := by
  obtain ⟨hj,hj'⟩ := gaussianArc_jensen hf hd hc hm hp t hi
  obtain ⟨hk,hk'⟩ := independent_endpoint_jensen hF hc hm hp t hj
  exact ⟨hk,hk'.trans hj'⟩

end FPP3
