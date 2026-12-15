module

public import FPP3.Braids.IndependentExponential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A Gaussian counting bound on all lists of jumps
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

noncomputable def labelEnergy (k : Fin N → BraidLabel) : ℝ :=
  ∑ i, zNorm (increments k i)^2

theorem labelEnergy_nonneg (k : Fin N → BraidLabel) : 0 ≤ labelEnergy k :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

noncomputable def labelMass (s : ℝ) : ℝ := ∑' k : BraidLabel, exp (-s*zNorm k^2)

theorem labelMass_nonneg (s : ℝ) : 0 ≤ labelMass s := tsum_nonneg fun _ => (exp_pos _).le

theorem labelEnergy_sum (hs : 0 < s) (S : Finset (Fin N → BraidLabel)) :
    ∑ k ∈ S, exp (-s*labelEnergy k) ≤ (labelMass s)^N := by
  simp only [labelEnergy,Finset.mul_sum,Real.exp_sum]
  exact increment_sum (fun _ => (exp_pos _).le) (label_gaussian_summable hs) S

noncomputable def listAllowance (s M : ℝ) : ℝ := 1 + M*labelMass s

theorem listAllowance_pos (hM : 0 ≤ M) (s : ℝ) : 0 < listAllowance s M :=
  add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg hM (labelMass_nonneg _))

theorem listAllowance_exp (hM : 0 ≤ M) (s : ℝ) (N : ℕ) :
    (M^N * exp (-(N:ℝ)*listAllowance s M)) * (labelMass s)^N ≤ exp (-(N:ℝ)) := by
  have he : M*labelMass s * exp (-listAllowance s M) ≤ exp (-1) := by
    rw [exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _),← exp_add,
      show -1+listAllowance s M = M*labelMass s by unfold listAllowance; ring]
    exact (le_add_of_nonneg_right zero_le_one).trans (Real.add_one_le_exp _)
  have hg := pow_le_pow_left₀ (mul_nonneg (mul_nonneg hM (labelMass_nonneg _))
    (exp_pos _).le) he N
  rw [mul_pow,mul_pow,← Real.exp_nat_mul,← Real.exp_nat_mul,mul_neg_one,mul_neg,← neg_mul] at hg
  exact (mul_right_comm _ _ _).trans_le hg

theorem listAllowance_sum (hs : 0 < s) (hM : 0 ≤ M)
    (S : Finset (Fin N → BraidLabel)) :
    ∑ k ∈ S, M^N * exp (-(listAllowance s M * N + s*labelEnergy k)) ≤ exp (-(N:ℝ)) := by
  have he (k : Fin N → BraidLabel) :
      M^N * exp (-(listAllowance s M * N + s*labelEnergy k)) =
        (M^N * exp (-(N:ℝ)*listAllowance s M)) * exp (-s*labelEnergy k) := by
    rw [mul_assoc,← Real.exp_add]
    congr 2
    ring
  simp_rw [he,← Finset.mul_sum]
  exact (mul_le_mul_of_nonneg_left (labelEnergy_sum hs S) (by positivity)).trans
    (listAllowance_exp hM s N)

end FPP3
