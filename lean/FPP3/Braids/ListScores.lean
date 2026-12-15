module

public import FPP3.Braids.LabelEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A simultaneous bound for arbitrary scores on all lists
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

def ListScores (Y : Fin N → Ω → E) (G : Fin N → (Fin N → BraidLabel) → E → ℝ)
    (s M : ℝ) (ω : Ω) : Prop :=
  ∀ k : Fin N → BraidLabel, ∑ i, G i k (Y i ω) ≤ listAllowance s M * N + s*labelEnergy k

def ListMoments (P : Measure Ω) (Y : Fin N → Ω → E)
    (G : Fin N → (Fin N → BraidLabel) → E → ℝ) (M : ℝ) : Prop :=
  ∀ i k, Measurable (G i k) ∧ IntegralBound P (fun ω => exp (G i k (Y i ω))) M

theorem list_scores (hY : ∀ i, Measurable (Y₀ i)) (hi : iIndepFun Y₀ P)
    (hs : 0 < s) (hM : 0 ≤ M) (h : ListMoments P Y₀ G M) :
    P.real {ω | ¬ ListScores Y₀ G s M ω} ≤ exp (-(N:ℝ)) := by
  let A (k : Fin N → BraidLabel) := {ω | listAllowance s M * N + s*labelEnergy k ≤
    ∑ i, G i k (Y₀ i ω)}
  have he (k : Fin N → BraidLabel) : P.real (A k) ≤ M^N *
      exp (-(listAllowance s M * N + s*labelEnergy k)) :=
    collective_exponential hY hi (fun i => (h i k).1) hM (fun i => (h i k).2) _
  refine (measureReal_mono ?_).trans (countable_failure (fun _ => by positivity) he
    (listAllowance_sum hs hM))
  intro ω hω
  by_contra hf
  exact hω fun k => le_of_not_gt fun h' => hf (mem_iUnion.mpr ⟨k,h'.le⟩)

theorem listScores_measurable (hY : ∀ i, Measurable (Y₀ i))
    (hG : ∀ i k, Measurable (G i k)) (s M : ℝ) :
    MeasurableSet {ω | ListScores Y₀ G s M ω} := by
  unfold ListScores
  rw [Set.ofPred_forall]
  exact MeasurableSet.iInter fun k => measurableSet_le
    (Finset.measurable_sum _ fun i _ => (hG i k).comp (hY i)) measurable_const

theorem charged_event {A : Set Ω} (hA : MeasurableSet A) (h : P.real A ≤ exp (-R)) :
    IntegralBound P (fun ω => exp (A.indicator (fun _ => R) ω)) 2 := by
  have he := (integrable_const (exp R) : Integrable (fun _ : Ω => exp R) P).indicator hA
  have hh : IntegralBound P (A.indicator (fun _ => exp R)) 1 := by
    refine ⟨he,?_⟩
    rw [integral_indicator hA,setIntegral_const,smul_eq_mul]
    exact (mul_le_mul_of_nonneg_right h (exp_pos _).le).trans_eq
      (by rw [← Real.exp_add,neg_add_cancel,Real.exp_zero])
  have hg : IntegralBound P (fun _ => 1) 1 := ⟨integrable_const _,by simp⟩
  refine ((hg.add hh).mono (measurable_const.indicator hA).exp (fun _ => (exp_pos _).le)
    (ae_of_all _ fun ω => ?_)).enlarge (by norm_num)
  by_cases hω : ω ∈ A
  · simp [Set.indicator_of_mem hω]
  simp [Set.indicator_of_notMem hω]

end FPP3
