module

public import FPP3.Prism.GaussianArcAverage

/-!
# Replacing a specified set of coordinates

A fresh product vector remains fresh when any fixed subset of its
coordinates is taken from a second independent copy. Tests may be
unbounded in the integral identity.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

noncomputable def gaussianSplice (S : Set ι) (x y : ι → ℝ) : ι → ℝ :=
  S.indicator x + Sᶜ.indicator y

omit [Fintype ι] in
theorem gaussianSplice_left {S : Set ι} {i : ι} (hi : i ∈ S) (x y : ι → ℝ) :
    gaussianSplice S x y i = x i := by
  simp [gaussianSplice,hi]

omit [Fintype ι] in
theorem gaussianSplice_right {S : Set ι} {i : ι} (hi : i ∉ S) (x y : ι → ℝ) :
    gaussianSplice S x y i = y i := by
  simp [gaussianSplice,hi]

theorem gaussianSplice_preserving (S : Set ι) :
    MeasurePreserving (Function.uncurry (gaussianSplice S)) (normalPairLaw ι) (normalVector ι) := by
  let l := S.indicator (1 : ι → ℝ)
  let r := Sᶜ.indicator (1 : ι → ℝ)
  have he (i : ι) : l i ^ 2 + r i ^ 2 = 1 := by
    by_cases h : i ∈ S <;> simp [l,r,h]
  have hh : Function.uncurry (gaussianSplice S) = Prod.fst ∘ normalPair l r := by
    funext z i
    by_cases h : i ∈ S <;> simp [Function.uncurry,gaussianSplice,normalPair,l,r,h]
  rw [hh]
  exact (measurePreserving_fst (μ := normalVector ι) (ν := normalVector ι)).comp
    (normalPair_preserving he)

theorem gaussianSplice_integral (S : Set ι) {F : (ι → ℝ) → ℝ}
    (hm : Measurable F) :
    (∫ z, F (gaussianSplice S z.1 z.2) ∂normalPairLaw ι) = ∫ x, F x ∂normalVector ι :=
  preserving_integral_real (gaussianSplice_preserving S) hm

theorem gaussianSplice_average (S : Set ι) {F : (ι → ℝ) → ℝ}
    (hm : Measurable F) (hi : Integrable F (normalVector ι)) :
    (∫ x, (∫ y, F (gaussianSplice S x y) ∂normalVector ι) ∂normalVector ι) =
      ∫ x, F x ∂normalVector ι := by
  have he : Integrable (fun z => F (gaussianSplice S z.1 z.2)) (normalPairLaw ι) :=
    ((gaussianSplice_preserving S).integrable_comp hi.aestronglyMeasurable).mpr hi
  rw [← integral_prod _ he]
  exact gaussianSplice_integral S hm

end FPP3
