module

public import FPP3.Prism.RegionalReference

/-!
# Averaging over a redraw of selected innovations

For the row comparison one may apply a scalar contraction to the
strip change and then average over a new draw on a subset. This
keeps both the Lipschitz bound and the fresh mean.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

noncomputable def spliceAverage (S : Set ι) (F : (ι → ℝ) → ℝ) (x : ι → ℝ) : ℝ :=
  ∫ y, F (gaussianSplice S x y) ∂normalVector ι

variable {F : (ι → ℝ) → ℝ} {M L : ℝ} {ψ : ℝ → ℝ}

theorem measurable_spliceAverage {Ω : Type*} [MeasurableSpace Ω] {G : Ω → (ι → ℝ) → ℝ}
    (hm : Measurable (Function.uncurry G)) (S : Set ι) :
    Measurable (Function.uncurry (fun w => spliceAverage S (G w))) := by
  let H := fun z : Ω × (ι → ℝ) => fun y => G z.1 (gaussianSplice S z.2 y)
  have he : Measurable (Function.uncurry H) :=
    hm.comp (measurable_fst.fst.prodMk ((gaussianSplice_preserving S).measurable.comp
      (measurable_fst.snd.prodMk measurable_snd)))
  exact he.stronglyMeasurable.integral_prod_right.measurable

theorem measurable_transform_splice {Ω : Type*} [MeasurableSpace Ω] {G : Ω → (ι → ℝ) → ℝ}
    {H : Ω → Ω} (hm : Measurable (Function.uncurry G)) (hh : Measurable H)
    (hψ : Measurable ψ) (S : Set ι) :
    Measurable (Function.uncurry (fun w => spliceAverage S (ψ ∘ G (H w)))) := by
  apply measurable_spliceAverage
  have he : Measurable (fun z : Ω × (ι → ℝ) => (H z.1,z.2)) :=
    (hh.comp measurable_fst).prodMk measurable_snd
  exact hψ.comp (hm.comp he)

theorem spliceAverage_abs_le {S : Set ι} (hm : Measurable F) (hb : ∀ x, |F x| ≤ M)
    (x : ι → ℝ) : |spliceAverage S F x| ≤ M := by
  let G := fun y => F (gaussianSplice S x y)
  have hg : Measurable G :=
    hm.comp ((gaussianSplice_preserving S).measurable.comp (measurable_prodMk_left (x := x)))
  have hi : Integrable G (normalVector ι) := Integrable.of_bound hg.aestronglyMeasurable M
    (ae_of_all _ fun y => by rw [Real.norm_eq_abs]; exact hb _)
  have he := integral_mono hi.abs (integrable_const M) (fun _ => hb _)
  change |∫ y, G y ∂normalVector ι| ≤ M
  simpa only [integral_const,probReal_univ,one_smul] using abs_integral_le_integral_abs.trans he

theorem euclideanLipSq_splice (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (S : Set ι) (y : ι → ℝ) :
    EuclideanLipSq L (fun x => F (gaussianSplice S x y)) := by
  intro x z
  refine (hf _ _).trans (mul_le_mul_of_nonneg_left (Finset.sum_le_sum ?_) hL)
  intro i _
  by_cases hi : i ∈ S
  · rw [gaussianSplice_left hi,gaussianSplice_left hi]
  rw [gaussianSplice_right hi,gaussianSplice_right hi,sub_self]
  simpa using sq_nonneg (x i - z i)

theorem euclideanLipSq_spliceAverage (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (S : Set ι) :
    EuclideanLipSq L (spliceAverage S F) := by
  refine projectInput_lipschitz (G := fun z => F (gaussianSplice S z.1 z.2))
    hL ?_ (euclideanLipSq_splice hL hf S)
  intro x
  have he : (fun y => F (gaussianSplice S x y)) = fun y => F (gaussianSplice Sᶜ y x) := by
    funext y
    rw [gaussianSplice,gaussianSplice,compl_compl,add_comm]
  change Integrable (fun y => F (gaussianSplice S x y)) _
  rw [he]
  exact (euclideanLipSq_memLp hL (euclideanLipSq_splice hL hf Sᶜ x)).integrable (by norm_num)

theorem contraction_abs_le (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0) (x : ℝ) : |ψ x| ≤ |x| := by
  simpa only [Real.norm_eq_abs,hψ₀,sub_zero,NNReal.coe_one,one_mul] using
    lipschitzWith_iff_norm_sub_le.mp hψ x 0

theorem euclideanLipSq_contraction (hψ : LipschitzWith 1 ψ) (hf : EuclideanLipSq L F) :
    EuclideanLipSq L (ψ ∘ F) := by
  intro x y
  have he := lipschitzWith_iff_norm_sub_le.mp hψ (F x) (F y)
  simp only [Real.norm_eq_abs,NNReal.coe_one,one_mul] at he
  have hh := pow_le_pow_left₀ (abs_nonneg _) he 2
  rw [sq_abs,sq_abs] at hh
  exact hh.trans (hf x y)

end FPP3
