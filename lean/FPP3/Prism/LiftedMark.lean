module

public import FPP3.Prism.LiftedTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regional marks tested before a Gaussian observation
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

theorem selected_lifted_mark [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hf : Measurable F) (hF : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι)
    {G : β → (WhiteNoiseConfig (Pt 2) × Γ) → ℝ}
    (hg : ∀ d, Measurable[(regionInfo S).prod mΓ] (G d)) (hb : ∀ d, ∃ M, ∀ z, |G d z| ≤ M) (P : Measure Γ) [IsProbabilityMeasure P] :
    (∫ z, F z.1 i * G (Y z.1) (liftedState U C A p z) ∂(μ.prod ((normalVector ι).prod P))) =
      ∑ d, ∫ z, terminalLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) z.1.1 z.2 * recordMark μ (regionInfo S) Y d F (bridgeNoise U C A p z.1.1 z.2) i * G d z.1 ∂((μ.prod P).prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let H := fun d (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ))) => G d (liftedState U C A p z)
  have he (d) : Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (fun z => G d z.1) :=
    (hg d).comp (@measurable_fst _ _ _ _)
  have hm (d) : Measurable (H d) := measurable_liftedTest (he d) U C A p
  have hi (d) : Integrable (H d) (μ.prod ((normalVector ι).prod P)) := by
    obtain ⟨L,hL⟩ := hb d
    exact Integrable.of_bound (hm d).aestronglyMeasurable L (ae_of_all _ fun z => by
      rw [Real.norm_eq_abs]
      exact hL _)
  have hj := selected_marked_integral (regionInfo_le S) hy hf hF i
    (fun d => regional_liftedTest hC (he d)) hi
  refine hj.trans (Finset.sum_congr rfl fun d _ => ?_)
  have hq := (recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) d).1
  have hr : Measurable (fun x => recordMark μ (regionInfo S) Y d F x i) :=
    (measurable_pi_apply i).comp (regional_recordMark.mono (regionInfo_le S) le_rfl)
  have hh := preserving_integral_real (liftedInput_preserving hμ hU C A hp hp' P)
    (((hq.mul hr).comp measurable_fst).mul (hm d))
  have hr' (z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ))) :
      liftedState U C A p (liftedInput U C A p z) = z.1 :=
    congrArg Prod.fst (liftedInput_reverse hU C A hp hp' z)
  simp only [Pi.mul_apply,Function.comp_def,H,hr'] at hh
  exact hh.symm

end FPP3
