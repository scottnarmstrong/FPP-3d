module

public import FPP3.Prism.GaussianRotation
public import FPP3.Prism.EuclideanGradient
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quarter circle between independent Gaussian vectors

Time runs from zero to one. The second returned coordinate is
the negative velocity divided by π/2. Its law is independent of
the first coordinate at each fixed time.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

noncomputable def normalPairLaw (ι : Type*) [Fintype ι] :=
  (normalVector ι).prod (normalVector ι)

instance normalPairLaw_probability (ι : Type*) [Fintype ι] :
    IsProbabilityMeasure (normalPairLaw ι) := by
  unfold normalPairLaw
  infer_instance

noncomputable def gaussianArc (t : ℝ) (z : (ι → ℝ) × (ι → ℝ)) :
    (ι → ℝ) × (ι → ℝ) :=
  (cos (π/2*t) • z.1 + sin (π/2*t) • z.2, sin (π/2*t) • z.1 - cos (π/2*t) • z.2)

theorem gaussianArc_preserving (ι : Type*) [Fintype ι] (t : ℝ) :
    MeasurePreserving (gaussianArc t) (normalPairLaw ι) (normalPairLaw ι) :=
  normalPair_preserving (a := fun _ => cos (π/2*t)) (b := fun _ => sin (π/2*t))
    (fun _ => cos_sq_add_sin_sq _)

theorem continuous_gaussianArc (ι : Type*) [Fintype ι] :
    Continuous (Function.uncurry (gaussianArc (ι := ι))) := by
  unfold Function.uncurry gaussianArc
  fun_prop

theorem gaussianArc_hasDerivAt (z : (ι → ℝ) × (ι → ℝ)) (t : ℝ) :
    HasDerivAt (fun u => (gaussianArc u z).1) (-(π/2) • (gaussianArc t z).2) t := by
  have ht : HasDerivAt (fun u => π/2*u) (π/2) t := by
    simpa using (hasDerivAt_id' t).const_mul (π/2)
  have he := (ht.cos.smul_const z.1).add (ht.sin.smul_const z.2)
  have hh : -(π/2) • (gaussianArc t z).2 =
      (-sin (π/2*t)*(π/2)) • z.1 + (cos (π/2*t)*(π/2)) • z.2 := by
    funext i
    simp only [gaussianArc,Pi.smul_apply,smul_eq_mul,Pi.add_apply,Pi.sub_apply]
    ring
  rw [hh]
  exact he

theorem gaussianArc_first_ac {F : (ι → ℝ) → ℝ} (hf : LocallyLipschitz F)
    (z : (ι → ℝ) × (ι → ℝ)) :
    AbsolutelyContinuousOnInterval (fun t => F (gaussianArc t z).1) 0 1 := by
  have hc : ContDiff ℝ 1 (fun t => (gaussianArc t z).1) := by
    unfold gaussianArc
    fun_prop
  have hh := hf.comp hc.locallyLipschitz
  obtain ⟨_,hk⟩ := LocallyLipschitzOn.exists_lipschitzOnWith_of_compact
    (isCompact_uIcc (a := (0 : ℝ)) (b := 1)) hh.locallyLipschitzOn
  exact hk.absolutelyContinuousOnInterval

theorem gaussianArc_ae {p : (ι → ℝ) → Prop} (hp : ∀ᵐ x ∂normalVector ι, p x) :
    ∀ᵐ z ∂normalPairLaw ι, ∀ᵐ t : ℝ, p (gaussianArc t z).1 := by
  let G := (toMeasurable (normalVector ι) {x | ¬ p x})ᶜ
  have hg : MeasurableSet G := (measurableSet_toMeasurable _ _).compl
  have hh : ∀ᵐ x ∂normalVector ι, x ∈ G := by
    rw [ae_iff]
    change normalVector ι Gᶜ = 0
    rw [show Gᶜ = _ from compl_compl _,measure_toMeasurable]
    exact ae_iff.mp hp
  have hi : ∀ᵐ z ∂normalPairLaw ι, z.1 ∈ G :=
    Measure.quasiMeasurePreserving_fst.ae hh
  have he : ∀ᵐ z ∂normalPairLaw ι, ∀ᵐ t : ℝ, (gaussianArc t z).1 ∈ G := by
    rw [Measure.ae_ae_comm]
    · exact ae_of_all _ fun t => (gaussianArc_preserving ι t).quasiMeasurePreserving.ae hi
    exact hg.preimage (((continuous_gaussianArc ι).comp continuous_swap).fst.measurable)
  filter_upwards [he] with z hz
  filter_upwards [hz] with t ht
  by_contra h
  exact ht (subset_toMeasurable _ _ h)

end FPP3
