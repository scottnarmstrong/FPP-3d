module

public import FPP3.Braids.ResidualSlope
public import FPP3.Braids.InitialCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The moment envelope for the integrated residual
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


noncomputable def residualBudget (t K : ℝ) : ℝ :=
  2 * (2*(1+4*freeControl K t) + gatedBudget 1 2 0 0 2 K) + 6

theorem residualBudget_memLp (hν : InterpolatedLimit ν) (ht : 0 ≤ t) :
    MemLp (fun X => residualBudget t (unitBudget X)) 2 (ν : Measure RationalField) := by
  have hh := freeControl_memLp hν ht
  have hg := hν.gatedBudget_memLp (by norm_num : (0:ℝ) ≤ 2) (by norm_num : (0:ℝ) ≤ 2) 0 0 1
  exact (((((memLp_const (1:ℝ)).add (hh.const_mul 4)).const_mul 2).add hg).const_mul 2).add
    (memLp_const (6:ℝ))

theorem integral_lag_abs {f : ℝ → ℝ} (hM : 0 ≤ M) (h : ∀ c, |f c| ≤ C) :
    |∫ c in Icc (-M) M, f c| ≤ C * (2*M) := by
  rw [← Real.norm_eq_abs]
  refine (norm_setIntegral_le_of_norm_le_const (C:=C) measure_Icc_lt_top ?_).trans_eq ?_
  · intro c _
    rw [Real.norm_eq_abs]
    exact h c
  rw [Real.volume_real_Icc_of_le (by linarith),sub_neg_eq_add,← two_mul]

theorem residualSlope_abs (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hR : 0 ≤ R)
    (hw : FreeNear X ℓ 0 0 (P₀ X)) (hw' : FreeNear X ℓ p 0 (P₁ X))
    (ht : ‖p‖ ≤ t) (j : ℕ) (d₀ B : ℝ) :
    |residualSlope N j ℓ p e₀ R d₀ B P₀ P₁ X| ≤
      (2*(ℓ + 4*(N:ℝ)*freeControl K t) + gatedBudget N ℓ 0 p R K) * (2*(ℓ*‖p‖)) := by
  have hl := zero_le_one.trans hℓ
  have hm := mul_nonneg hl (norm_nonneg p)
  have hz : ‖(0:BraidSpace)‖ ≤ t := by rw [norm_zero]; exact (norm_nonneg _).trans ht
  have h₁ := hatDot_abs hN he hl (hw.control hX.1 h hK hℓ hz zero_le_one).2.1 j 0
  have h₂ := hatDot_abs hN he hl (hw'.control hX.1 h hK hℓ ht zero_le_one).2.1 j p
  have hs (c : ℝ) : |strictHat N j ℓ p e₀ P₀ P₁ c X| ≤ 2*(ℓ + 4*(N:ℝ)*freeControl K t) :=
    (strictLag_abs _ _ _ _ _ _).trans ((add_le_add h₁ h₂).trans_eq (two_mul _).symm)
  have hg (c : ℝ) := gatedWinner_abs hX h hK hℓ hR he hN j 0 p c d₀ B
  exact (abs_sub _ _).trans ((add_le_add (integral_lag_abs hm hs) (integral_lag_abs hm hg)).trans_eq
    (add_mul _ _ _).symm)

end FPP3
