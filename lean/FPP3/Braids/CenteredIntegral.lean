module

public import FPP3.Braids.MeasuredDefect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One-sided masses and their change of variables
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


noncomputable def centeredIntegral (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ)
    (w : RationalTrajectory) (X : RationalField) : ℝ :=
  ∫ v in Icc (0:ℝ) B, centeredDefect N j ℓ p q e₀ R d₀ B w X v

noncomputable def centeredMass (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ)
    (w : RationalTrajectory) (X : RationalField) : ℝ :=
  ∫ v in Icc (0:ℝ) B, |centeredDefect N j ℓ p q e₀ R d₀ B w X v|

theorem centeredIntegral_bound (hd : 0 ≤ d₀) (hB : 0 ≤ B)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R : ℝ) (w : RationalTrajectory)
    (X : RationalField) :
    |centeredIntegral N j ℓ p q e₀ R d₀ B w X| ≤ centeredMass N j ℓ p q e₀ R d₀ B w X ∧
    centeredMass N j ℓ p q e₀ R d₀ B w X ≤ 3*(N:ℝ)*d₀*B := by
  refine ⟨abs_integral_le_integral_abs,le_trans (le_abs_self _) ?_⟩
  rw [← Real.norm_eq_abs]
  refine (norm_setIntegral_le_of_norm_le_const (C:=3*(N:ℝ)*d₀) measure_Icc_lt_top ?_).trans_eq ?_
  · intro v _
    rw [Real.norm_eq_abs,abs_abs]
    exact centeredDefect_abs hd _ _ _ _ _ _ _ _ _ _ _
  rw [Real.volume_real_Icc_of_le hB,sub_zero]

theorem center_integral_eq {f g : ℝ → ℝ} (u : ℝ)
    (he : ∀ v, g v = f (u+v)) (hs : ∀ c, f c ≠ 0 → |c| ≤ M ∧ u < c ∧ c-u ≤ B) :
    (∫ v in Icc (0:ℝ) B, g v) = ∫ c in Icc (-M) M, f c := by
  have ht (v : ℝ) (hv : v ∉ Icc (0:ℝ) B) : g v = 0 := by
    rw [he]
    by_contra hn
    obtain ⟨_,h₁,h₂⟩ := hs _ hn
    exact hv ⟨by linarith only [h₁],by linarith only [h₂]⟩
  have hu (c : ℝ) (hc : c ∉ Icc (-M) M) : f c = 0 := by
    by_contra hn
    exact hc (abs_le.mp (hs c hn).1)
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero ht,
    setIntegral_eq_integral_of_forall_compl_eq_zero hu]
  exact (integral_congr_ae (ae_of_all _ he)).trans (integral_add_left_eq_self f u)

end FPP3
