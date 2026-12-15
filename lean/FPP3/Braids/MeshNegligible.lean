module

public import FPP3.Braids.LogSteepness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential tails yield superpolynomial error on the mesh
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}


def MeshNegligible (f : ℝ → ℝ) : Prop :=
  ∀ M : ℝ, 0 ≤ M → ∀ᶠ h : ℝ in 𝓝[>] 0, f h ≤ h^M

theorem MeshNegligible.mono (hg : MeshNegligible g) (he : ∀ᶠ h : ℝ in 𝓝[>] 0, f h ≤ g h) :
    MeshNegligible f := by
  intro M hM
  filter_upwards [hg M hM,he] with h hh h'
  exact h'.trans hh

theorem MeshNegligible.add (hf : MeshNegligible f) (hg : MeshNegligible g) :
    MeshNegligible fun h => f h + g h := by
  intro M hM
  have hp : 0 ≤ M+1 := by positivity
  filter_upwards [hf _ hp,hg _ hp,self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds
    (gt_mem_nhds (show (0:ℝ)<1/2 by norm_num))] with h hh ht h₀ hu
  have he : 0 < h := h₀
  rw [Real.rpow_add_one he.ne'] at hh ht
  linarith only [hh,ht,mul_le_mul_of_nonneg_left (le_of_lt hu) (Real.rpow_nonneg he.le M)]

theorem MeshNegligible.log_square (hC : 0 < C) :
    MeshNegligible fun h => C * exp (-(meshLog h)^2) := by
  intro M hM
  filter_upwards [self_mem_nhdsWithin,
    meshLog_tendsto.eventually (eventually_ge_atTop (1:ℝ)),
    meshLog_tendsto.eventually (eventually_ge_atTop (M+|Real.log C|))]
    with h hp he hb
  have hh : h^M = exp ((1-meshLog h)*M) := by
    conv_lhs => rw [meshLog_recover hp]
    exact (Real.exp_mul _ _).symm
  rw [hh,← Real.exp_log hC,← Real.exp_add,Real.exp_le_exp]
  linarith only [hM,mul_le_mul_of_nonneg_right hb (zero_le_one.trans he),
    le_abs_self (Real.log C),le_mul_of_one_le_right (abs_nonneg (Real.log C)) he]

noncomputable def meshBudget (K h : ℝ) : ℝ := K*(1+meshLog h^2)

theorem one_le_meshBudget (hK : 1 ≤ K) (h : ℝ) : 1 ≤ meshBudget K h :=
  one_le_mul_of_one_le_of_one_le hK (le_add_of_nonneg_right (sq_nonneg _))

theorem InterpolatedLimit.mesh_budget (hν : InterpolatedLimit ν) :
    ∃ K : ℝ, 1 ≤ K ∧ MeshNegligible fun h =>
      (ν : Measure RationalField).real {X | ¬UnitEnvelope X (meshBudget K h)} := by
  obtain ⟨K,hK,hh⟩ := hν.unit_envelope_tail
  exact ⟨K,hK,(MeshNegligible.log_square (by norm_num : (0:ℝ) < 5000)).mono
    (Eventually.of_forall fun h => hh _ (sq_nonneg _))⟩

end FPP3
