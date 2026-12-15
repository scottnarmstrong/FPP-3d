module

public import FPP3.Braids.RateLogScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniformly bounded choices of a suitably separated pair of tail levels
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
variable {I A : ℝ → ℝ} {S T U V L ξ ζ : ℝ}

def LevelPair (I : ℝ → ℝ) (H ε ζ c : ℝ) : Prop :=
  3/4 * I H ≤ I ((1-2*ε)*H) ∧ (1+c)*I H ≤ I ((1+ζ/2)*H)

theorem rate_levels (hK : 0 < K) (ha : 0 < α) (hT : 2 ≤ T) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∃ c : ℝ, 0 < c ∧ ∀ S : ℝ, T ≤ S → ∃ U : ℝ, ∀ I : ℝ → ℝ, RateGrowth I K α T →
        ∃ H ∈ Icc S U, ∀ ε : ℝ, ε ≤ ε₀ → LevelPair I H ε ζ c := by
  let γ := log (4/3)
  let ξ := γ/(2*(α+1))
  have hg : 0 < γ := log_pos (by norm_num)
  have hξ : 0 < ξ := by unfold ξ; positivity
  have he : ξ ≤ γ := div_le_self hg.le (by linarith)
  have hf : α*ξ < γ/2 := by
    unfold ξ
    field_simp
    linarith
  let ε₀ := (1-exp (-ξ))/2
  have hε : 0 < ε₀ := half_pos (sub_pos.mpr (exp_lt_one_iff.mpr (neg_lt_zero.mpr hξ)))
  refine ⟨ε₀,hε,?_⟩
  intro ζ hζ hζ'
  let δ := log (1+ζ/2)
  have hd : 0 < δ := log_pos (by linarith)
  have hd' : δ ≤ γ := Real.log_le_log (by positivity) (by linarith)
  have hu : 0 < exp (δ/2) - 1 := sub_pos.mpr (one_lt_exp_iff.mpr (half_pos hd))
  refine ⟨_,hu,?_⟩
  intro S hS
  have hS' : 0 < S := by linarith
  obtain ⟨V,hV⟩ := log_levels ha hξ he hf hd hd' (max (log 2) (log K)) (log S)
  refine ⟨exp V,?_⟩
  intro I hI
  have hL : T ≤ exp (log S) := hS.trans_eq (exp_log hS').symm
  obtain ⟨t,ht,ht',hb,hf'⟩ := hV _ (hI.on_log_scale hK hL)
  have hl : S ≤ exp t := (exp_log hS').symm.trans_le (exp_le_exp.mpr (by linarith))
  refine ⟨exp t,⟨hl,exp_le_exp.mpr ht'⟩,?_⟩
  intro ε hε'
  have hl' : T ≤ exp (t-ξ) := hL.trans (exp_le_exp.mpr (by linarith))
  have hs : 1-2*ε₀ = exp (-ξ) := by unfold ε₀; ring
  refine ⟨(hI.backward hl' hξ hs hb).trans (hI.1 (mul_le_mul_of_nonneg_right
    (by linarith only [hε']) (exp_pos _).le)),?_⟩
  rw [show 1+(exp (δ/2)-1) = exp (δ/2) by ring]
  exact hI.forward (hS.trans hl) hd (Real.exp_log (by positivity)).symm hf'

end FPP3
