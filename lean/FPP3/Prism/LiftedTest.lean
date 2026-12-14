module

public import FPP3.Prism.LiftedObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact selected expectation under a terminal likelihood
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {Γ : Type*} [mΓ : MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]

theorem regional_liftedTest (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    {G : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ)) → ℝ} (hg : Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] G)
    (y : (ι → ℝ) × Γ) :
    Measurable[regionInfo S] (fun w => G (liftedState U C A p (w,y),liftedInnovation U C A p (w,y))) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  have hh : Measurable (fun w => bridgeNoise U C A p w y.1) :=
    regional_noiseObservation hC measurable_id measurable_const
  exact hg.comp ((hh.prodMk (measurable_const (a := y.2))).prodMk (regional_observation_innovation hC y.1))

theorem measurable_liftedTest {G : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ)) → ℝ}
    (hg : Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] G) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) :
    Measurable (fun z => G (liftedState U C A p z,liftedInnovation U C A p z)) := by
  have hh : Measurable G := measurable_product_extension
    (sup_le_sup (MeasurableSpace.comap_mono (regionInfo_le S)) le_rfl) hg
  exact hh.comp ((measurable_liftedState U C A p).prodMk
    (measurable_liftedInnovation U C A p))

theorem selected_lifted_integral [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    {G : β → ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ)) → ℝ}
    (hg : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (G d)) (hb : ∀ d, ∃ M, ∀ z, |G d z| ≤ M) (P : Measure Γ) [IsProbabilityMeasure P] :
    (∫ z, G (Y z.1) (liftedState U C A p z,liftedInnovation U C A p z) ∂(μ.prod ((normalVector ι).prod P))) =
      ∑ d, ∫ z, terminalLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) z.1.1 z.2 * G d z ∂((μ.prod P).prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let H := fun d z => G d (liftedState U C A p z,liftedInnovation U C A p z)
  have hm (d) : Measurable (H d) := measurable_liftedTest (hg d) U C A p
  have hi (d) : Integrable (H d) (μ.prod ((normalVector ι).prod P)) := by
    obtain ⟨L,hL⟩ := hb d
    exact Integrable.of_bound (hm d).aestronglyMeasurable L (ae_of_all _ fun z => by
      rw [Real.norm_eq_abs]
      exact hL _)
  have he := selected_auxiliary_integral (regionInfo_le S) hy hi
    (fun d => regional_liftedTest hC (hg d))
  refine he.trans (Finset.sum_congr rfl fun d _ => ?_)
  have hq := (recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) d).1
  have hh := preserving_integral_real (liftedInput_preserving hμ hU C A hp hp' P)
    ((hq.comp measurable_fst).mul (hm d))
  simp only [Pi.mul_apply,Function.comp_def,H,liftedInput_reverse hU C A hp hp'] at hh
  exact hh.symm

end FPP3
