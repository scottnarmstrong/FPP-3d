module

public import FPP3.Braids.HatCovariance
public import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coupling two laws on a common observation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
open scoped ProbabilityTheory MeasureTheory
variable {Ω₁ Θ : Type*} [MeasurableSpace Ω₁] [MeasurableSpace Θ] {P₁ : Measure Ω₁}


theorem projected_compProd [IsProbabilityMeasure P] {F : Ω → Θ} (hf : Measurable F)
    (κ : Kernel Θ Ω₁) [IsMarkovKernel κ] :
    (P ⊗ₘ κ.comap F hf).map (fun z => (F z.1,z.2)) = (P.map F) ⊗ₘ κ := by
  have hm : Measurable (fun z : Ω × Ω₁ => (F z.1,z.2)) :=
    (hf.comp measurable_fst).prodMk measurable_snd
  ext s hs
  rw [Measure.map_apply hm hs,Measure.compProd_apply (hm hs),Measure.compProd_apply hs,
    lintegral_map (Kernel.measurable_kernel_prodMk_left hs) hf]
  rfl

theorem projected_coupling [IsProbabilityMeasure P] [IsProbabilityMeasure P₁]
    [StandardBorelSpace Ω₁] [Nonempty Ω₁] [MeasurableEq Θ]
    {F : Ω → Θ} {G : Ω₁ → Θ} (hf : Measurable F) (hg : Measurable G)
    (he : P.map F = P₁.map G) :
    ∃ R : Measure (Ω × Ω₁), MeasurePreserving Prod.fst R P ∧
      MeasurePreserving Prod.snd R P₁ ∧ ∀ᵐ z ∂R, F z.1 = G z.2 := by
  let κ := condDistrib id G P₁
  let R := P ⊗ₘ κ.comap F hf
  let H (z : Ω × Ω₁) := (F z.1,z.2)
  have hm : Measurable H := (hf.comp measurable_fst).prodMk measurable_snd
  have hh : R.map H = P₁.map (fun x => (G x,x)) := by
    rw [show R.map H = _ from projected_compProd (P := P) hf κ,he]
    exact compProd_map_condDistrib hg.aemeasurable aemeasurable_id
  refine ⟨R,⟨measurable_fst,Measure.fst_compProd _ _⟩,⟨measurable_snd,?_⟩,?_⟩
  · have hs : Prod.snd ∘ H = @Prod.snd Ω Ω₁ := rfl
    rw [← hs,← Measure.map_map measurable_snd hm,hh,
      Measure.map_map measurable_snd
        (show Measurable (fun x => (G x,x)) from hg.prodMk measurable_id)]
    exact Measure.map_id
  · have ha : ∀ᵐ t ∂R.map H, t.1 = G t.2 := by
      rw [hh]
      exact (ae_map_iff (hg.prodMk measurable_id).aemeasurable
        (measurableSet_eq_fun measurable_fst (hg.comp measurable_snd))).mpr
        (ae_of_all _ fun _ => rfl)
    exact ae_of_ae_map hm.aemeasurable ha

end FPP3
