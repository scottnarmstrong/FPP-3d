module

public import FPP3.Braids.AdaptiveSequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An independent interior test after renewal of a larger region
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω : Type*} {m₀ m₁ m₂ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ] {κ : Kernel Ω Ω} [IsMarkovKernel κ]
    {A B D G F S : Set Ω} {L R : Ω → Ω → Prop} {p q C c : ℝ} {n i j : ℕ}
variable {A₀ : Bool → Set Ω} {J : Bool → Ω → Ω → Prop}
variable {K : ℕ → Ω → Ω → Prop} {U : ℕ → Set Ω} {J₁ : ℕ → Bool → Ω → Ω → Prop}
    {A₁ : ℕ → Bool → Set Ω} {x y z : Ω} {N : ℕ} {M : ℕ → MeasurableSpace Ω}
variable [StandardBorelSpace Ω]


theorem renewal_intersection (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ) (hm : m₀ ≤ m₂)
    (hi : Indep m₁ m₂ μ) (hd : MeasurableSet[m₂] D) (ha : MeasurableSet[m₁] A) :
    ∀ᵐ ω ∂μ, (renewal μ (hm.trans h₂) ω).real (D ∩ A) =
      (renewal μ (hm.trans h₂) ω).real D * μ.real A := by
  let f := eventTest (D ∩ A)
  have he := (h₂ _ hd).inter (h₁ _ ha)
  have hfi : Integrable f μ :=
    (eventTest_unit (D ∩ A)).integrable (eventTest_measurable he)
  apply (condExpKernel_ae_eq_condExp (hm.trans h₂) he).trans
  refine (ae_eq_condExp_of_forall_setIntegral_eq (hm.trans h₂) hfi
    (fun _ _ _ => ((renewal_integrable μ (hm.trans h₂) (h₂ _ hd)).mul_const _).integrableOn)
    ?_ ((renewal_measurable μ (hm.trans h₂) (h₂ _ hd)).mul_const _).stronglyMeasurable.aestronglyMeasurable).symm
  intro T ht _
  unfold f
  rw [integral_mul_const,renewal_integral μ (hm.trans h₂) ht (h₂ _ hd),eventTest_integral _ he,
    measureReal_restrict_apply he,inter_comm (D ∩ A),← inter_assoc]
  have hh := ((indep_iff_forall_indepSet _).mp hi.symm _ _ ((hm _ ht).inter hd) ha).measure_inter_eq_mul
  rw [measureReal_def,measureReal_def,measureReal_def,hh,ENNReal.toReal_mul]

theorem renewal_activation (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ) (hm : m₀ ≤ m₂)
    (hi : Indep m₁ m₂ μ) (hd : MeasurableSet[m₂] D)
    (ha : MeasurableSet[m₁] A) (hb : MeasurableSet[m₁] B)
    (hf : μ.real B ≤ q * μ.real A) :
    ∀ᵐ ω ∂μ,
      let Q := renewal μ (hm.trans h₂) ω
      Q.real A = μ.real A ∧ Q.real (D ∩ A) = Q.real D * Q.real A ∧
        Q.real (D ∩ (A ∩ B)) ≤ Q.real D * (q * Q.real A) := by
  filter_upwards [renewal_intersection h₁ h₂ hm hi MeasurableSet.univ ha,
    renewal_intersection h₁ h₂ hm hi hd ha,
    renewal_intersection h₁ h₂ hm hi hd (ha.inter hb)] with ω hh ht hu
  rw [univ_inter,probReal_univ,one_mul] at hh
  dsimp only
  rw [hh,ht,hu]
  exact ⟨rfl,rfl,mul_le_mul_of_nonneg_left
    ((measureReal_mono inter_subset_right).trans hf) measureReal_nonneg⟩

end FPP3
