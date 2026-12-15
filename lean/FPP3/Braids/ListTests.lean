module

public import FPP3.Braids.ListScores
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rare tests cannot fail often on a low-energy list
-/

@[expose] public section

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
variable {η : ℝ} {i₀ : RationalStep}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y₀ : Fin N → Ω → E}
variable {F : Fin N → Ω → ℝ} {M : ℝ}
variable {G : Fin N → (Fin N → BraidLabel) → E → ℝ}
variable {A₀ : Fin N → (Fin N → BraidLabel) → Set E}

noncomputable def eventScore (A : Fin N → (Fin N → BraidLabel) → Set E) (R : ℝ)
    (i : Fin N) (k : Fin N → BraidLabel) : E → ℝ :=
  (A i k).indicator (fun _ => R)

theorem eventScore_moments (hY : ∀ i, Measurable (Y₀ i)) (hA : ∀ i k, MeasurableSet (A₀ i k))
    (h : ∀ i k, P.real (Y₀ i ⁻¹' A₀ i k) ≤ exp (-R)) :
    ListMoments P Y₀ (eventScore A₀ R) 2 := by
  intro i k
  refine ⟨measurable_const.indicator (hA i k),?_⟩
  have he (ω : Ω) : eventScore A₀ R i k (Y₀ i ω) =
      (Y₀ i ⁻¹' A₀ i k).indicator (fun _ => R) ω := by
    by_cases hs : Y₀ i ω ∈ A₀ i k <;> simp [eventScore,Set.indicator,hs,Set.mem_preimage]
  simp_rw [he]
  exact charged_event ((hA i k).preimage (hY i)) (h i k)

def FewFailures (Y : Fin N → Ω → E) (A : Fin N → (Fin N → BraidLabel) → Set E)
    (D ε : ℝ) (ω : Ω) : Prop :=
  ∀ k : Fin N → BraidLabel, labelEnergy k ≤ D*N →
    ∀ J : Finset (Fin N), (∀ i ∈ J, Y i ω ∈ A i k) → (J.card:ℝ) ≤ ε*N

noncomputable def testCost (D ε : ℝ) : ℝ := (listAllowance 1 2 + D)/ε

theorem testCost_pos (hD : 0 ≤ D) (hε : 0 < ε) : 0 < testCost D ε :=
  div_pos (add_pos_of_pos_of_nonneg (listAllowance_pos (by norm_num) _) hD) hε

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem few_failures {ω : Ω} (hD : 0 ≤ D) (hε : 0 < ε)
    (h : ListScores Y₀ (eventScore A₀ (testCost D ε)) 1 2 ω) :
    FewFailures Y₀ A₀ D ε ω := by
  intro k hk J hJ
  let R := testCost D ε
  have hR : 0 < R := testCost_pos hD hε
  have he : (J.card:ℝ)*R = ∑ i ∈ J, eventScore A₀ R i k (Y₀ i ω) := by
    rw [← nsmul_eq_mul,← Finset.sum_const]
    exact Finset.sum_congr rfl fun i hi => (Set.indicator_of_mem (hJ i hi) (fun _ => R)).symm
  have hf : (J.card:ℝ)*R ≤ listAllowance 1 2 * N + 1*labelEnergy k := by
    rw [he]
    refine le_trans ?_ (h k)
    refine Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J) ?_
    exact fun i _ _ => Set.indicator_nonneg (fun _ _ => hR.le) _
  apply le_of_mul_le_mul_right _ hR
  have hg : ε*N*R = (listAllowance 1 2 + D)*N := by unfold R testCost; field_simp
  linarith only [hk,hf,hg]

theorem list_tests (hY : ∀ i, Measurable (Y₀ i)) (hi : iIndepFun Y₀ P)
    (hD : 0 ≤ D) (hε : 0 < ε) (hA : ∀ i k, MeasurableSet (A₀ i k))
    (h : ∀ i k, P.real (Y₀ i ⁻¹' A₀ i k) ≤ exp (-testCost D ε)) :
    P.real {ω | ¬ FewFailures Y₀ A₀ D ε ω} ≤ exp (-(N:ℝ)) := by
  refine (measureReal_mono ?_).trans (list_scores hY hi zero_lt_one (by norm_num)
    (eventScore_moments hY hA h))
  exact fun _ hh he => hh (few_failures hD hε he)

end FPP3
